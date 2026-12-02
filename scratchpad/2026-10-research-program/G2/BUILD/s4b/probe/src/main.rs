//! S4b probe: read-only uses of the branch's library (no change to the branch).
use anyhow::{Result, bail};
use diesel::{Connection, PgConnection};
use nice_common::client_process::get_num_unique_digits;
use nice_common::midout::arith::unique_digits;
use nice_common::midout::coord::Coord;
use nice_common::midout::validate::{FieldRow, check_against_field, parse_submission};
use nice_common::midout::wire;

fn xorshift(seed: u64) -> impl FnMut() -> u64 {
    let mut x = seed;
    move || {
        x ^= x << 13;
        x ^= x >> 7;
        x ^= x << 17;
        x
    }
}

/// The device's niceness test (arith) against the server's (client_process), on random n of each base's range,
/// and on every n of small bases' ranges.
fn niceness() -> Result<()> {
    for b in [64u32, 65] {
        let c = Coord::for_base(b)?;
        let mut r = xorshift(0x9E37_79B9_7F4A_7C15 ^ u64::from(b));
        let (mut agree, mut n_tested) = (0u64, 0u64);
        for _ in 0..200_000 {
            let y = (u128::from(r()) << 64) | u128::from(r());
            let n = c.start() + y % (c.end() - c.start());
            let (u_dev, nice_dev) = unique_digits(n, b);
            let u_srv = get_num_unique_digits(n, b);
            n_tested += 1;
            if u_dev == u_srv && nice_dev == (u_srv == b) {
                agree += 1;
            } else {
                println!("DISAGREE b{b} n {n}: device {u_dev} {nice_dev}, server {u_srv}");
            }
        }
        println!("niceness b{b}: {agree}/{n_tested} agree");
    }
    for b in 5u32..=30 {
        let Ok(c) = Coord::with_digits(b, 0, 1, 0) else { continue };
        let span = c.end() - c.start();
        if span > 3_000_000 {
            continue;
        }
        let mut nice = Vec::new();
        for n in c.start()..c.end() {
            let (u_dev, nice_dev) = unique_digits(n, b);
            let u_srv = get_num_unique_digits(n, b);
            if u_dev != u_srv || nice_dev != (u_srv == b) {
                bail!("DISAGREE b{b} n {n}: device {u_dev} {nice_dev}, server {u_srv}");
            }
            if nice_dev {
                nice.push(n);
            }
        }
        println!("niceness b{b}: all {span} n agree; nice {nice:?}");
    }
    Ok(())
}

/// A claim body from the API (a file) read as the client reads it, and the client's field checks.
fn claim(path: &str) -> Result<()> {
    let body = std::fs::read(path)?;
    let a = wire::claim_answer(200, &body)?;
    let wire::ClaimAnswer::Field(c) = a else { bail!("empty") };
    let (k0, k1, q0) = wire::parse_coordinate_id(&c.coordinate)?;
    let coord = Coord::with_digits(c.base, k0, k1, q0)?;
    let v_size = c.range_end - c.range_start;
    let ts = coord.field_digits(c.range_start, v_size)?;
    let n = coord.n_count(c.range_start, v_size)?;
    println!(
        "claim {} base {} {}: v [{}, +{v_size}) t {ts:?} n_count {n} (claim says {}) known {}",
        c.claim_id, c.base, c.coordinate, c.range_start, c.range_size, coord.is_known()
    );
    let f = wire::FieldId::of_claim(&c)?;
    println!("field id as submitted: {}", serde_json::to_string(&f)?);
    Ok(())
}

/// Insert a base with the insertion script's library core (as scripts/insert_midout_fields.rs calls it).
fn insert(url: &str, base: u32, coordinate: &str) -> Result<()> {
    let mut conn = PgConnection::establish(url)?;
    let t = std::time::Instant::now();
    let r = nice_common::db_util::midout::insert_midout_base_rows(&mut conn, base, coordinate);
    println!("insert base {base} {coordinate}: {r:?} in {:.1} s", t.elapsed().as_secs_f64());
    Ok(())
}

/// A body checked against a field row without a database (the server's check 3).
fn check(body_path: &str, base: u32, coordinate: &str, v_start: u128, v_size: u128, n_count: u128) -> Result<()> {
    let body = parse_submission(&std::fs::read(body_path)?).map_err(|e| anyhow::anyhow!("{e:?}"))?;
    let row = FieldRow { base, coordinate: coordinate.to_string(), v_start, v_size, n_count };
    let coord = row.coord()?;
    println!("{:?}", check_against_field(&body, &row, &coord));
    Ok(())
}

fn main() -> Result<()> {
    let a: Vec<String> = std::env::args().collect();
    match a.get(1).map(String::as_str) {
        Some("niceness") => niceness(),
        Some("claim") => claim(&a[2]),
        Some("insert") => insert(&a[2], a[3].parse()?, &a[4]),
        Some("check") => check(&a[2], a[3].parse()?, &a[4], a[5].parse()?, a[6].parse()?, a[7].parse()?),
        _ => bail!("usage: niceness | claim FILE | insert URL BASE COORD | check BODY BASE COORD VSTART VSIZE NCOUNT"),
    }
}
