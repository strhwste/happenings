//! Plugin interfaces for Happenings.
//!
//! There are four plugin kinds: sources, enrichment, UI and outputs. Every plugin
//! ships a manifest that declares what it reads, writes and needs; the core enforces it.

use happenings_core::EventCandidate;

/// The four kinds of plugins.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub enum PluginKind {
    Source,
    Enrichment,
    Ui,
    Output,
}

/// What a plugin declares before installation. Parsed from `manifest.toml` in milestone 1.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Manifest {
    pub name: String,
    pub version: String,
    pub kind: PluginKind,
    /// Event fields the plugin may read.
    pub reads: Vec<String>,
    /// Annotation namespace the plugin writes to (enrichment plugins only).
    pub writes_namespace: Option<String>,
    /// LLM role the plugin needs, e.g. `extraction`.
    pub llm_role: Option<String>,
    /// Whether the plugin needs network access.
    pub network: bool,
}

/// Error returned by plugins.
#[derive(Debug)]
pub struct PluginError(pub String);

impl std::fmt::Display for PluginError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(&self.0)
    }
}

impl std::error::Error for PluginError {}

/// Turns raw input from a channel (a feed, a page) into event candidates.
pub trait Extractor {
    /// Short identifier, e.g. `ical`, `jsonld`, `recipe`, `llm`.
    fn id(&self) -> &'static str;

    /// Extract candidates from raw bytes fetched from `channel`.
    fn extract(&self, channel: &str, raw: &[u8]) -> Result<Vec<EventCandidate>, PluginError>;
}
