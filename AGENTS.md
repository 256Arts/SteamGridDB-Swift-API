# SteamGridDB Swift API

A Swift package client for the [SteamGridDB](https://www.steamgriddb.com) REST API — fetches game
metadata and image assets (grids, heroes, logos, icons) for use in game-library-style apps. See
README.md for the public usage example.

## Build

Swift package, tools version 6.2. Platforms: iOS 17+, macOS 14+, tvOS 17+, visionOS 1+, watchOS 10+.

```
swift build
```

## Structure

Single target `SteamGridDBSwiftAPI` under `Sources/SteamGridDBSwiftAPI/`:

- `SteamGridDB.swift` — the entry point. `SteamGridDB` is a `Sendable` struct holding the API key
  and exposing `search`, `game`, `grids`, `heroes`, `logos`, and `icons`. All requests funnel
  through the private `fetch(_:from:queryItems:)`, which builds the URL against
  `baseURL` (`https://www.steamgriddb.com/api/v2`), sets the `Authorization: Bearer` header, and
  decodes JSON.
- `Parameters.swift` — request-side enums (styles, dimensions, mime types, platforms) used to
  build query items.
- `Decodables.swift` — response-side `Decodable` types (`Game`, `Image`, and the `*Result`
  wrappers returned by the API).
- `PrivacyInfo.xcprivacy` — Apple privacy manifest.

No secrets, config files, or generated code are required to build — callers supply their own API
key at `SteamGridDB(apiKey:)` init.
