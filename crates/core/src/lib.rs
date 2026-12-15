//! Core data model of Happenings.
//!
//! Types follow schema.org names where a schema.org term exists. Sources and agents
//! produce [`EventCandidate`]s; only the matching stage turns them into stored events
//! (see ADR 0007).

/// The schema.org event type, used for tabs and filtering.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub enum SchemaType {
    Event,
    MusicEvent,
    TheaterEvent,
    DanceEvent,
    ExhibitionEvent,
    EducationEvent,
    ComedyEvent,
    LiteraryEvent,
    ScreeningEvent,
    Festival,
}

/// Who may see a record (see docs/architecture.md, network model).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Default)]
pub enum Visibility {
    #[default]
    Public,
    Unlisted,
    Circle,
    Private,
}

/// Where a candidate came from. Every stored fact links back to one of these.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Provenance {
    /// Channel identifier, e.g. `open-ground/website`.
    pub channel: String,
    /// Extractor that produced the candidate, e.g. `ical`, `jsonld`, `recipe`, `llm`.
    pub extractor: String,
    /// Model name if an LLM was involved.
    pub model: Option<String>,
    /// Hash of the raw input, used to skip unchanged pages.
    pub raw_hash: String,
}

/// An event as delivered by a source or agent, before matching.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct EventCandidate {
    pub title: String,
    pub schema_type: SchemaType,
    /// Start as an ISO 8601 string; parsed and normalized during matching.
    pub start_date: String,
    pub end_date: Option<String>,
    pub venue_name: Option<String>,
    pub url: Option<String>,
    pub performers: Vec<String>,
    pub visibility: Visibility,
    pub provenance: Provenance,
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn default_visibility_is_public() {
        assert_eq!(Visibility::default(), Visibility::Public);
    }
}
