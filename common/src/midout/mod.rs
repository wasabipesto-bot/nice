//! The middle-out join (development; a working name): a nice-only search
//! whose work unit is a range of a per-base coordinate instead of a range of
//! n.
//!
//! - [`coord`]: the work unit. A field is `(base, v_start, v_size)` of a
//!   coordinate named in the claim; base 64's default fixes a few central
//!   digits of n (5–7) and nothing else. This is the only part that would
//!   ever touch the server, and it knows nothing of the join.
//!
//! # Tests
//!
//! - **(a) ordinary** (not ignored, CPU only, seconds): the coordinate
//!   (bijection, padding, the digits a field fixes). They run in every
//!   `cargo test`.

pub mod coord;

pub use coord::Coord;
