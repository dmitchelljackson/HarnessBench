# HarnessBench: Scenario Proposals

This document lists 30 high-impact engineering scenarios selected across our 10 environments. These are designed to stress-test the AI harness's ability to navigate, reason, and execute in complex, real-world codebases.

## Scenario Matrix

| Project | Category | Scenario Idea | Target Branch / Commit |
| :--- | :--- | :--- | :--- |
| **DuckDuckGo** | 09_massive_refactor | App Tracking Protection VPN Redesign | `Android/#6433` |
| **DuckDuckGo** | 04_concurrency_race | Cookie/Tracker Blocking Race resolution | `Android/#2531` |
| **DuckDuckGo** | 08_ui_migration | Jetpack Compose Migration for core settings | `Android/#3023` |
| **Signal** | 06_security_patch | Delivery receipt timing attack fix (Verify via `libsignal` Rust tests) | `android/#14463` |
| **Signal** | 04_concurrency_race | Password unlock DB crash (Verify via `Signal-Android` unit tests) | `android/#14484` |
| **Signal** | 05_dependency_evolution | Android 16 Notification API migration (Verify via build target) | `android/#14480` |
| **Telegram** | 01_arch_mapping | MTProto TLS SNI implementation (Verify via `TelegramCoreTests` Bazel target) | `ios/#1912` |
| **Telegram** | 04_concurrency_race | AsyncDisplayKit/CALayer lifecycle fix (Verify via `Texture` unit tests) | `ios/#1934` |
| **Telegram** | 05_dependency_evolution | Xcode 16 & Bazel build migration (Verify via `TelegramCoreTests`) | `ios/#1568` |
| **Nextcloud** | 04_concurrency_race | Server-side Etag DB deadlock resolution (Verify via PHPUnit) | `server/#51483` |
| **Nextcloud** | 02_data_migration | Large file chunk-skipping sync bug (Verify via desktop client tests) | `desktop/#8059` |
| **Nextcloud** | 07_perf_opt | Trashbin restoration optimization (Verify via load test script) | `server/#52268` |
| **MetaMask** | 04_concurrency_race | Android Cold Start ANR (Verify via lifecycle logs) | `mobile/#25551` |
| **MetaMask** | 03_fullstack_prop | WalletConnect transaction bridge reliability (Verify via bridge tests) | `mobile/#2045` |
| **MetaMask** | 06_security_patch | Iframe Web3 provider injection security (Verify via E2E test) | `mobile/#3417` |
| **Bitwarden** | 02_data_migration | SQLite/EF Core schema consistency (Verify via migration test) | `server/#6928` |
| **Bitwarden** | 03_fullstack_prop | Mobile/Server collection permission sync (Verify via sync test) | `mobile/#457` |
| **Bitwarden** | 06_security_patch | OIDC standards validation hardening (Verify via OIDC test suite) | `server/#5461` |
| **Mattermost** | 07_perf_opt | ETag-based caching for file limits (Verify via server benchmark) | `server/master` |
| **Mattermost** | 04_concurrency_race | Async plugin loading race condition (Verify via init logs) | `server/release-11` |
| **Mattermost** | 03_fullstack_prop | Mobile UI permission gate propagation (Verify via UI test) | `mobile/v2.x` |
| **Mastodon** | 03_fullstack_prop | 'Quote Posts' implementation (Verify via RSpec & UI tests) | `mastodon/#35355` |
| **Mastodon** | 04_concurrency_race | ActivityPub delivery worker thread safety (Verify via RSpec) | `mastodon/#37423` |
| **Mastodon** | 07_perf_opt | Massive instance mention delivery (Verify via Sidekiq metrics) | `mastodon/#37235` |
| **Chatbox** | 04_concurrency_race | Async update queue race condition resolution | `c87fd080` |
| **Chatbox** | 02_data_migration | IndexedDB-to-App-Storage migration for Android | `07e7af8f` |
| **Chatbox** | 07_perf_opt | Mermaid diagram rendering optimization (Mobile) | `e1b5d8d6` |
| **VLC** | 02_data_migration | Media library settings migration (v16->v17) | `vlc-android/8d926b0` |
| **VLC** | 04_concurrency_race | Native observer cleanup (Verify via `libvlc` unit tests) | `vlc-ios/2e512d2` |
| **VLC** | 05_dependency_evolution | Dual-path native libvlc build sync (Verify via module compilation) | `vlc-android/c85e5c1` |
