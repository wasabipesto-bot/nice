//! Integration tests for a middle-out base's insertion (the core of
//! `scripts/insert_midout_fields.rs`) and the jobs' middle-out functions
//! (`db_util::midout_jobs`) against a real `PostgreSQL`. The jobs binary
//! itself is run by `jobs/tests/midout_pass.rs`.
//!
//! Skipped unless `NICE_TEST_DATABASE_URL` is set. That is deliberately *not*
//! `DATABASE_URL`: every test here truncates the tables. Point it at a
//! scratch database with `schema/schema.sql` loaded (see `claim_queries.rs`).
//! The steps share one `#[test]` entry point so that they run serially.
//!
//! Requires `--features database`; without it this file compiles to nothing.

#![cfg(feature = "database")]

use diesel::pg::PgConnection;
use diesel::prelude::*;
use diesel::connection::SimpleConnection;
use diesel::sql_query;
use nice_common::db_util::cache::rebuild_search_totals;
use nice_common::db_util::midout::insert_midout_base_rows;
use nice_common::db_util::midout_jobs::{
    IncompleteChunk, MidoutFindings, all_midout_chunks, chunks_with_new_midout_submissions,
    chunks_without_fields, midout_findings, midout_tables_present, recompute_midout_chunks,
    update_midout_totals,
};
use nice_common::midout::coord::{Coord, pow};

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

fn reset(conn: &mut PgConnection) {
    exec(
        conn,
        "TRUNCATE fields, chunks, bases RESTART IDENTITY CASCADE",
    );
    exec(conn, "TRUNCATE cache_search_daily_totals");
    exec(
        conn,
        "UPDATE job_state SET last_processed_submission_id = 0, cache_last_submission_id = 0 WHERE id = 1",
    );
    exec(
        conn,
        "UPDATE midout_job_state SET last_submission_id = 0 WHERE id = 1",
    );
}

/// A base's fields and chunks as stored, one line each, in `v` order.
fn stored(conn: &mut PgConnection, b: u32) -> (String, String) {
    let fields = text(
        conn,
        &format!(
            "SELECT string_agg(format('%s %s %s', v_start, v_size, n_count), E'\\n' ORDER BY v_start) AS t
             FROM midout_fields WHERE base_id = {b}"
        ),
    );
    let chunks = text(
        conn,
        &format!(
            "SELECT string_agg(format('%s %s %s', range_start, range_end, range_size), E'\\n' ORDER BY range_start) AS t
             FROM midout_chunks WHERE base_id = {b}"
        ),
    );
    (fields, chunks)
}

/// The coordinate's own enumeration of base `b`: field `t` is
/// `[start + t·q, + q)` and holds the n of the range whose digits
/// `[q0, k1)` are `t`, counted here by visiting every n.
fn enumeration(coord: &Coord) -> Vec<(u128, u128, u128)> {
    let (b, q0, k1) = (coord.b(), coord.q0(), coord.k1());
    let nq = pow(b, k1 - q0);
    let mut counts = vec![0u128; usize::try_from(nq).unwrap()];
    for n in coord.start()..coord.end() {
        counts[usize::try_from((n / pow(b, q0)) % nq).unwrap()] += 1;
    }
    let q = coord.quantum();
    (0..nq)
        .map(|t| {
            (
                coord.start() + t * q,
                q,
                counts[usize::try_from(t).unwrap()],
            )
        })
        .collect()
}

/// Bases 10, 13 and 25 under the coordinates the CPU reference is checked
/// with: the rows written are the coordinate's enumeration, every field in
/// a chunk that covers it, the base's `bases` row its n range. A second run
/// refuses (its fields overlap), as do a changed coordinate and a base that
/// is an n-range base; none of them writes anything.
fn insertion_is_the_enumeration(conn: &mut PgConnection) {
    reset(conn);
    for (b, id, (k0, k1, q0)) in [
        (10u32, "midout:0,1,0", (0, 1, 0)),
        (13, "midout:1,2,1", (1, 2, 1)),
        (25, "midout:2,4,3", (2, 4, 3)),
    ] {
        let coord = Coord::with_digits(b, k0, k1, q0).unwrap();
        let done = insert_midout_base_rows(conn, b, id).unwrap();
        let want = enumeration(&coord);
        assert_eq!(done.fields, want.len(), "base {b}");
        assert_eq!(done.chunks, want.len().min(100), "base {b}");
        let (fields, chunks) = stored(conn, b);
        let want_fields = want
            .iter()
            .map(|(s, z, n)| format!("{s} {z} {n}"))
            .collect::<Vec<_>>()
            .join("\n");
        assert_eq!(fields, want_fields, "base {b}: fields");
        // chunks tile [start, v_end) and hold their fields' n
        assert_eq!(
            count(
                conn,
                &format!(
                    "SELECT COUNT(*) AS n FROM midout_fields f JOIN midout_chunks c ON c.id = f.chunk_id
                     WHERE f.base_id = {b} AND c.base_id = {b}
                       AND f.v_start >= c.range_start AND f.v_start + f.v_size <= c.range_end"
                )
            ),
            i64::try_from(want.len()).unwrap()
        );
        assert_eq!(
            count(
                conn,
                &format!(
                    "SELECT COUNT(*) AS n FROM midout_chunks c
                     WHERE base_id = {b} AND range_size <> (SELECT SUM(n_count) FROM midout_fields WHERE chunk_id = c.id)"
                )
            ),
            0
        );
        let first = chunks
            .lines()
            .next()
            .unwrap()
            .split(' ')
            .next()
            .unwrap()
            .to_string();
        let last_end = chunks
            .lines()
            .last()
            .unwrap()
            .split(' ')
            .nth(1)
            .unwrap()
            .to_string();
        assert_eq!(first, coord.start().to_string());
        assert_eq!(last_end, coord.v_end().to_string());
        assert_eq!(
            text(
                conn,
                &format!(
                    "SELECT format('%s %s %s %s', b.range_start, b.range_end, b.range_size, m.coordinate) AS t
                     FROM bases b JOIN midout_bases m ON m.base_id = b.id WHERE b.id = {b}"
                )
            ),
            format!(
                "{} {} {} {id}",
                coord.start(),
                coord.end(),
                coord.end() - coord.start()
            )
        );
        // a second run
        let before = stored(conn, b);
        let e = insert_midout_base_rows(conn, b, id).unwrap_err();
        assert!(e.to_string().contains("overlaps"), "{e}");
        assert_eq!(stored(conn, b), before);
    }
    let rows = |conn: &mut PgConnection| {
        count(
            conn,
            "SELECT (SELECT COUNT(*) FROM bases) + (SELECT COUNT(*) FROM midout_bases)
                  + (SELECT COUNT(*) FROM midout_chunks) + (SELECT COUNT(*) FROM midout_fields) AS n",
        )
    };
    let before = rows(conn);
    // a changed coordinate (valid for base 10)
    let e = insert_midout_base_rows(conn, 10, "midout:0,2,1").unwrap_err();
    assert!(e.to_string().contains("changing it"), "{e}");
    // an n-range base
    exec(
        conn,
        "INSERT INTO bases (id, range_start, range_end, range_size) VALUES (12, 144, 1728, 1584)",
    );
    let e = insert_midout_base_rows(conn, 12, "midout:1,2,1").unwrap_err();
    assert!(e.to_string().contains("not a middle-out base"), "{e}");
    // a coordinate that is not valid for the base
    assert!(insert_midout_base_rows(conn, 14, "midout:1,9,1").is_err());
    assert_eq!(rows(conn), before + 1);
    assert_eq!(
        count(conn, "SELECT COUNT(*) AS n FROM bases WHERE id = 14"),
        0
    );
    // base 13's fields deleted by hand, its chunks left: refused, nothing
    // written (it would add a second set of chunks)
    exec(conn, "DELETE FROM midout_fields WHERE base_id = 13");
    let before = rows(conn);
    let e = insert_midout_base_rows(conn, 13, "midout:1,2,1").unwrap_err();
    assert!(
        e.to_string()
            .contains("base 13 has 13 middle-out chunks and no fields"),
        "{e}"
    );
    assert_eq!(rows(conn), before);
}

/// Base 10's fields claimed and submitted: 40 submissions over the ten
/// fields (each a canon, then checks), two days, three users, every 7th
/// disqualified. Levels as the endpoint leaves them.
fn base_10_with_submissions(conn: &mut PgConnection) {
    reset(conn);
    insert_midout_base_rows(conn, 10, "midout:0,1,0").unwrap();
    exec(
        conn,
        "INSERT INTO midout_claims (field_id, user_ip)
         SELECT 1 + (g % 10), 'x' FROM generate_series(0, 39) g ORDER BY g",
    );
    exec(
        conn,
        "INSERT INTO midout_submissions (claim_id, field_id, submit_time, elapsed_secs, username,
             user_ip, client_version, disqualified, shape, survivors, checked, slices, matches_canon)
         SELECT id, field_id, NOW() - (id % 2) * INTERVAL '1 day', 1, 'user' || (id % 3), 'x', 'v',
                id % 7 = 0, '0,2', 0, 0, 1,
                CASE WHEN id - 1000000000000000 < 10 THEN NULL ELSE true END
         FROM midout_claims ORDER BY id",
    );
    exec(
        conn,
        "UPDATE midout_fields f SET check_level = 2, canon_submission_id = s.id
         FROM midout_submissions s WHERE s.field_id = f.id AND s.matches_canon IS NULL",
    );
    exec(
        conn,
        "UPDATE midout_fields SET check_level = 1 WHERE id = 10",
    );
}

fn stored_midout_totals(conn: &mut PgConnection) -> String {
    text(
        conn,
        "SELECT COALESCE(string_agg(format('%s %s %s', date, username, total_range), E'\\n'
                ORDER BY date, username), '') AS t
         FROM cache_search_daily_totals WHERE search_mode = 'midout'",
    )
}

fn reference_totals(conn: &mut PgConnection, up_to: i64) -> String {
    text(
        conn,
        &format!(
            "SELECT COALESCE(string_agg(format('%s %s %s', d, username, total), E'\\n'
                    ORDER BY d, username), '') AS t
             FROM (SELECT DATE(s.submit_time) AS d, s.username, SUM(f.n_count) AS total
                   FROM midout_submissions s JOIN midout_fields f ON f.id = s.field_id
                   WHERE s.id <= {up_to} AND NOT s.disqualified GROUP BY 1, 2) x"
        ),
    )
}

fn cursor(conn: &mut PgConnection) -> i64 {
    count(
        conn,
        "SELECT last_submission_id AS n FROM midout_job_state WHERE id = 1",
    )
}

/// Credit in windows: each submission is counted once whatever the windows,
/// a repeated call adds nothing, and the rebuild of `--full` keeps the
/// middle-out credit up to its cursor.
fn totals_counted_once(conn: &mut PgConnection) {
    base_10_with_submissions(conn);
    assert_eq!(
        update_midout_totals(conn, 7, 3).unwrap(),
        vec![(0, 3), (3, 6), (6, 7)]
    );
    assert_eq!(stored_midout_totals(conn), reference_totals(conn, 7));
    assert_eq!(cursor(conn), 7);
    assert!(update_midout_totals(conn, 7, 3).unwrap().is_empty());
    assert!(update_midout_totals(conn, 5, 3).unwrap().is_empty());
    assert_eq!(stored_midout_totals(conn), reference_totals(conn, 7));
    assert_eq!(update_midout_totals(conn, 40, 11).unwrap().len(), 3);
    assert_eq!(stored_midout_totals(conn), reference_totals(conn, 40));
    assert_ne!(reference_totals(conn, 40), reference_totals(conn, 7));
    assert_eq!(cursor(conn), 40);

    // An n-range total beside it; the rebuild deletes everything and
    // re-adds both.
    exec(
        conn,
        "INSERT INTO cache_search_daily_totals VALUES (CURRENT_DATE, 'niceonly', 'old', 5)",
    );
    rebuild_search_totals(conn, 0).unwrap();
    assert_eq!(stored_midout_totals(conn), reference_totals(conn, 40));
    assert_eq!(
        count(
            conn,
            "SELECT COUNT(*) AS n FROM cache_search_daily_totals WHERE search_mode <> 'midout'"
        ),
        0
    );
    assert_eq!(cursor(conn), 40);
    assert!(update_midout_totals(conn, 40, 11).unwrap().is_empty());
    assert_eq!(stored_midout_totals(conn), reference_totals(conn, 40));
}

/// The backend process id of a connection.
fn backend_pid(conn: &mut PgConnection) -> i32 {
    #[derive(QueryableByName)]
    struct Pid {
        #[diesel(sql_type = diesel::sql_types::Integer)]
        pid: i32,
    }
    sql_query("SELECT pg_backend_pid() AS pid")
        .get_result::<Pid>(conn)
        .unwrap()
        .pid
}

/// Wait (at most 20 s) until the backend `pid` waits on a lock, or `done`.
fn wait_for_lock_or(conn: &mut PgConnection, pid: i32, done: &dyn Fn() -> bool) {
    for _ in 0..200 {
        if done()
            || count(
                conn,
                &format!(
                    "SELECT COUNT(*) AS n FROM pg_stat_activity WHERE pid = {pid} AND wait_event_type = 'Lock'"
                ),
            ) == 1
        {
            return;
        }
        std::thread::sleep(std::time::Duration::from_millis(100));
    }
    panic!("backend {pid} neither finished nor waited on a lock");
}

/// A rebuild (`--full`) and an incremental credit window at the same time:
/// the rebuild is held between its DELETE and its re-add (a third session
/// holds `submissions`), and meanwhile an incremental run counts the
/// middle-out window (20, 30] for a user with no row yet. The rebuild takes
/// the middle-out cursor's lock before its DELETE, so the incremental run
/// waits for it and the window is counted once.
fn full_rebuild_and_incremental_window(url: &str, conn: &mut PgConnection) {
    base_10_with_submissions(conn);
    exec(
        conn,
        "UPDATE midout_submissions SET username = 'late' WHERE id BETWEEN 21 AND 30",
    );
    assert_eq!(update_midout_totals(conn, 20, 100).unwrap(), vec![(0, 20)]);
    assert_eq!(stored_midout_totals(conn), reference_totals(conn, 20));

    let mut holder = PgConnection::establish(url).unwrap();
    holder
        .batch_execute("BEGIN; LOCK TABLE submissions IN ACCESS EXCLUSIVE MODE")
        .unwrap();
    let mut rebuild_conn = PgConnection::establish(url).unwrap();
    let mut window_conn = PgConnection::establish(url).unwrap();
    let rebuild_pid = backend_pid(&mut rebuild_conn);
    let window_pid = backend_pid(&mut window_conn);
    let window_done = std::sync::atomic::AtomicBool::new(false);
    std::thread::scope(|s| {
        let rebuild = s.spawn(move || rebuild_search_totals(&mut rebuild_conn, 0));
        // the rebuild has deleted the totals and waits on `submissions`
        wait_for_lock_or(conn, rebuild_pid, &|| false);
        let window = s.spawn(|| {
            let r = update_midout_totals(&mut window_conn, 30, 100);
            window_done.store(true, std::sync::atomic::Ordering::SeqCst);
            r
        });
        wait_for_lock_or(conn, window_pid, &|| {
            window_done.load(std::sync::atomic::Ordering::SeqCst)
        });
        holder.batch_execute("COMMIT").unwrap();
        rebuild.join().unwrap().unwrap();
        assert_eq!(window.join().unwrap().unwrap(), vec![(20, 30)]);
    });
    assert_eq!(cursor(conn), 30);
    assert_eq!(stored_midout_totals(conn), reference_totals(conn, 30));
}

/// Chunk statistics and the base's row: only the chunks given are
/// recomputed; with all of them, they equal the fields' levels.
fn progress_from_fields(conn: &mut PgConnection) {
    base_10_with_submissions(conn);
    let chunks = |conn: &mut PgConnection| {
        text(
            conn,
            "SELECT string_agg(format('%s %s %s %s', id, checked_niceonly, checked_twice, minimum_cl),
                    E'\\n' ORDER BY id) AS t FROM midout_chunks",
        )
    };
    let reference = |conn: &mut PgConnection| {
        text(
            conn,
            "SELECT string_agg(format('%s %s %s %s', chunk_id, a, b, m), E'\\n' ORDER BY chunk_id) AS t
             FROM (SELECT chunk_id,
                          COALESCE(SUM(n_count) FILTER (WHERE check_level >= 1), 0) AS a,
                          COALESCE(SUM(n_count) FILTER (WHERE check_level >= 2), 0) AS b,
                          MIN(check_level) AS m
                   FROM midout_fields GROUP BY chunk_id) x",
        )
    };
    // submissions 1-3 are on fields 1-3, in chunks 1-3
    assert_eq!(
        chunks_with_new_midout_submissions(conn, 0, 3).unwrap(),
        vec![1, 2, 3]
    );
    let p = recompute_midout_chunks(conn, &[1, 2, 3]).unwrap();
    assert_eq!(
        (p.chunks_recomputed, p.chunks_updated, p.bases_updated),
        (3, 3, 1)
    );
    let partial = chunks(conn);
    assert!(
        partial.starts_with("1 5 5 2\n2 5 5 2\n3 5 5 2\n4 0 0 0"),
        "{partial}"
    );
    // the base's row from its chunks: three of ten fields so far
    assert_eq!(
        text(
            conn,
            "SELECT format('%s %s', checked_niceonly, minimum_cl) AS t FROM bases WHERE id = 10"
        ),
        "15 0"
    );
    let all = all_midout_chunks(conn).unwrap();
    assert_eq!(all.len(), 10);
    let p = recompute_midout_chunks(conn, &all).unwrap();
    assert_eq!((p.chunks_updated, p.bases_updated), (7, 1));
    assert_eq!(chunks(conn), reference(conn));
    // every field searched, field 10 (holding 69) once, the others twice
    assert_eq!(
        text(
            conn,
            "SELECT format('%s %s', checked_niceonly, minimum_cl) AS t FROM bases WHERE id = 10"
        ),
        "53 1"
    );
    let p = recompute_midout_chunks(conn, &all).unwrap();
    assert_eq!((p.chunks_updated, p.bases_updated), (0, 0));
    assert_eq!(
        recompute_midout_chunks(conn, &[]).unwrap(),
        nice_common::db_util::midout_jobs::MidoutProgress::default()
    );
}

fn chunks_and_base(conn: &mut PgConnection) -> String {
    text(
        conn,
        "SELECT string_agg(format('%s %s %s %s', id, checked_niceonly, checked_twice, minimum_cl),
                E'\\n' ORDER BY id) || E'\\nbase ' ||
                (SELECT format('%s %s', checked_niceonly, minimum_cl) FROM bases WHERE id = 10) AS t
         FROM midout_chunks",
    )
}

/// A chunk whose fields do not hold its range is reported as not searched:
/// `minimum_cl` 0, `checked_niceonly` what its searched fields hold (at
/// most its range), listed as incomplete; the base's row follows. A chunk
/// without fields likewise, and it is found without a submission.
fn incomplete_chunks_are_not_searched(conn: &mut PgConnection) {
    base_10_with_submissions(conn);
    let all = all_midout_chunks(conn).unwrap();
    let p = recompute_midout_chunks(conn, &all).unwrap();
    assert!(p.incomplete.is_empty());
    assert!(chunks_without_fields(conn).unwrap().is_empty());
    assert_eq!(
        chunks_and_base(conn),
        "1 5 5 2\n2 5 5 2\n3 5 5 2\n4 5 5 2\n5 5 5 2\n6 5 5 2\n7 5 5 2\n8 6 6 2\n9 6 6 2\n10 6 0 1\nbase 53 1"
    );

    // chunk 3's range one larger than its field (a field missing)
    exec(
        conn,
        "UPDATE midout_chunks SET range_size = range_size + 1 WHERE id = 3",
    );
    // chunk 5's only field deleted, with its claims and submissions
    conn.batch_execute(
        "DELETE FROM midout_submissions WHERE field_id = 5;
         DELETE FROM midout_claims WHERE field_id = 5;
         DELETE FROM midout_fields WHERE id = 5",
    )
    .unwrap();
    assert_eq!(chunks_without_fields(conn).unwrap(), vec![5]);
    let p = recompute_midout_chunks(conn, &all).unwrap();
    assert_eq!(
        p.incomplete,
        vec![
            IncompleteChunk {
                chunk_id: 3,
                base: 10,
                fields: 1,
                n_count: "5".into(),
                range_size: "6".into(),
            },
            IncompleteChunk {
                chunk_id: 5,
                base: 10,
                fields: 0,
                n_count: "0".into(),
                range_size: "5".into(),
            },
        ]
    );
    assert_eq!(
        p.incomplete[0].to_string(),
        "middle-out chunk 3 of base 10: its 1 fields hold 5 n, its range 6; it is reported as not searched"
    );
    assert_eq!(
        p.incomplete[1].to_string(),
        "middle-out chunk 5 of base 10 has no fields (its range holds 5 n); it is reported as not searched"
    );
    assert_eq!(
        chunks_and_base(conn),
        "1 5 5 2\n2 5 5 2\n3 5 5 0\n4 5 5 2\n5 0 0 0\n6 5 5 2\n7 5 5 2\n8 6 6 2\n9 6 6 2\n10 6 0 1\nbase 48 0"
    );
    // more searched n than the range: at most the range
    exec(
        conn,
        "UPDATE midout_chunks SET range_size = 4 WHERE id = 3",
    );
    recompute_midout_chunks(conn, &[3]).unwrap();
    assert!(chunks_and_base(conn).contains("\n3 4 4 0\n"));
}

/// The findings over the whole tables: none on a clean base; then a
/// disagreeing check, a submission with numbers and a missing canon.
fn findings_of_the_tables(conn: &mut PgConnection) {
    base_10_with_submissions(conn);
    let f = midout_findings(conn).unwrap();
    assert_eq!(f, MidoutFindings::default());
    assert_eq!(f.level(), None);
    assert_eq!(
        f.summary(),
        "Middle-out findings: 0 fields whose check disagrees with the canon; 0 submissions with nice numbers; 0 searched fields whose canon row is missing."
    );
    exec(
        conn,
        "UPDATE midout_submissions SET numbers = '[\"69\"]' WHERE id IN (10, 20)",
    );
    let f = midout_findings(conn).unwrap();
    assert_eq!(f.level(), Some("WARN"));
    assert_eq!(
        f.summary(),
        "WARN: Middle-out findings: 0 fields whose check disagrees with the canon; 2 submissions with nice numbers \
         [submission 10 (base 10, field 10): [\"69\"]; submission 20 (base 10, field 10): [\"69\"]]; \
         0 searched fields whose canon row is missing."
    );
    // checks of fields 2 and 3 disagree (twice on field 3); field 4's canon
    // is deleted, field 6 has no canon id
    conn.batch_execute(
        "UPDATE midout_submissions SET matches_canon = false WHERE id IN (12, 13, 23);
         UPDATE midout_fields SET canon_submission_id = NULL WHERE id = 6;
         DELETE FROM midout_submissions WHERE id = 4",
    )
    .unwrap();
    let f = midout_findings(conn).unwrap();
    assert_eq!(f.level(), Some("ERROR"));
    assert_eq!(
        (f.disagreeing_fields, f.disagreeing_field_ids.clone()),
        (2, vec![2, 3])
    );
    assert_eq!(
        (f.missing_canon_fields, f.missing_canon_field_ids.clone()),
        (2, vec![4, 6])
    );
    assert!(
        f.summary().starts_with(
            "ERROR: Middle-out findings: 2 fields whose check disagrees with the canon [2, 3]; 2 submissions"
        ),
        "{}",
        f.summary()
    );
    assert!(
        f.summary()
            .ends_with("; 2 searched fields whose canon row is missing [4, 6]."),
        "{}",
        f.summary()
    );
    // past 20 ids the list ends with "..."
    exec(
        conn,
        "INSERT INTO midout_fields (base_id, coordinate, chunk_id, v_start, v_size, n_count, check_level)
         SELECT 10, 'midout:0,1,0', 1, 1000 + g, 1, 1, 1 FROM generate_series(1, 25) g",
    );
    let f = midout_findings(conn).unwrap();
    assert_eq!(f.missing_canon_fields, 27);
    assert_eq!(f.missing_canon_field_ids.len(), 20);
    assert!(f.summary().ends_with(", ...]."), "{}", f.summary());
    assert!(midout_tables_present(conn).unwrap());
}

#[test]
fn midout_insertion_and_jobs_against_postgres() {
    let Ok(url) = std::env::var("NICE_TEST_DATABASE_URL") else {
        eprintln!("skipping: NICE_TEST_DATABASE_URL is not set");
        return;
    };
    let mut conn = PgConnection::establish(&url).expect("connect to the test database");
    insertion_is_the_enumeration(&mut conn);
    totals_counted_once(&mut conn);
    full_rebuild_and_incremental_window(&url, &mut conn);
    progress_from_fields(&mut conn);
    incomplete_chunks_are_not_searched(&mut conn);
    findings_of_the_tables(&mut conn);
}
