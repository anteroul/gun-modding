//! File formats used by GUN (2005, Neversoft, PC port of the Xbox build).

pub mod character;
pub mod checksum;
pub mod dbg;
pub mod game;
pub mod geometry;
pub mod lzss;
pub mod mission;
pub mod modding;
pub mod model;
pub mod pak;
pub mod pe;
pub mod qb;
pub mod script;
pub mod text;

pub use checksum::qbkey;

#[derive(Debug, thiserror::Error)]
pub enum Error {
    #[error("unexpected end of data at {0:#x}")]
    Truncated(usize),
    #[error("{0}")]
    Format(String),
}

pub type Result<T> = std::result::Result<T, Error>;
