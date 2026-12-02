//! The middle-out endpoints: `GET /claim/midout` and `POST /submit/midout`
//! (the wire is `nice_common::midout::wire`). They share no table, queue or
//! claim id with the n-range modes.

use chrono::{TimeDelta, Utc};
use nice_common::CLAIM_DURATION_HOURS;
use nice_common::db_util::PgPool;
use nice_common::db_util::midout::{MidoutSubmitError, submit_midout, try_claim_midout_field};
use nice_common::midout::validate::{BodyRefusal, MAX_BODY_BYTES, parse_submission};
use nice_common::midout::wire::{CoordClaim, Reply};
use rocket::State;
use rocket::data::{Data, ToByteUnit};
use rocket::http::Status;
use rocket::response::status::Custom;
use rocket::serde::json::Json;

use crate::db_conn;
use crate::helpers::{
    ApiErrorBody, ApiResult, bad_request_error, conflict_error, internal_error, not_found_error,
    payload_too_large_error, service_unavailable_error, unprocessable_entity_error,
};

/// The answer to a middle-out claim: a field, or `204` when none is
/// claimable (no middle-out base yet, every field searched, or every
/// unsearched field held by a live claim).
#[derive(Responder)]
pub enum ClaimAnswer {
    Field(Json<CoordClaim>),
    Empty(Status),
}

/// Hand out the next middle-out field. `503` when the database cannot be
/// reached or the claim cannot be recorded (the client retries).
#[get("/claim/midout")]
pub fn claim_midout(pool: &State<PgPool>) -> Result<ClaimAnswer, Custom<Json<ApiErrorBody>>> {
    let mut conn = db_conn(pool)?;
    let maximum_timestamp = Utc::now() - TimeDelta::hours(CLAIM_DURATION_HOURS);
    let claimed = try_claim_midout_field(&mut conn, maximum_timestamp, "unknown").map_err(|e| {
        service_unavailable_error(format!(
            "Database error while claiming a middle-out field: {e}"
        ))
    })?;
    let Some((claim, field)) = claimed else {
        return Ok(ClaimAnswer::Empty(Status::NoContent));
    };
    tracing::info!(
        search_mode = "midout",
        field_id = %claim.field_id,
        claim_id = %claim.claim_id,
        base = field.base,
        "New Claim"
    );
    Ok(ClaimAnswer::Field(Json(field.claim(claim.claim_id))))
}

/// Record a middle-out submission; every refusal is a 4xx with a message,
/// and nothing is written for it. The checks and their order are
/// `submit_midout`'s and `parse_submission`'s.
#[post("/submit/midout", data = "<data>")]
pub async fn submit_midout_route(data: Data<'_>, pool: &State<PgPool>) -> ApiResult<Reply> {
    let read = data
        .open(MAX_BODY_BYTES.bytes())
        .into_bytes()
        .await
        .map_err(|e| bad_request_error(format!("Could not read the body: {e}")))?;
    if !read.is_complete() {
        return Err(payload_too_large_error(format!(
            "A body of more than {MAX_BODY_BYTES} bytes."
        )));
    }
    let body = parse_submission(&read.into_inner()).map_err(|r| match r {
        BodyRefusal::Malformed(m) => bad_request_error(m),
        BodyRefusal::TooLarge(m) => payload_too_large_error(m),
    })?;

    let mut conn = db_conn(pool)?;
    let recorded = submit_midout(&mut conn, &body, "unknown").map_err(|e| match e {
        MidoutSubmitError::UnknownClaim(_) => not_found_error(e.to_string()),
        MidoutSubmitError::NotTheField(m) => unprocessable_entity_error(m),
        MidoutSubmitError::Conflict(m) => conflict_error(m),
        MidoutSubmitError::Internal(m) => internal_error(m),
        MidoutSubmitError::Database(_) => {
            service_unavailable_error(format!("The submission was not recorded ({e}); retry."))
        }
    })?;
    let submission_id = u64::try_from(recorded.submission_id)
        .map_err(|_| internal_error("submission id past u64"))?;
    tracing::info!(
        search_mode = "midout",
        claim_id = %body.claim_id,
        submission_id,
        status = ?recorded.status,
        matches_canon = ?recorded.matches_canon,
        username = body.username,
        "New Submission"
    );
    Ok(Json(Reply {
        submission_id,
        status: recorded.status,
    }))
}

#[cfg(test)]
#[allow(clippy::needless_pass_by_value)]
mod tests {
    //! The endpoints' answers, one test per row of the submit table, against
    //! a real `PostgreSQL` through Rocket's local client.
    //!
    //! Skipped unless `NICE_TEST_DATABASE_URL` is set (deliberately not
    //! `DATABASE_URL`: the fixture truncates the tables). Point it at a
    //! scratch database with `schema/schema.sql` loaded (see
    //! `common/tests/claim_queries.rs` for the setup commands).
    //!
    //! The fixture is base 10 under the coordinate `midout:0,1,0`: ten
    //! fields, one per last digit of n, each of 6 in v. The field of last
    //! digit `t` has id `t + 1`; the one of 9 holds the nice number 69, and
    //! those of 0 to 6 are padded (40 to 46 are below the range: 5 n in 6
    //! of v).

    use super::*;
    use diesel::prelude::*;
    use diesel::r2d2::{ConnectionManager, Pool};
    use diesel::sql_query;
    use nice_common::db_util::midout::{
        insert_midout_base, insert_midout_chunk, insert_midout_fields,
    };
    use rocket::http::ContentType;
    use rocket::local::blocking::Client;
    use rocket::serde::json::{Value, json};

    const COORD: &str = "midout:0,1,0";
    const START: u128 = 47;
    const Q: u128 = 6;

    fn pool(url: &str) -> PgPool {
        Pool::builder()
            .max_size(4)
            .connection_timeout(std::time::Duration::from_secs(3))
            .build_unchecked(ConnectionManager::new(url))
    }

    fn client(pool: PgPool) -> Client {
        let rocket = rocket::build().manage(pool).mount(
            "/",
            routes![claim_midout, submit_midout_route, crate::submit],
        );
        Client::tracked(rocket).expect("rocket")
    }

    fn reset(conn: &mut PgConnection, with_base: bool) {
        sql_query("DROP TRIGGER IF EXISTS midout_test_failing_write ON midout_fields")
            .execute(conn)
            .expect("drop the test trigger");
        sql_query("TRUNCATE fields, chunks, bases RESTART IDENTITY CASCADE")
            .execute(conn)
            .expect("truncate");
        if !with_base {
            return;
        }
        sql_query(
            "INSERT INTO bases (id, range_start, range_end, range_size) VALUES (10, 47, 100, 53)",
        )
        .execute(conn)
        .expect("insert base");
        insert_midout_base(conn, 10, COORD).unwrap();
        let chunk = insert_midout_chunk(conn, 10, START, START + 10 * Q, 53).unwrap();
        let fields: Vec<(u128, u128)> = (0..10).map(|t| (START + t * Q, Q)).collect();
        assert_eq!(insert_midout_fields(conn, 10, chunk, &fields).unwrap(), 10);
    }

    /// Claim until the field of last digit `t` comes out; its claim id.
    fn claim_of(c: &Client, t: u128) -> u128 {
        for _ in 0..10 {
            let r = c.get("/claim/midout").dispatch();
            assert_eq!(r.status(), Status::Ok);
            let claim: CoordClaim = r.into_json().unwrap();
            if claim.range_start == START + t * Q {
                return claim.claim_id;
            }
        }
        panic!("field {t} was not handed out");
    }

    fn body(claim_id: u128, t: u128, numbers: &[&str], survivors: u64) -> Value {
        let n_count = if t < 7 { 5 } else { 6 };
        json!({
            "claim_id": claim_id, "username": "test", "client_version": "3.4.9-dev",
            "field": {"base": 10, "coordinate": COORD, "v_start": (START + t * Q).to_string(),
                      "v_size": Q.to_string(), "range_size": n_count.to_string()},
            "nice_numbers": numbers, "shape": "0,2", "survivors": survivors,
            "checked": survivors.min(1), "slices": 1,
            "telemetry": {"route": "midout"}
        })
    }

    fn post(c: &Client, b: &Value) -> (Status, Value) {
        post_raw(c, &b.to_string())
    }

    fn post_raw(c: &Client, b: &str) -> (Status, Value) {
        let r = c
            .post("/submit/midout")
            .header(ContentType::JSON)
            .body(b)
            .dispatch();
        let s = r.status();
        (s, r.into_json().unwrap_or(Value::Null))
    }

    fn level(conn: &mut PgConnection, t: i64) -> (i32, Option<i64>) {
        #[derive(QueryableByName)]
        struct L {
            #[diesel(sql_type = diesel::sql_types::Integer)]
            check_level: i32,
            #[diesel(sql_type = diesel::sql_types::Nullable<diesel::sql_types::BigInt>)]
            canon_submission_id: Option<i64>,
        }
        let l: L = sql_query(format!(
            "SELECT check_level, canon_submission_id FROM midout_fields WHERE id = {}",
            t + 1
        ))
        .get_result(conn)
        .unwrap();
        (l.check_level, l.canon_submission_id)
    }

    fn count(conn: &mut PgConnection, sql: &str) -> i64 {
        #[derive(QueryableByName)]
        struct N {
            #[diesel(sql_type = diesel::sql_types::BigInt)]
            n: i64,
        }
        sql_query(sql).get_result::<N>(conn).unwrap().n
    }

    /// Age a claim and its field past the claim duration.
    fn expire(conn: &mut PgConnection, claim_id: u128) {
        sql_query(format!(
            "UPDATE midout_claims SET claim_time = NOW() - INTERVAL '2 hours' WHERE id = {claim_id}"
        ))
        .execute(conn)
        .unwrap();
        sql_query(format!(
            "UPDATE midout_fields SET last_claim_time = NOW() - INTERVAL '2 hours'
             WHERE id = (SELECT field_id FROM midout_claims WHERE id = {claim_id})"
        ))
        .execute(conn)
        .unwrap();
    }

    /// No middle-out base: 204. Then the fields in order, ids from 10^15,
    /// and 204 again once every field is held.
    fn claims_answer_204_then_fields(url: &str, conn: &mut PgConnection) {
        reset(conn, false);
        let c = client(pool(url));
        assert_eq!(
            c.get("/claim/midout").dispatch().status(),
            Status::NoContent
        );
        reset(conn, true);
        let mut got = Vec::new();
        for _ in 0..10 {
            let r = c.get("/claim/midout").dispatch();
            assert_eq!(r.status(), Status::Ok);
            let claim: CoordClaim = r.into_json().unwrap();
            assert!(claim.claim_id >= 1_000_000_000_000_000);
            assert_eq!((claim.base, claim.coordinate.as_str()), (10, COORD));
            got.push((claim.range_start, claim.range_end, claim.range_size));
        }
        let want: Vec<_> = (0..10)
            .map(|t| {
                (
                    START + t * Q,
                    START + (t + 1) * Q,
                    if t < 7 { 5 } else { 6 },
                )
            })
            .collect();
        assert_eq!(got, want);
        assert_eq!(
            c.get("/claim/midout").dispatch().status(),
            Status::NoContent
        );
    }

    /// Row 1: what does not parse is 400; a body over the limit and
    /// telemetry over 16 KiB are 413; nothing is written.
    fn row1_unparsable_and_oversized(url: &str, conn: &mut PgConnection) {
        reset(conn, true);
        let c = client(pool(url));
        let id = claim_of(&c, 9);
        assert_eq!(post_raw(&c, "not json").0, Status::BadRequest);
        let mut b = body(id, 9, &["69"], 1);
        b["claim_id"] = json!(id.to_string());
        assert_eq!(post(&c, &b).0, Status::BadRequest);
        let mut b = body(id, 9, &["69"], 1);
        b["nice_numbers"] = json!([69]);
        assert_eq!(post(&c, &b).0, Status::BadRequest);
        let mut b = body(id, 9, &["69"], 1);
        b["telemetry"] = json!({"pad": "x".repeat(17 * 1024)});
        let (s, e) = post(&c, &b);
        assert_eq!(s, Status::PayloadTooLarge, "{e}");
        let mut b = body(id, 9, &["69"], 1);
        b["username"] = json!("x".repeat(MAX_BODY_BYTES + 1));
        assert_eq!(post(&c, &b).0, Status::PayloadTooLarge);
        // A NUL, which PostgreSQL cannot store in a string or in JSONB, in
        // any string of the body: 400 with the JSON error body.
        for (path, value) in [
            ("username", json!("a\u{0}b")),
            ("client_version", json!("3.4.9\u{0}")),
            ("shape", json!("0,2\u{0}")),
            ("telemetry", json!({"gpu": "x\u{0}"})),
            ("telemetry", json!({"nested": [{"k": "\u{0}"}]})),
            ("telemetry", json!({"k\u{0}": 1})),
        ] {
            let mut b = body(id, 9, &["69"], 1);
            b[path] = value;
            let (s, e) = post(&c, &b);
            assert_eq!(s, Status::BadRequest, "{path}: {e}");
            assert_eq!(e["error"], "bad_request", "{e}");
            assert!(e["message"].as_str().unwrap().contains("NUL"), "{e}");
        }
        assert_eq!(
            count(conn, "SELECT COUNT(*) AS n FROM midout_submissions"),
            0
        );
    }

    /// Row 2: an id that is not a middle-out claim is 404.
    fn row2_unknown_claim(url: &str, conn: &mut PgConnection) {
        reset(conn, true);
        let c = client(pool(url));
        let id = claim_of(&c, 9);
        let (s, e) = post(&c, &body(id + 1000, 9, &["69"], 1));
        assert_eq!(s, Status::NotFound, "{e}");
        assert_eq!(e["error"], "not_found");
        assert_eq!(post(&c, &body(1, 9, &["69"], 1)).0, Status::NotFound);
        let huge = body(1, 9, &["69"], 1)
            .to_string()
            .replace("\"claim_id\":1,", &format!("\"claim_id\":{},", u128::MAX));
        assert_eq!(post_raw(&c, &huge).0, Status::NotFound);
    }

    /// Row 3: another field's body under this claim is 422.
    fn row3_another_field(url: &str, conn: &mut PgConnection) {
        reset(conn, true);
        let c = client(pool(url));
        let id = claim_of(&c, 9);
        let (s, e) = post(&c, &body(id, 8, &[], 0));
        assert_eq!(s, Status::UnprocessableEntity, "{e}");
        assert!(
            e["message"].as_str().unwrap().contains("another field"),
            "{e}"
        );
        assert_eq!(level(conn, 9), (0, None));
        assert_eq!(level(conn, 8), (0, None));
    }

    /// Row 4: a number outside the field, or not nice, is 422.
    fn row4_numbers(url: &str, conn: &mut PgConnection) {
        reset(conn, true);
        let c = client(pool(url));
        let id = claim_of(&c, 9);
        let (s, e) = post(&c, &body(id, 9, &["68"], 1));
        assert_eq!(s, Status::UnprocessableEntity, "{e}");
        assert!(e["message"].as_str().unwrap().contains("not in the field"));
        let (s, e) = post(&c, &body(id, 9, &["59"], 1));
        assert_eq!(s, Status::UnprocessableEntity, "{e}");
        assert!(e["message"].as_str().unwrap().contains("not nice"));
        assert_eq!(
            count(conn, "SELECT COUNT(*) AS n FROM midout_submissions"),
            0
        );
    }

    /// Row 5: counters missing, or a wrong slice count, is 422.
    fn row5_counters(url: &str, conn: &mut PgConnection) {
        reset(conn, true);
        let c = client(pool(url));
        let id = claim_of(&c, 9);
        let mut b = body(id, 9, &["69"], 1);
        b.as_object_mut().unwrap().remove("slices");
        let (s, e) = post(&c, &b);
        assert_eq!(s, Status::UnprocessableEntity, "{e}");
        let mut b = body(id, 9, &["69"], 1);
        b["slices"] = json!(2);
        let (s, e) = post(&c, &b);
        assert_eq!(s, Status::UnprocessableEntity, "{e}");
        assert!(e["message"].as_str().unwrap().contains("slices 2"));
        assert_eq!(level(conn, 9), (0, None));
    }

    /// Row 6: the same body again is 200 `already_recorded` with the stored
    /// id (telemetry aside); another result under the claim is 409.
    fn row6_resubmission(url: &str, conn: &mut PgConnection) {
        reset(conn, true);
        let c = client(pool(url));
        let id = claim_of(&c, 9);
        let (s, first) = post(&c, &body(id, 9, &["69"], 1));
        assert_eq!(s, Status::Ok);
        assert_eq!(first["status"], "canon");
        let (s, again) = post(&c, &body(id, 9, &["69"], 1));
        assert_eq!(s, Status::Ok);
        assert_eq!(again["status"], "already_recorded");
        assert_eq!(again["submission_id"], first["submission_id"]);
        let mut b = body(id, 9, &["69"], 1);
        b["telemetry"] = json!({"retry": 2});
        assert_eq!(post(&c, &b).1["status"], "already_recorded");
        let (s, e) = post(&c, &body(id, 9, &["69"], 2));
        assert_eq!(s, Status::Conflict, "{e}");
        assert_eq!(e["error"], "conflict");
        let (s, _) = post(&c, &body(id, 9, &[], 0));
        assert_eq!(s, Status::Conflict);
        assert_eq!(
            count(conn, "SELECT COUNT(*) AS n FROM midout_submissions"),
            1
        );
    }

    /// Row 7: a field at level 0 takes its first submission as canon, also
    /// after the claim expired and the field was handed out again; the
    /// numbers are stored as decimal strings.
    fn row7_late_canon(url: &str, conn: &mut PgConnection) {
        reset(conn, true);
        let c = client(pool(url));
        let first = claim_of(&c, 9);
        expire(conn, first);
        let second = claim_of(&c, 9);
        assert_ne!(first, second);
        let (s, r) = post(&c, &body(first, 9, &["69"], 1));
        assert_eq!(s, Status::Ok);
        assert_eq!(r["status"], "canon");
        let canon = r["submission_id"].as_i64().unwrap();
        assert_eq!(level(conn, 9), (1, Some(canon)));
        assert_eq!(
            count(
                conn,
                "SELECT COUNT(*) AS n FROM midout_submissions
                 WHERE numbers = '[\"69\"]' AND matches_canon IS NULL AND shape = '0,2'
                   AND survivors = 1 AND checked = 1 AND slices = 1"
            ),
            1
        );
        // A searched field is not handed out again, even with its claim
        // expired (every other field is held).
        expire(conn, second);
        assert_eq!(
            c.get("/claim/midout").dispatch().status(),
            Status::NoContent
        );
    }

    /// Row 8: a field searched before stores a check; an agreeing check
    /// takes the field to level 2, a disagreeing one is recorded with
    /// `matches_canon = false` and leaves it at 1.
    fn row8_checks(url: &str, conn: &mut PgConnection) {
        reset(conn, true);
        let client = client(pool(url));
        let first = claim_of(&client, 9);
        expire(conn, first);
        let second = claim_of(&client, 9);
        assert_eq!(
            post(&client, &body(first, 9, &["69"], 1)).1["status"],
            "canon"
        );
        let (status, reply) = post(&client, &body(second, 9, &["69"], 1));
        assert_eq!(status, Status::Ok);
        assert_eq!(reply["status"], "check");
        assert_eq!(level(conn, 9).0, 2);
        assert_eq!(
            count(
                conn,
                "SELECT COUNT(*) AS n FROM midout_submissions WHERE field_id = 10 AND matches_canon = true"
            ),
            1
        );

        reset(conn, true);
        let first = claim_of(&client, 7);
        expire(conn, first);
        let second = claim_of(&client, 7);
        assert_eq!(post(&client, &body(first, 7, &[], 0)).1["status"], "canon");
        let (status, reply) = post(&client, &body(second, 7, &[], 1));
        assert_eq!(status, Status::Ok);
        assert_eq!(reply["status"], "check");
        assert_eq!(level(conn, 7).0, 1);
        assert_eq!(
            count(
                conn,
                "SELECT COUNT(*) AS n FROM midout_submissions WHERE field_id = 8 AND matches_canon = false"
            ),
            1
        );
    }

    /// A middle-out claim id posted to the n-range `/submit` is an unknown
    /// claim there (400 "Invalid `claim_id`"), and records nothing.
    fn a_midout_claim_id_on_the_old_submit(url: &str, conn: &mut PgConnection) {
        reset(conn, true);
        let c = client(pool(url));
        let id = claim_of(&c, 9);
        let r = c
            .post("/submit")
            .header(ContentType::JSON)
            .body(
                json!({"claim_id": id, "username": "test", "client_version": "3.4.9-dev",
                       "unique_distribution": null, "nice_numbers": [{"number": 69, "num_uniques": 10}]})
                .to_string(),
            )
            .dispatch();
        assert_eq!(r.status(), Status::BadRequest);
        let e: Value = r.into_json().unwrap();
        assert!(
            e["message"].as_str().unwrap().contains("Invalid claim_id"),
            "{e}"
        );
        assert_eq!(count(conn, "SELECT COUNT(*) AS n FROM submissions"), 0);
        assert_eq!(
            count(conn, "SELECT COUNT(*) AS n FROM midout_submissions"),
            0
        );
        assert_eq!(level(conn, 9), (0, None));
    }

    /// A write that fails in the middle of the submit transaction, after
    /// the submission row is inserted and before the field is updated: 503,
    /// and nothing of the submission remains (no row, the field still
    /// unsearched). Once the fault is gone the same body is the canon.
    fn a_write_failing_mid_transaction(url: &str, conn: &mut PgConnection) {
        reset(conn, true);
        let c = client(pool(url));
        let claim = claim_of(&c, 9);
        sql_query(
            "CREATE OR REPLACE FUNCTION midout_test_fail() RETURNS trigger AS $$
             BEGIN RAISE EXCEPTION 'injected failure'; END $$ LANGUAGE plpgsql",
        )
        .execute(conn)
        .unwrap();
        // Claims update last_claim_time only; the submit sets the level.
        sql_query(
            "CREATE TRIGGER midout_test_failing_write BEFORE UPDATE OF check_level ON midout_fields
             FOR EACH ROW EXECUTE FUNCTION midout_test_fail()",
        )
        .execute(conn)
        .unwrap();
        let b = body(claim, 9, &["69"], 1);
        let (s, r) = post(&c, &b);
        assert_eq!(s, Status::ServiceUnavailable, "{r}");
        assert_eq!(
            count(conn, "SELECT COUNT(*) AS n FROM midout_submissions"),
            0
        );
        assert_eq!(level(conn, 9), (0, None));
        assert_eq!(
            count(
                conn,
                "SELECT COUNT(*) AS n FROM midout_claims WHERE field_id = 10"
            ),
            1
        );
        sql_query("DROP TRIGGER midout_test_failing_write ON midout_fields")
            .execute(conn)
            .unwrap();
        sql_query("DROP FUNCTION midout_test_fail()")
            .execute(conn)
            .unwrap();
        let (s, r) = post(&c, &b);
        assert_eq!(s, Status::Ok);
        assert_eq!(r["status"], "canon");
        let id = r["submission_id"].as_i64().unwrap();
        assert_eq!(level(conn, 9), (1, Some(id)));
        assert_eq!(
            count(conn, "SELECT COUNT(*) AS n FROM midout_submissions"),
            1
        );
    }

    #[test]
    fn midout_endpoints_against_postgres() {
        let Ok(url) = std::env::var("NICE_TEST_DATABASE_URL") else {
            eprintln!("skipping: NICE_TEST_DATABASE_URL is not set");
            return;
        };
        let _serial = crate::DB_TESTS
            .lock()
            .unwrap_or_else(std::sync::PoisonError::into_inner);
        let mut conn = PgConnection::establish(&url).expect("connect to the test database");
        claims_answer_204_then_fields(&url, &mut conn);
        row1_unparsable_and_oversized(&url, &mut conn);
        row2_unknown_claim(&url, &mut conn);
        row3_another_field(&url, &mut conn);
        row4_numbers(&url, &mut conn);
        row5_counters(&url, &mut conn);
        row6_resubmission(&url, &mut conn);
        row7_late_canon(&url, &mut conn);
        row8_checks(&url, &mut conn);
        a_midout_claim_id_on_the_old_submit(&url, &mut conn);
        a_write_failing_mid_transaction(&url, &mut conn);
    }

    /// Without a database both endpoints answer 503 (retried by the client),
    /// a body that does not parse still 400.
    #[test]
    fn without_a_database_both_answer_503() {
        let c = client(pool("postgres://nobody:none@127.0.0.1:9/none"));
        assert_eq!(
            c.get("/claim/midout").dispatch().status(),
            Status::ServiceUnavailable
        );
        assert_eq!(
            post(&c, &body(1_000_000_000_000_000, 9, &["69"], 1)).0,
            Status::ServiceUnavailable
        );
        assert_eq!(post_raw(&c, "{}").0, Status::BadRequest);
    }
}
