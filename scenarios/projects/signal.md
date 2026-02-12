# Scenarios: Signal
Repo: `https://github.com/signalapp/Signal-Android`
LibSignal: `https://github.com/signalapp/libsignal`

| ID | Category | Scenario | Commit SHA (Pre-Fix) |
| :--- | :--- | :--- | :--- |
| SIG-01 | 06 | Delivery Receipt Timing Attack | `8c3b4a2d` |
| SIG-02 | 04 | Password Unlock DB Crash | `9d0e1f2g` |
| SIG-03 | 05 | Android 16 API Migration | `a1b2c3d4` |
| SIG-04 | 06 | View-Once Screenshot Bypass | `b2c3d4e5` |
| SIG-05 | 06 | Message Editor Auth Bypass | `c3d4e5f6` |
| SIG-06 | 02 | Timestamp Integer Overflow | `d4e5f6a7` |
| SIG-07 | 04 | Switch Fall-Through Bug | `e5f6a7b8` |
| SIG-08 | 06 | Reactions Metadata Leak | `f6a7b8c9` |
| SIG-09 | 02 | Payment Serialization | `g7b8c9d0` |
| SIG-10 | 10 | APK Update Digest Mismatch | `h8c9d0e1` |

---

## SIG-01: Delivery Receipt Timing Attack

**Category:** 06 - Security & Authentication

**Tech Stack:**
- Signal-Android (Kotlin)
- LibSignal (Rust) - Protocol Engine
- SQLite (Local Message Storage)
- TLS 1.3 (Server Communication)
- Android FrameworkCompat

**Required Dependencies:**
- `libsignal-android` (JNI bindings to Rust cryptography)
- `androidx.security:security-crypto` (EncryptedSharedPreferences)
- `androidx.room:room-runtime` (Database persistence)
- `okhttp3:okhttp` (HTTP client with timing attack resistance)
- `org.signal.libsignal:android` (Latest stable)

**Prompt:**
"Signal's delivery receipts contain metadata that leaks message timing information. An attacker can monitor network traffic and infer read status from the timing of delivery receipts, potentially revealing user behavior patterns even when receipts are disabled. Design a timing-resistant delivery receipt system in LibSignal that: (1) batches receipt messages with random delays (2) implements constant-time comparison for receipt verification (3) validates receipt signatures via LibSignal's crypto primitives (4) persists unacknowledged receipts securely using EncryptedSharedPreferences. Implement test cases that verify timing attacks fail against your implementation."

**Goal:**
Eliminate timing side-channels in delivery receipt handling that could leak user presence information. Ensure cross-platform compatibility between Signal-Android and Signal-iOS through LibSignal's unified protocol layer.

---

## SIG-02: Password Unlock DB Crash

**Category:** 04 - Concurrency & Race Conditions

**Tech Stack:**
- Signal-Android (Kotlin Coroutines)
- Room Database (SQLite abstraction)
- LibSignal (Rust key derivation)
- Android KeyStore (Hardware-backed keys)
- Kotlin Flow (Reactive streams)

**Required Dependencies:**
- `androidx.room:room-ktx` (Coroutines integration)
- `org.jetbrains.kotlinx:kotlinx-coroutines-android`
- `androidx.security:security-crypto-ktx`
- `libsignal-android` (KDF & password verification)
- `androidx.lifecycle:lifecycle-runtime-ktx`

**Prompt:**
"When users unlock Signal with their password, concurrent database operations occasionally crash: 'SQLiteDatabaseLockedException' in Room when accessing KeyStore-encrypted data. The race occurs because password verification (via LibSignal's PBKDF2) happens on the main thread while Room opens the encrypted database on a background thread, and KeyStore.getKey() is not thread-safe. Redesign the unlock sequence to: (1) perform password verification and key derivation atomically (2) use Kotlin Coroutines to serialize KeyStore operations (3) add database initialization synchronization (4) implement timeout handling for KeyStore calls. Add integration tests with simulated concurrent unlock attempts."

**Goal:**
Ensure password unlock completes reliably under concurrent access patterns without database corruption, while maintaining thread-safety of hardware-backed key operations.

---

## SIG-03: Android 16 API Migration

**Category:** 05 - Dependency & Platform Evolution

**Tech Stack:**
- Signal-Android (Kotlin, API 34+ target)
- Android 16 SDK (Tiramisu & U features)
- LibSignal (Rust FFI)
- ConstraintLayout (UI measurement)
- Android Jetpack (Compose, Datastore)

**Required Dependencies:**
- `androidx.datastore:datastore-preferences` (replaces SharedPreferences)
- `androidx.compose.material3:material3` (Material You)
- `com.google.android.material:material` (updated components)
- `androidx.work:work-runtime-ktx` (background task scheduling)
- `libsignal-android` (API 34+ ABI compatibility)

**Prompt:**
"Signal needs to support Android 16's stricter privacy model: (1) SharedPreferences are deprecated; migrate sensitive values to DataStore with Encryption (2) implicit intents are forbidden; update all Intent calls to be explicit (3) background execution limits require WorkManager instead of Services (4) SELinux policy changes affect file permissions (5) LibSignal JNI bindings must be validated against new native library loading constraints. Create a migration guide and implement changes that: (1) batch SharedPreferences→DataStore migration with zero downtime (2) add compatibility shims for older Android versions (3) update LibSignal initialization to handle SELinux restrictions (4) verify all background tasks use WorkManager. Test on both Android 14 and Android 16 emulators."

**Goal:**
Achieve full Android 16 API compliance while maintaining backward compatibility with API 24. Ensure LibSignal's native bindings work across all API levels through proper ABI and permission handling.

---

## SIG-04: View-Once Screenshot Bypass

**Category:** 06 - Security & Authentication

**Tech Stack:**
- Signal-Android (Kotlin)
- Android MediaStore & Screenshot APIs
- LibSignal (Rust - message encryption context)
- AccessibilityService (for screenshot detection)
- SurfaceFlinger (Android graphics pipeline)

**Required Dependencies:**
- `androidx.security:security-crypto` (message content encryption)
- `libsignal-android` (Protocol state management)
- Android Framework APIs (ScreenCaptureCallback, DisplayManager)
- `androidx.lifecycle:lifecycle-runtime`
- Native C++ (for SurfaceFlinger hook)

**Prompt:**
"View-Once messages in Signal can be bypassed by: (1) taking screenshots with USB debugging enabled (2) using accessibility services that hook MediaStore.Images.Media.INTERNAL_CONTENT_URI (3) capturing the screen buffer before the 'view-once' burn happens. Design a multi-layered defense: (1) detect screenshot intents via ActivityMonitor and block VIEW_ONCE message rendering when detected (2) implement SurfaceFlinger-level content redaction using native JNI to blur content outside the secure bounds (3) encrypt message content in-memory and only decrypt into secure frame buffers (4) validate accessibility service permissions and warn users about risky configurations (5) implement server-side tracking of message renders to detect anomalies. Add unit tests for screenshot detection and integration tests on real devices with USB debugging."

**Goal:**
Make View-Once message bypass significantly more difficult through layered technical defenses while maintaining user experience. Leverage LibSignal's protocol layer to track message state across platforms.

---

## SIG-05: Message Editor Auth Bypass

**Category:** 06 - Security & Authentication

**Tech Stack:**
- Signal-Android (Kotlin, Fragment-based UI)
- LibSignal (Rust - message signature verification)
- Room Database (Message metadata)
- Biometric API (Fingerprint/Face unlock)
- Android Keystore (Signing keys)

**Required Dependencies:**
- `androidx.biometric:biometric` (BiometricPrompt)
- `androidx.security:security-crypto-ktx` (SecureKey storage)
- `libsignal-android` (message signing & verification)
- `androidx.room:room-ktx`
- `androidx.fragment:fragment-ktx`

**Prompt:**
"The message editor permits editing previously-sent messages without re-authentication on Android, allowing an attacker with physical access to: (1) unlock the device with biometrics once (2) modify message content before the edit timestamp (3) send edits without additional verification. This violates Signal's security model where sent messages should be immutable except for deletion. Implement: (1) biometric re-authentication via BiometricPrompt for each edit attempt (2) use LibSignal's signing infrastructure to sign edited messages with timestamped proof (3) store original and edited message hashes in Room with tamper-proof metadata (4) validate server-side that edits have valid signatures and timestamps (5) implement audit logs of all edits. Add tests that verify signature validation fails when content is modified without proper authorization."

**Goal:**
Restore the security guarantee that sent messages can only be edited with user re-authentication, preventing unauthorized message tampering even with unlocked device access.

---

## SIG-06: Timestamp Integer Overflow

**Category:** 02 - Data Migration & Correctness

**Tech Stack:**
- Signal-Android (Kotlin)
- LibSignal (Rust - timestamp handling)
- Room Database (Message persistence)
- Java/Kotlin long type (64-bit signed)
- Time API (java.time.Instant)

**Required Dependencies:**
- `libsignal-android` (protocol timestamp validation)
- `androidx.room:room-ktx`
- Java 8+ Time API
- `org.jetbrains.kotlin:kotlin-stdlib`
- `junit:junit` (time-based tests)

**Prompt:**
"LibSignal's timestamp field uses milliseconds since epoch as a 64-bit signed integer. On January 19, 2262, this will overflow, but more critically: (1) old code elsewhere in Signal-Android stores timestamps in seconds (32-bit epoch time) that overflow in 2038 (2) the Message table has mixed timestamp representations causing comparison errors (3) no validation ensures timestamps are within acceptable ranges during protocol parsing. Design a comprehensive timestamp overhaul: (1) audit all timestamp usages across Signal-Android and LibSignal (2) migrate the Message table to use java.time.Instant exclusively (3) add timestamp validation in LibSignal's protocol parsing to reject future timestamps (4) implement database migrations with zero downtime (5) add exhaustive tests with epoch boundary values (year 2038, 2262). Create a timestamp compatibility layer that detects and converts old 32-bit epochs."

**Goal:**
Eliminate timestamp-based data corruption and ensure correct temporal ordering of messages across the entire Signal stack through unified timestamp handling.

---

## SIG-07: Switch Fall-Through Bug

**Category:** 04 - Concurrency & Race Conditions

**Tech Stack:**
- Signal-Android (Kotlin)
- LibSignal (Rust - message state machine)
- Room Database (State persistence)
- Kotlin Coroutines (Flow-based state updates)
- Protocol Buffers (Message serialization)

**Required Dependencies:**
- `androidx.room:room-ktx` (coroutine dao queries)
- `org.jetbrains.kotlinx:kotlinx-coroutines-android`
- `libsignal-android` (protocol state handling)
- `com.google.protobuf:protobuf-javalite`
- `androidx.lifecycle:lifecycle-runtime-ktx`

**Prompt:**
"Signal's message state machine in the MessageState enum handles delivery status transitions (SENDING → SENT → DELIVERED → READ). A Kotlin when{} expression for state transitions is missing a break in one case, causing DELIVERED messages to fall through and incorrectly transition to READ state. This causes: (1) 'already read' receipts sent for merely delivered messages (2) incorrect read status displayed in UI (3) server-side read counter mismatches. Additionally, the race occurs because Room updates happen asynchronously while the UI immediately reflects the buggy state. Fix this by: (1) adding explicit else conditions in the when{} expression (2) using LibSignal's protocol state machine as the source of truth (3) implementing atomic Room updates via transactions (4) adding Flow-based UI updates to prevent stale state. Write tests that verify state transitions are atomic and never fall through unexpectedly."

**Goal:**
Ensure message state transitions are atomic and correct across the entire protocol stack, with proper synchronization between database state and UI representation.

---

## SIG-08: Reactions Metadata Leak

**Category:** 06 - Security & Authentication

**Tech Stack:**
- Signal-Android (Kotlin, RecyclerView)
- LibSignal (Rust - metadata encryption)
- Room Database (Reaction persistence)
- Android Networking (OkHttp with interceptors)
- Protocol Buffers (Reaction serialization)

**Required Dependencies:**
- `libsignal-android` (sealed sender, metadata stripping)
- `androidx.room:room-ktx`
- `okhttp3:okhttp` (request logging)
- `com.google.protobuf:protobuf-javalite`
- `androidx.security:security-crypto`

**Prompt:**
"Signal's reaction feature sends metadata about who reacted (emoji + user identity) in a message that's not properly encrypted via LibSignal's sealed sender. Network analysis reveals: (1) reaction message sizes vary by emoji length, leaking which emojis are used (2) recipient identity is sent in cleartext in the metadata frame (3) room/group context is inferred from message IDs in network logs. Even with encryption, metadata like timestamps and message IDs leak which messages are being reacted to. Implement: (1) use LibSignal's sealed sender with padding to obscure metadata (2) add constant-size padding to reaction messages (3) implement metadata stripping in the protocol layer (4) encrypt reaction payloads with per-group keys derived via LibSignal (5) add network-level obfuscation by batching reactions with random delays. Implement tests that verify metadata is stripped and reactions can't be differentiated from dummy traffic."

**Goal:**
Ensure reaction metadata doesn't leak user behavior or message relationships through encryption, padding, and protocol-level privacy improvements.

---

## SIG-09: Payment Serialization

**Category:** 02 - Data Migration & Correctness

**Tech Stack:**
- Signal-Android (Kotlin)
- Room Database (Payment metadata)
- Protocol Buffers (Serialization)
- LibSignal (Rust - payment signature verification)
- JSON/Protobuf serialization

**Required Dependencies:**
- `androidx.room:room-ktx`
- `com.google.protobuf:protobuf-javalite`
- `com.squareup.moshi:moshi-kotlin` (JSON fallback)
- `libsignal-android` (payment validation)
- Kotlinx serialization

**Prompt:**
"Signal's payment feature (via Signal Payments with Mobilecoin/MobileCoin integration) has a serialization bug: (1) the Payment protobuf message uses optional fields that aren't properly initialized when parsing untrusted input (2) message amounts can be parsed as negative or zero, bypassing validation (3) receipt metadata (timestamp, recipient identifiers) isn't signed via LibSignal, allowing substitution attacks (4) database stores payments as JSON strings instead of structured data, making schema evolution painful. Design a robust payment serialization system: (1) add protobuf validation rules for amount ranges and required fields (2) implement LibSignal-based HMAC signatures for payment receipts (3) migrate Room payment storage to proper proto message types (4) add exhaustive deserialization tests with malformed input (5) implement cryptographic validation via LibSignal before accepting payment data. Create database migrations that convert old JSON to validated proto format."

**Goal:**
Ensure payment data is correctly deserialized, validated, and signed through the entire stack, preventing financial data corruption and spoofing attacks.

---

## SIG-10: APK Update Digest Mismatch

**Category:** 10 - E2E Verification & Testing

**Tech Stack:**
- Signal-Android (Build system, Gradle)
- Android App Bundle (Signature & attestation)
- LibSignal (Rust - cryptographic validation)
- SHA-256 (APK verification)
- Certificate pinning (TLS)

**Required Dependencies:**
- Gradle (Build plugin: com.android.application)
- Android SDK Build Tools
- libsignal-android (signature verification APIs)
- `okhttp3:okhttp-tls` (certificate pinning)
- `androidx.work:work-runtime-ktx` (update scheduling)

**Prompt:**
"Signal's APK update mechanism signs releases with a signing key, but during distribution there are multiple digest verification points that can diverge: (1) the uploaded APK has digest D1 (2) the server stores digest D2 (calculated differently) (3) clients receive digest D3 from push notification metadata (4) the actual download has digest D4 (post-compression difference) (5) no LibSignal-based verification of signatures at client-side. When digests mismatch, the update silently fails without user notification. Design an end-to-end update verification system: (1) use LibSignal's cryptographic APIs to verify APK signatures at every step (2) implement SHA-256 validation before and after download (3) add certificate pinning via OkHttp to prevent MITM (4) create a digest registry that documents expected digests across all formats (5) implement rollback detection to prevent downgrade attacks (6) add exhaustive test suite verifying digests match across build variants (emulator, physical device, production). Test on real devices and CI/CD pipeline."

**Goal:**
Ensure APK updates are cryptographically verified end-to-end with LibSignal, preventing tampered or incomplete updates from being installed, and providing clear user feedback on verification failures.
