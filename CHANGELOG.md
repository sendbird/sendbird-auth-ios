# Changelog

## [1.2.4](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.2.4) (Dec 10, 2026)
### Changes
- Fixed rare crashes when copying or decoding malformed data, when a dictionary that cannot be written as JSON was decoded, and when the session key was cleared during a failed connect. (#228)
- Capped stores that could grow without limit, deleted temporary upload files, and checked limits received from the server. (#227)

## [1.2.3](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.2.3) (Nov 19, 2026)
### Changes
- Fixed an issue where a `connect()` call still waiting to start was not answered, or opened a connection, after the user logged out. It now fails once with `connectionCanceled`. (#223)
- Fixed an issue where `connect()` never called its completion handler when the WebSocket URL could not be parsed. It now fails with an error. (#222)
- Fixed an issue where requests waiting in the queue when the user logged out never received a response. They now fail with `connectionCanceled`. (#219)
- Fixed an issue where cleanup from a previous logout could close the connection of the next login. (#219)
- Fixed a possible crash when the SDK was initialized again while commands were being dispatched. (#218)
- Fixed an issue where retrying after a server BUSY response reconnected immediately and without limit, or logged the user out. Retries now use the reconnection backoff and retry limit. (#217)
- Fixed an issue where all requests could stop responding when a session refresh never finished, such as when a session token arrived after the refresh timeout. (#217)
- Fixed concurrency issues in session refresh and connection handling. (#217)
- Reduced memory use when sending a large file, which could cause the app to be terminated for using too much memory. (#215)
- Fixed an issue where a file upload succeeded on the server but was reported as failed when the server response arrived in multiple parts. (#214)
- Fixed an issue where a request that had already failed with a timeout could still be sent, so retrying it sent the same message twice. (#214)
- Fixed a crash that could occur when sending several file messages in a row to the same channel and one of the uploads failed. (#213)
- Fixed an issue where file messages in a channel could stop being sent. (#213)

## [1.2.2](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.2.2) (Nov 13, 2026)
### Changes
- Fixed a possible crash from concurrent access to network reachability state. (#205)
- Fixed an issue where the app could freeze at startup while checking network reachability. (#205)
- Fixed an issue where the app could freeze, or be terminated by the system, when returning to the foreground or when the network came back while the connection was changing state. (#204)
- Reduced memory use when uploading large files, which could cause the app to be terminated for using too much memory. (#203)
- Fixed a crash that could occur when stat settings were updated on login while stats were being uploaded or saved. (#202)

## [1.2.1](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.2.1) (Nov 09, 2026)
### Changes
- Fixed an issue where an unrecognized WebSocket event, such as the one sent when a scheduled file message is created, closed and reconnected the connection and could drop realtime events. (#198)
- Fixed crashes when timeouts, thumbnail sizes, the stat request delay, or a BUSY `retry_after` value were out of range for integer conversion. These values are now clamped or replaced with their defaults. (#197)
- Fixed concurrency issues in connection, session, and event handling. (#195)
- Improved logging: log messages are no longer built when logging is disabled, and logs no longer include session keys, auth tokens, or full command contents. (#194)

## [1.2.0](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.2.0) (Aug 31, 2026)
### Changes
- Improved stability

## [1.1.5](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.1.5) (Jul 30, 2026)
### Changes
- Fixed a crash caused by a request completing more than once.
- Improved stability of internal statistics flushing.

## [1.1.4](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.1.4) (Jul 20, 2026)
### Changes
- Fixed an issue where changing the host could leave a duplicate connection.
- Improved stability during connection recovery.

## [1.1.3](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.1.3) (Jun 08, 2026)
Improved stability

## [1.1.2](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.1.2) (May 14, 2026)
### Added
- `SendbirdLogger` — public, central log-level controller shared across all Sendbird iOS SDKs (Chat, UIKit, AI Agent, Desk).
- `SendbirdLogger.setLevel(_:)` — sets a global default level.
- `SendbirdLogger.setLevel(_:for:)` / `SendbirdLogger.level(for:)` — per-product overrides keyed by `ProductIdentifier` (`.chat`, `.uikit`, `.aiagent`, `.desk`).
- `AuthLogLevel` and `ProductIdentifier` are now public.
- Unified log format across SDKs: `<timestamp> [<level>] [<product>/<category>] <File>.swift:<line> - <message>`.

### Changed
- Default log level is `.none`. Apps that previously relied on implicit logging must now opt in via `SendbirdLogger.setLevel(...)`.
- Once `SendbirdLogger.setLevel(...)` is called, any subsequent legacy per-SDK setter (`SendbirdChat.setLogLevel`, `SendbirdUI.setLogLevel`, `SBDSKMain.setSBDSKLogLevel`,
`AIAgentMessenger.InitializeParams.logLevel`) becomes a no-op. Mixing the two APIs is safe; the new API always wins.

## [1.1.1](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.1.1) (Apr 24, 2026)
### Changes
- Add `sort(by:)` method to `SafeOrderedDictionary` (thread-safe, `@_spi(SendbirdInternal)`) (#139)
- Add `/test check` workflow and PR template with SDK Branch Override section (#136)
- Fix `/test check` workflow to mirror all chat sub-statuses (#137)

## [1.1.0](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.1.0) (Apr 09, 2026)
### Build Environment

- Rebuilt with **Xcode 26** to comply with Apple's App Store submission requirement,
  effective late April 2026, which mandates that all apps be built using Xcode 26 or later.
- No functional changes or API modifications are included in this release.

> **Note for Xcode 16 users:** This release is compiled with Xcode 26 and may not be
> compatible with Xcode 16 build environments. If you are still on Xcode 16, please
> continue using the previous version.

## [1.0.2](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.0.2) (Apr 08, 2026)
### Improvements

- Built with Xcode 26 to comply with Apple's latest SDK requirements

## [1.0.1](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.0.1) (Mar 26, 2026)
### New Features

- Multiple instance support
- Add `loadHostFromAppGroup` method for NotificationExtension (#100)

### Improvements

- Internal improvements

## [1.0.0](https://github.com/sendbird/sendbird-auth-ios/releases/tag/1.0.0) (Mar 18, 2026)
### New Features

- Multiple instance support

### Improvements

- Internal improvements

## [0.0.12](https://github.com/sendbird/sendbird-auth-ios/releases/tag/0.0.12) (Mar 10, 2026)
### Changes
- Internal improvements only

## [0.0.11](https://github.com/sendbird/sendbird-auth-ios/releases/tag/0.0.11) (Feb 20, 2026)
### Changes
- Add bundle injection (#91)

## [0.0.10](https://github.com/sendbird/sendbird-auth-ios/releases/tag/0.0.10) (Feb 11, 2026)
### Features
- Added auth SDK info to version string

### Improvements
- Improved stability

## [0.0.10](https://github.com/sendbird/sendbird-auth-ios/releases/tag/0.0.10) (Feb 11, 2026)
### Features
- Added auth SDK info to version string

### Improvements
- Improved stability

## [0.0.9](https://github.com/sendbird/sendbird-auth-ios/releases/tag/0.0.9) (Jan 29, 2026)
### Improvements

- Support extendable URL path and code key

### Bug fixes

- Fix updating user crash
