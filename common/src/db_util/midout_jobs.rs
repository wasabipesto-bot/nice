//! The scheduled jobs' middle-out pass: progress and credit from the
//! middle-out tables, which the n-range jobs never read.
//!
//! - Progress: a chunk's `checked_niceonly` and `checked_twice` are the
//!   `n_count` of its fields at levels >= 1 and >= 2, its `minimum_cl` their
//!   lowest level; a middle-out base's `bases.checked_niceonly` and
//!   `minimum_cl` come from its chunks. Levels change only at submit time,
//!   so only chunks with a field that has a new submission need recomputing
//!   ([`chunks_with_new_midout_submissions`], [`recompute_midout_chunks`]).
//! - Credit: each qualified submission earns its field's `n_count` in
//!   `cache_search_daily_totals` under the mode `midout`
//!   ([`update_midout_totals`]), counted once through the exact cursor
//!   `midout_job_state.last_submission_id`, in windows that commit with it,
//!   as `cache::update_search_totals` counts the n-range submissions.
//!   `cache::rebuild_search_totals` (`--full`) deletes every daily total and
//!   re-adds the middle-out ones up to that cursor in the same transaction
//!   ([`readd_midout_totals`]).
//!
//! With no middle-out rows every function here reads nothing and writes
//! nothing.

use super::*;
use anyhow::ensure;
use diesel::connection::SimpleConnection;
use diesel::sql_types::{Array, BigInt, Integer};
use std::collections::HashSet;

/// Add the middle-out submissions with ids in `($1, $2]` to the daily
/// totals: each qualified one earns its field's `n_count`, mode `midout`.
const ADD_MIDOUT_TO_TOTALS: &str = "
    INSERT INTO cache_search_daily_totals (date, search_mode, username, total_range)
    SELECT DATE(s.submit_time), 'midout', s.username, SUM(f.n_count)
    FROM midout_submissions s
    JOIN midout_fields f ON f.id = s.field_id
    WHERE s.id > $1 AND s.id <= $2 AND NOT s.disqualified
    GROUP BY DATE(s.submit_time), s.username
    ON CONFLICT (date, search_mode, username)
    DO UPDATE SET total_range = cache_search_daily_totals.total_range + EXCLUDED.total_range";

#[derive(QueryableByName)]
struct IdRow {
    #[diesel(sql_type = BigInt)]
    id: i64,
}

#[derive(QueryableByName)]
struct ChunkRow {
    #[diesel(sql_type = Integer)]
    id: i32,
}

#[derive(QueryableByName)]
struct BaseRow {
    #[diesel(sql_type = Integer)]
    base_id: i32,
}

/// Whether the middle-out tables exist (the migration
/// `2026-12-02_midout.sql` has been applied): all five that the jobs read.
pub fn midout_tables_present(conn: &mut PgConnection) -> Result<bool> {
    #[derive(QueryableByName)]
    struct Present {
        #[diesel(sql_type = diesel::sql_types::Bool)]
        present: bool,
    }
    let row: Present = diesel::sql_query(
        "SELECT to_regclass('midout_bases') IS NOT NULL
            AND to_regclass('midout_chunks') IS NOT NULL
            AND to_regclass('midout_fields') IS NOT NULL
            AND to_regclass('midout_submissions') IS NOT NULL
            AND to_regclass('midout_job_state') IS NOT NULL AS present",
    )
    .get_result(conn)
    .map_err(|e| anyhow!("{e}"))?;
    Ok(row.present)
}

/// The bases searched by middle-out fields (those with a `midout_bases`
/// row). The n-range jobs skip them: they have no `chunks`, so the n-range
/// pass would zero their `bases` row.
pub fn midout_base_ids(conn: &mut PgConnection) -> Result<HashSet<u32>> {
    diesel::sql_query("SELECT base_id FROM midout_bases")
        .load::<BaseRow>(conn)
        .map_err(|e| anyhow!("{e}"))?
        .into_iter()
        .map(|r| conversions::i32_to_u32(r.base_id))
        .collect()
}

/// The highest middle-out submission id, 0 if there is none.
pub fn max_midout_submission_id(conn: &mut PgConnection) -> Result<i64> {
    let row: IdRow = diesel::sql_query("SELECT COALESCE(MAX(id), 0) AS id FROM midout_submissions")
        .get_result(conn)
        .map_err(|e| anyhow!("{e}"))?;
    Ok(row.id)
}

/// The middle-out credit cursor: the highest middle-out submission id
/// counted into the daily totals. Locks its row until the end of the
/// transaction (`FOR UPDATE`), so a run that reads it in order to advance
/// it holds off any other run until it commits.
pub fn get_midout_cursor(conn: &mut PgConnection) -> Result<i64> {
    let row: Option<IdRow> = diesel::sql_query(
        "SELECT last_submission_id AS id FROM midout_job_state WHERE id = 1 FOR UPDATE",
    )
    .get_result(conn)
    .optional()
    .map_err(|e| anyhow!("{e}"))?;
    row.map(|r| r.id).ok_or_else(|| {
        anyhow!(
            "midout_job_state has no row with id = 1; apply schema/migrations/2026-12-02_midout.sql"
        )
    })
}

fn set_midout_cursor(conn: &mut PgConnection, id: i64) -> Result<()> {
    let updated =
        diesel::sql_query("UPDATE midout_job_state SET last_submission_id = $1 WHERE id = 1")
            .bind::<BigInt, _>(id)
            .execute(conn)
            .map_err(|e| anyhow!("{e}"))?;
    ensure_one(updated)
}

fn ensure_one(updated: usize) -> Result<()> {
    if updated == 1 {
        Ok(())
    } else {
        Err(anyhow!(
            "midout_job_state has no row with id = 1; apply schema/migrations/2026-12-02_midout.sql"
        ))
    }
}

/// The chunks holding a field with a middle-out submission whose id is in
/// `(after_id, up_to_id]`, read by the submissions' primary key.
pub fn chunks_with_new_midout_submissions(
    conn: &mut PgConnection,
    after_id: i64,
    up_to_id: i64,
) -> Result<Vec<u32>> {
    diesel::sql_query(
        "SELECT DISTINCT f.chunk_id AS id
         FROM midout_submissions s JOIN midout_fields f ON f.id = s.field_id
         WHERE s.id > $1 AND s.id <= $2
         ORDER BY 1",
    )
    .bind::<BigInt, _>(after_id)
    .bind::<BigInt, _>(up_to_id)
    .load::<ChunkRow>(conn)
    .map_err(|e| anyhow!("{e}"))?
    .into_iter()
    .map(|r| conversions::i32_to_u32(r.id))
    .collect()
}

/// Every middle-out chunk's id.
pub fn all_midout_chunks(conn: &mut PgConnection) -> Result<Vec<u32>> {
    diesel::sql_query("SELECT id FROM midout_chunks ORDER BY id")
        .load::<ChunkRow>(conn)
        .map_err(|e| anyhow!("{e}"))?
        .into_iter()
        .map(|r| conversions::i32_to_u32(r.id))
        .collect()
}

/// What [`recompute_midout_chunks`] changed.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct MidoutProgress {
    pub chunks_recomputed: usize,
    pub chunks_updated: usize,
    pub bases_updated: usize,
}

/// Recompute the statistics of `chunk_ids` from their fields (one
/// `GROUP BY` over each chunk's fields, through `idx_midout_fields_chunk`),
/// then the `bases.checked_niceonly` and `minimum_cl` of their bases from
/// all of those bases' chunks, in one transaction. Only rows whose values
/// change are written.
pub fn recompute_midout_chunks(
    conn: &mut PgConnection,
    chunk_ids: &[u32],
) -> Result<MidoutProgress> {
    if chunk_ids.is_empty() {
        return Ok(MidoutProgress::default());
    }
    let ids = chunk_ids
        .iter()
        .map(|&id| conversions::u32_to_i32(id))
        .collect::<Result<Vec<i32>>>()?;
    conn.transaction::<_, anyhow::Error, _>(|conn| {
        let chunks_updated = diesel::sql_query(
            "UPDATE midout_chunks c
             SET checked_niceonly = s.checked_niceonly,
                 checked_twice = s.checked_twice,
                 minimum_cl = s.minimum_cl
             FROM (
                 SELECT chunk_id,
                        COALESCE(SUM(n_count) FILTER (WHERE check_level >= 1), 0) AS checked_niceonly,
                        COALESCE(SUM(n_count) FILTER (WHERE check_level >= 2), 0) AS checked_twice,
                        MIN(check_level) AS minimum_cl
                 FROM midout_fields
                 WHERE chunk_id = ANY($1)
                 GROUP BY chunk_id
             ) s
             WHERE c.id = s.chunk_id
               AND (c.checked_niceonly, c.checked_twice, c.minimum_cl)
                   IS DISTINCT FROM (s.checked_niceonly, s.checked_twice, s.minimum_cl)",
        )
        .bind::<Array<Integer>, _>(&ids)
        .execute(conn)?;
        let bases_updated = diesel::sql_query(
            "UPDATE bases b
             SET checked_niceonly = t.checked_niceonly, minimum_cl = t.minimum_cl
             FROM (
                 SELECT base_id, SUM(checked_niceonly) AS checked_niceonly,
                        MIN(minimum_cl) AS minimum_cl
                 FROM midout_chunks
                 WHERE base_id IN (SELECT base_id FROM midout_chunks WHERE id = ANY($1))
                 GROUP BY base_id
             ) t
             WHERE b.id = t.base_id
               AND (b.checked_niceonly, b.minimum_cl)
                   IS DISTINCT FROM (t.checked_niceonly, t.minimum_cl)",
        )
        .bind::<Array<Integer>, _>(&ids)
        .execute(conn)?;
        Ok(MidoutProgress {
            chunks_recomputed: ids.len(),
            chunks_updated,
            bases_updated,
        })
    })
}

/// Count the middle-out submissions that arrived since the last run into
/// the daily totals: every qualified one with an id above the cursor and at
/// most `up_to_id`, in windows of at most `max_window` ids, each committed
/// together with the cursor, so every submission is counted exactly once
/// however a run ends. Returns the windows added as `(after_id, up_to_id)`.
///
/// Changes to submissions already counted (a disqualification) are seen
/// only by `--full`, as for the n-range totals.
pub fn update_midout_totals(
    conn: &mut PgConnection,
    up_to_id: i64,
    max_window: i64,
) -> Result<Vec<(i64, i64)>> {
    ensure!(max_window > 0, "a window of {max_window} ids");
    let mut windows = Vec::new();
    loop {
        let window = conn.transaction::<_, anyhow::Error, _>(|conn| {
            let after = get_midout_cursor(conn)?;
            if after >= up_to_id {
                return Ok(None);
            }
            let up_to = up_to_id.min(after.saturating_add(max_window));
            // A nested loop over the two primary keys, as for the n-range
            // totals. `SET LOCAL` ends with the transaction.
            conn.batch_execute(
                "SET LOCAL enable_hashjoin = off; SET LOCAL enable_mergejoin = off",
            )?;
            diesel::sql_query(ADD_MIDOUT_TO_TOTALS)
                .bind::<BigInt, _>(after)
                .bind::<BigInt, _>(up_to)
                .execute(conn)?;
            set_midout_cursor(conn, up_to)?;
            Ok(Some((after, up_to)))
        })?;
        match window {
            Some(w) => windows.push(w),
            None => return Ok(windows),
        }
    }
}

/// Re-add every middle-out submission up to the cursor `up_to` to the daily
/// totals; the cursor is unchanged. Only for `cache::rebuild_search_totals`,
/// inside its transaction, which has read `up_to` with
/// [`get_midout_cursor`] (taking its lock) before deleting every daily
/// total. Returns `up_to`.
pub fn readd_midout_totals(conn: &mut PgConnection, up_to: i64) -> Result<i64> {
    diesel::sql_query(ADD_MIDOUT_TO_TOTALS)
        .bind::<BigInt, _>(0)
        .bind::<BigInt, _>(up_to)
        .execute(conn)
        .map_err(|e| anyhow!("{e}"))?;
    Ok(up_to)
}
