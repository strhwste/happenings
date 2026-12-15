//! The Happenings binary. Starts the API, MCP server, web UI and scheduler.
//! For now it only prints its version; milestone 1 adds the real server.

fn main() {
    println!("happenings {}", env!("CARGO_PKG_VERSION"));
}
