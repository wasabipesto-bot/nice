//! The jobs binary's middle-out pass against a real `PostgreSQL`: the binary
//! itself is run, incrementally and with `--full`, and the tables it writes
//! are compared with each other and with queries over the middle-out tables.
//!
//! Skipped unless `NICE_TEST_DATABASE_URL` is set. That is deliberately *not*
//! `DATABASE_URL`: the test truncates the tables. Point it at a scratch
//! database with `schema/schema.sql` loaded (see
//! `common/tests/claim_queries.rs`).
//!
//! The credit is counted behind the jobs' margin of 10,000 submission ids,
//! so the fixture has more than 10,000 middle-out submissions: base 64 with
//! 20,000 one-quantum fields in five chunks, 12,000 canons and 1,000 checks
//! (every 97th disqualified), then 3,000 more; the fifth chunk never has a
//! submission.

use diesel::pg::PgConnection;
use diesel::prelude::*;
use diesel::sql_query;
use nice_common::db_util::midout::{insert_midout_base, insert_midout_chunk, insert_midout_fields};
use nice_common::midout::coord::Coord;
use std::process::Command;

/// The binary's margin (`WATERMARK_SAFETY_MARGIN`).
const MARGIN: i64 = 10_000;

#[derive(QueryableByName)]
struct Text {
    #[diesel(sql_type = diesel::sql_types::Text)]
    t: String,
}

#[derive(QueryableByName)]
struct Count {
    #[diesel(sql_type = diesel::sql_types::BigInt)]
    n: i64,
}

fn text(conn: &mut PgConnection, sql: &str) -> String {
    sql_query(sql).get_result::<Text>(conn).expect(sql).t
}

fn count(conn: &mut PgConnection, sql: &str) -> i64 {
    sql_query(sql).get_result::<Count>(conn).expect(sql).n
}

fn exec(conn: &mut PgConnection, sql: &str) {
    sql_query(sql).execute(conn).expect(sql);
}

fn run_jobs(url: &str, full: bool) -> String {
    let mut cmd = Command::new(env!("CARGO_BIN_EXE_nice_jobs"));
    cmd.env("DATABASE_URL", url);
    if full {
        cmd.arg("--full");
    }
    let out = cmd.output().expect("run nice_jobs");
    let stdout = String::from_utf8_lossy(&out.stdout).to_string();
    assert!(
        out.status.success(),
        "nice_jobs{} failed:\n{stdout}\n{}",
        if full { " --full" } else { "" },
        String::from_utf8_lossy(&out.stderr)
    );
    stdout
}

/// Everything the jobs write that the middle-out pass touches.
#[derive(Debug, PartialEq)]
struct Snapshot {
    totals: String,
    midout_chunks: String,
    bases: String,
    midout_cursor: i64,
}

fn snapshot(conn: &mut PgConnection) -> Snapshot {
    Snapshot {
        totals: text(
            conn,
            "SELECT COALESCE(string_agg(format('%s %s %s %s', date, search_mode, username, total_range),
                    E'\\n' ORDER BY date, search_mode, username), '') AS t
             FROM cache_search_daily_totals",
        ),
        midout_chunks: text(
            conn,
            "SELECT COALESCE(string_agg(format('%s %s %s %s', id, checked_niceonly, checked_twice, minimum_cl),
                    E'\\n' ORDER BY id), '') AS t
             FROM midout_chunks",
        ),
        bases: text(
            conn,
            "SELECT COALESCE(string_agg(format('%s %s %s %s %s', id, range_size, checked_niceonly,
                    checked_detailed, minimum_cl), E'\\n' ORDER BY id), '') AS t
             FROM bases",
        ),
        midout_cursor: count(
            conn,
            "SELECT last_submission_id AS n FROM midout_job_state WHERE id = 1",
        ),
    }
}

/// The middle-out daily totals, computed from the submissions with ids up
/// to `up_to` (each qualified one earns its field's `n_count`).
fn reference_midout_totals(conn: &mut PgConnection, up_to: i64) -> String {
    text(
        conn,
        &format!(
            "SELECT COALESCE(string_agg(format('%s midout %s %s', d, username, total), E'\\n'
                    ORDER BY d, username), '') AS t
             FROM (SELECT DATE(s.submit_time) AS d, s.username, SUM(f.n_count) AS total
                   FROM midout_submissions s JOIN midout_fields f ON f.id = s.field_id
                   WHERE s.id <= {up_to} AND NOT s.disqualified
                   GROUP BY 1, 2) x"
        ),
    )
}

fn stored_midout_totals(conn: &mut PgConnection) -> String {
    text(
        conn,
        "SELECT COALESCE(string_agg(format('%s %s %s %s', date, search_mode, username, total_range),
                E'\\n' ORDER BY date, username), '') AS t
         FROM cache_search_daily_totals WHERE search_mode = 'midout'",
    )
}

/// The chunks' statistics, computed from the fields' current levels.
fn reference_chunks(conn: &mut PgConnection) -> String {
    text(
        conn,
        "SELECT COALESCE(string_agg(format('%s %s %s %s', chunk_id, a, b, m), E'\\n' ORDER BY chunk_id), '') AS t
         FROM (SELECT chunk_id,
                      COALESCE(SUM(n_count) FILTER (WHERE check_level >= 1), 0) AS a,
                      COALESCE(SUM(n_count) FILTER (WHERE check_level >= 2), 0) AS b,
                      MIN(check_level) AS m
               FROM midout_fields GROUP BY chunk_id) x",
    )
}

/// Base 64's `bases` row as the middle-out pass must leave it.
fn reference_base_64(conn: &mut PgConnection) -> String {
    text(
        conn,
        "SELECT format('64 %s %s 0 %s', (SELECT range_size FROM bases WHERE id = 64),
                COALESCE(SUM(n_count) FILTER (WHERE check_level >= 1), 0), MIN(check_level)) AS t
         FROM midout_fields WHERE base_id = 64",
    )
}

fn base_row(conn: &mut PgConnection, b: u32) -> String {
    text(
        conn,
        &format!(
            "SELECT format('%s %s %s %s %s', id, range_size, checked_niceonly, checked_detailed, minimum_cl) AS t
             FROM bases WHERE id = {b}"
        ),
    )
}

/// Empty every table; one n-range base (10) with a chunk, a field and a
/// nice-only submission; the jobs' state at its start.
fn reset(conn: &mut PgConnection) {
    exec(
        conn,
        "TRUNCATE fields, chunks, bases RESTART IDENTITY CASCADE",
    );
    exec(
        conn,
        "TRUNCATE cache_search_daily_totals, cache_search_rate_daily, cache_search_leaderboard, cache_notable_numbers",
    );
    exec(
        conn,
        "UPDATE job_state SET last_processed_submission_id = 0, cache_last_submission_id = 0 WHERE id = 1",
    );
    exec(
        conn,
        "UPDATE midout_job_state SET last_submission_id = 0 WHERE id = 1",
    );
    exec(
        conn,
        "INSERT INTO bases (id, range_start, range_end, range_size) VALUES (10, 47, 100, 53)",
    );
    exec(
        conn,
        "INSERT INTO chunks (base_id, range_start, range_end, range_size) VALUES (10, 47, 100, 53)",
    );
    exec(
        conn,
        "INSERT INTO fields (base_id, chunk_id, range_start, range_end, range_size, check_level, canon_submission_id)
         VALUES (10, 1, 47, 100, 53, 1, 1)",
    );
    exec(
        conn,
        "INSERT INTO claims (field_id, search_mode, user_ip) VALUES (1, 'niceonly', 'x')",
    );
    exec(
        conn,
        "INSERT INTO submissions (claim_id, field_id, search_mode, elapsed_secs, username, user_ip, client_version)
         VALUES (1, 1, 'niceonly', 1, 'old', 'x', 'v')",
    );
}

/// Base 64 as a middle-out base: 20,000 one-quantum fields in five chunks.
fn midout_base_64(conn: &mut PgConnection) {
    let c = Coord::for_base(64).unwrap();
    let q = c.quantum();
    exec(
        conn,
        &format!(
            "INSERT INTO bases (id, range_start, range_end, range_size) VALUES (64, {}, {}, {})",
            c.start(),
            c.end(),
            c.end() - c.start()
        ),
    );
    insert_midout_base(conn, 64, "midout:4,8,5").unwrap();
    for k in 0..5u128 {
        let (a, b) = (k * 4000, (k + 1) * 4000);
        let chunk =
            insert_midout_chunk(conn, 64, c.start() + a * q, c.start() + b * q, (b - a) * q)
                .unwrap();
        let fields: Vec<(u128, u128)> = (a..b).map(|t| (c.start() + t * q, q)).collect();
        assert_eq!(
            insert_midout_fields(conn, 64, chunk, &fields).unwrap(),
            4000
        );
    }
}

/// Claim fields `[from, to]` (ids) and submit each once, as the endpoint
/// records them: on a field at level 0 a canon (level 1), on a field at
/// level 1 an agreeing check (level 2). Submit times spread over three
/// days, four users, every 97th submission disqualified.
fn submit(conn: &mut PgConnection, from: i64, to: i64) {
    exec(
        conn,
        &format!(
            "INSERT INTO midout_claims (field_id, user_ip)
             SELECT id, 'x' FROM midout_fields WHERE id BETWEEN {from} AND {to} ORDER BY id"
        ),
    );
    exec(
        conn,
        &format!(
            "INSERT INTO midout_submissions (claim_id, field_id, submit_time, elapsed_secs, username,
                 user_ip, client_version, disqualified, shape, survivors, checked, slices, matches_canon)
             SELECT c.id, c.field_id, NOW() - (c.id % 3) * INTERVAL '1 day', 30, 'user' || (c.id % 4),
                    'x', 'v', c.id % 97 = 0, '4,10', 0, 0, 4096,
                    CASE WHEN f.check_level = 0 THEN NULL ELSE true END
             FROM midout_claims c JOIN midout_fields f ON f.id = c.field_id
             WHERE c.field_id BETWEEN {from} AND {to}
               AND NOT EXISTS (SELECT 1 FROM midout_submissions s WHERE s.claim_id = c.id)
             ORDER BY c.id"
        ),
    );
    exec(
        conn,
        &format!(
            "UPDATE midout_fields f
             SET check_level = f.check_level + 1,
                 canon_submission_id = COALESCE(f.canon_submission_id, s.id)
             FROM (SELECT field_id, MAX(id) AS id FROM midout_submissions
                   WHERE field_id BETWEEN {from} AND {to} GROUP BY field_id) s
             WHERE f.id = s.field_id AND f.check_level < 2
               AND s.id > COALESCE(f.canon_submission_id, 0)"
        ),
    );
}

fn max_midout_id(conn: &mut PgConnection) -> i64 {
    count(
        conn,
        "SELECT COALESCE(MAX(id), 0) AS n FROM midout_submissions",
    )
}

/// Every check of one state: the credit is the reference up to the cursor,
/// which is the binary's margin behind the newest submission; the chunks
/// and base 64's row follow every submission's level, the margin's too;
/// the n-range base's row is the n-range pass's.
fn check_state(conn: &mut PgConnection) {
    let up_to = (max_midout_id(conn) - MARGIN).max(0);
    let s = snapshot(conn);
    assert_eq!(s.midout_cursor, up_to);
    assert_eq!(
        stored_midout_totals(conn),
        reference_midout_totals(conn, up_to)
    );
    assert_eq!(s.midout_chunks, reference_chunks(conn));
    assert_eq!(base_row(conn, 64), reference_base_64(conn));
    assert_eq!(base_row(conn, 10), "10 53 53 0 1");
}

#[test]
fn midout_pass_of_the_jobs_binary() {
    let Ok(url) = std::env::var("NICE_TEST_DATABASE_URL") else {
        eprintln!("skipping: NICE_TEST_DATABASE_URL is not set");
        return;
    };
    let conn = &mut PgConnection::establish(&url).expect("connect to the test database");

    // No middle-out rows: the pass reads nothing and writes nothing.
    reset(conn);
    let out = run_jobs(&url, false);
    assert!(out.contains("0 chunks recomputed"), "{out}");
    assert!(!out.contains("Skipped middle-out bases"), "{out}");
    let s = snapshot(conn);
    assert_eq!(s.midout_cursor, 0);
    assert!(!s.totals.contains("midout"));
    assert_eq!(base_row(conn, 10), "10 53 53 0 1");
    let full = run_jobs(&url, true);
    assert!(full.contains("0 chunks recomputed"), "{full}");
    assert_eq!(snapshot(conn), s);

    // 12,000 canons and 1,000 checks.
    midout_base_64(conn);
    submit(conn, 1, 12_000);
    submit(conn, 1, 1_000);
    assert_eq!(max_midout_id(conn), 13_000);
    assert_eq!(
        count(
            conn,
            "SELECT COUNT(*) AS n FROM midout_fields WHERE check_level = 2"
        ),
        1_000
    );
    let out = run_jobs(&url, false);
    assert!(out.contains("Skipped middle-out bases: [64]"), "{out}");
    assert!(
        out.contains("added middle-out submissions 1 through 3000"),
        "{out}"
    );
    check_state(conn);
    let incremental = snapshot(conn);
    assert!(incremental.totals.contains("midout"));

    // --full: the same state. Without the skip it would rewrite base 64's
    // row from its (absent) n-range chunks as 0 and level 255; without the
    // re-add the middle-out credit would be deleted.
    let out = run_jobs(&url, true);
    assert!(out.contains("Skipped middle-out bases: [64]"), "{out}");
    assert_eq!(snapshot(conn), incremental);
    check_state(conn);

    // 3,000 more: 2,000 canons and 1,000 checks. Incremental, then again
    // with nothing new, then --full: each submission is counted once.
    submit(conn, 12_001, 14_000);
    submit(conn, 1_001, 2_000);
    assert_eq!(max_midout_id(conn), 16_000);
    let out = run_jobs(&url, false);
    assert!(
        out.contains("added middle-out submissions 3001 through 6000"),
        "{out}"
    );
    check_state(conn);
    let incremental = snapshot(conn);
    let out = run_jobs(&url, false);
    assert!(!out.contains("added middle-out"), "{out}");
    assert_eq!(snapshot(conn), incremental);
    run_jobs(&url, true);
    assert_eq!(snapshot(conn), incremental);
    check_state(conn);

    // A field's level changed by hand (no submission), in the chunk that
    // has none: only --full sees it.
    exec(
        conn,
        "UPDATE midout_fields SET check_level = 1 WHERE id = 18000",
    );
    run_jobs(&url, false);
    assert_ne!(snapshot(conn).midout_chunks, reference_chunks(conn));
    run_jobs(&url, true);
    check_state(conn);
}
