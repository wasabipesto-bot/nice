//! The middle-out join (development; a working name): a nice-only search
//! whose work unit is a range of a per-base coordinate instead of a range of
//! n.
//!
//! - [`coord`]: the work unit. A field is `(base, v_start, v_size)` of a
//!   coordinate named in the claim; base 64's default fixes a few central
//!   digits of n (5–7) and nothing else. This is the only part that would
//!   ever touch the server, and it knows nothing of the join.
//! - [`cpu`]: the join's exact CPU reference (any base 3–128, generic masks),
//!   the oracle for a device path and for audits.
//!
//! A search of a field returns its nice numbers and two exact counters,
//! `survivors` and `checked` ([`cpu::FieldOutcome`]); both are properties of
//! (shape, field).
//!
//! # Tests
//!
//! - **(a) ordinary** (not ignored, CPU only, seconds): the coordinate
//!   (bijection, padding, the digits a field fixes), the CPU reference
//!   against brute force on small bases, the top certificate. They run in
//!   every `cargo test`.
//! - **(c) long** (feature `midout-box-tests`, in no default or umbrella
//!   set, so CI never builds them): the CPU reference on every slice of the
//!   small bases, on real slices of bases 64 and 65, and against staged
//!   data. Their sizes come from `MIDOUT_*` variables, each documented on
//!   its test.

pub mod arith;
pub mod coord;
pub mod cpu;
pub mod mask;

pub use coord::Coord;
pub use cpu::{FieldOutcome, Shape};
