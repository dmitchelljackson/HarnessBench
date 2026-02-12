# Scenarios: DuckDuckGo
Repo: `https://github.com/duckduckgo/Android`

| ID | Category | Scenario | Commit SHA (Pre-Fix) |
| :--- | :--- | :--- | :--- |
| DDG-01 | 09 | AppTP VPN Redesign | `f28a5c1b` |
| DDG-02 | 04 | Cookie/Tracker Blocking Race | `c3d4e5f6` |
| DDG-03 | 08 | Jetpack Compose Migration | `b2c3d4e5` |
| DDG-04 | 01 | AppTP Network Mapping | `a1b2c3d4` |
| DDG-05 | 02 | Privacy Config Evolution | `d4e5f6a1` |
| DDG-06 | 03 | Full-Stack Privacy Radar | `e5f6a1b2` |
| DDG-07 | 06 | Domain Spoofing Patch | `f6a1b2c3` |
| DDG-08 | 07 | AppTP Performance Opt | `a2b3c4d5` |
| DDG-09 | 05 | Tracker Radar Kit Update | `b3c4d5e6` |
| DDG-10 | 10 | Privacy Sync E2E Tests | `c4d5e6f7` |

---

## DDG-01: AppTP VPN Redesign

**Category:** 09 | **Commit SHA:** `f28a5c1b`

### Tech Stack
- **Language:** Kotlin
- **Platform:** Android (Native)
- **Minimum API Level:** Android 21 (Android 5.0 Lollipop)
- **Target API Level:** Android 34 (Android 14)
- **UI Framework:** Jetpack Compose (for redesigned UI components)
- **Architecture:** MVVM with LiveData/StateFlow
- **VPN Framework:** Android VpnService API
- **Network:** OkHttp, Retrofit

### Required Dependencies
- `androidx.compose.ui:ui`
- `androidx.compose.material3:material3`
- `androidx.lifecycle:lifecycle-viewmodel-ktx`
- `androidx.lifecycle:lifecycle-livedata-ktx`
- `com.squareup.okhttp3:okhttp`
- `com.squareup.retrofit2:retrofit`
- `androidx.work:work-runtime-ktx` (for background VPN tasks)

### Prompt
Redesign the AppTP (App Tracking Protection) VPN service UI to improve user experience. Modernize the VPN status display, connection controls, and settings screens using Jetpack Compose. Ensure the new design maintains backward compatibility with existing VPN service implementations.

### Goal
Create a modern, user-friendly VPN interface that clearly communicates connection status, tracker blocking metrics, and gives users intuitive controls for managing their privacy protection across the Android platform.

---

## DDG-02: Cookie/Tracker Blocking Race

**Category:** 04 | **Commit SHA:** `c3d4e5f6`

### Tech Stack
- **Language:** Kotlin
- **Platform:** Android (Native)
- **Minimum API Level:** Android 21 (Android 5.0 Lollipop)
- **Target API Level:** Android 34 (Android 14)
- **UI Framework:** XML Layouts + Jetpack Compose hybrid
- **Architecture:** MVVM with Coroutines
- **WebView:** AndroidX WebKit
- **Network Interception:** Custom WebViewClient

### Required Dependencies
- `androidx.webkit:webkit`
- `org.jetbrains.kotlinx:kotlinx-coroutines-android`
- `org.jetbrains.kotlinx:kotlinx-coroutines-core`
- `androidx.lifecycle:lifecycle-runtime-ktx`
- `org.json:json`

### Prompt
Resolve a race condition in the cookie and tracker blocking logic where requests might be processed before blocking rules are fully loaded. Implement proper synchronization mechanisms to ensure blocking rules are applied atomically across all requests.

### Goal
Eliminate race conditions that allow trackers or cookies to bypass blocking rules by ensuring sequential, atomic application of privacy protection mechanisms across concurrent network requests.

---

## DDG-03: Jetpack Compose Migration

**Category:** 08 | **Commit SHA:** `b2c3d4e5`

### Tech Stack
- **Language:** Kotlin
- **Platform:** Android (Native)
- **Minimum API Level:** Android 21 (Android 5.0 Lollipop)
- **Target API Level:** Android 34 (Android 14)
- **UI Framework:** Jetpack Compose (full migration from XML)
- **Architecture:** MVVM with StateFlow
- **Compose Version:** Material 3 Design System

### Required Dependencies
- `androidx.compose.ui:ui`
- `androidx.compose.foundation:foundation`
- `androidx.compose.material3:material3`
- `androidx.compose.runtime:runtime`
- `androidx.lifecycle:lifecycle-runtime-compose`
- `androidx.navigation:navigation-compose`
- `androidx.compose.compiler:compiler`

### Prompt
Migrate legacy XML-based UI layouts to modern Jetpack Compose throughout the DuckDuckGo Android application. Maintain feature parity with the original implementation while improving code maintainability and reducing boilerplate. Update state management to use Compose-native patterns.

### Goal
Achieve a complete migration from XML layouts to Jetpack Compose, resulting in improved code readability, reduced complexity, and easier maintenance of the Android UI codebase using Material Design 3.

---

## DDG-04: AppTP Network Mapping

**Category:** 01 | **Commit SHA:** `a1b2c3d4`

### Tech Stack
- **Language:** Kotlin
- **Platform:** Android (Native)
- **Minimum API Level:** Android 21 (Android 5.0 Lollipop)
- **Target API Level:** Android 34 (Android 14)
- **Architecture:** MVVM with LiveData
- **Network Analysis:** Custom packet analysis, VpnService API
- **Data Storage:** Room Database

### Required Dependencies
- `androidx.room:room-runtime`
- `androidx.room:room-ktx`
- `androidx.lifecycle:lifecycle-viewmodel-ktx`
- `androidx.lifecycle:lifecycle-livedata-ktx`
- `com.google.code.gson:gson`
- `org.jetbrains.kotlinx:kotlinx-coroutines-android`

### Prompt
Implement network traffic mapping for AppTP to track and categorize all network requests made by the device. Create a system that identifies which apps make which requests, allowing users to see detailed network activity. Include mechanisms to categorize traffic (trackers, analytics, social, etc.).

### Goal
Build a comprehensive network mapping system that provides users with transparent visibility into their device's network activity, showing which apps communicate with which domains and identifying tracking attempts in real-time.

---

## DDG-05: Privacy Config Evolution

**Category:** 02 | **Commit SHA:** `d4e5f6a1`

### Tech Stack
- **Language:** Kotlin
- **Platform:** Android (Native)
- **Minimum API Level:** Android 21 (Android 5.0 Lollipop)
- **Target API Level:** Android 34 (Android 14)
- **Architecture:** MVVM with StateFlow
- **Data Format:** JSON-based configuration
- **Networking:** OkHttp, Retrofit

### Required Dependencies
- `com.squareup.retrofit2:retrofit`
- `com.squareup.okhttp3:okhttp`
- `com.google.code.gson:gson`
- `org.jetbrains.kotlinx:kotlinx-coroutines-core`
- `androidx.lifecycle:lifecycle-runtime-ktx`

### Prompt
Evolve the privacy configuration system to support dynamic updates and versioning of privacy protection rules. Implement a mechanism for fetching updated privacy policies and rules from remote sources while maintaining backward compatibility. Add rollback capabilities for configuration updates.

### Goal
Create an extensible privacy configuration framework that allows dynamic updates to privacy rules without requiring app updates, while ensuring version compatibility and providing rollback capabilities for failed configurations.

---

## DDG-06: Full-Stack Privacy Radar

**Category:** 03 | **Commit SHA:** `e5f6a1b2`

### Tech Stack
- **Language:** Kotlin (Android) + Swift (iOS components for reference)
- **Platforms:** Android (Native)
- **Minimum API Level:** Android 21 (Android 5.0 Lollipop)
- **Target API Level:** Android 34 (Android 14)
- **Architecture:** MVVM with LiveData/StateFlow
- **UI Framework:** Jetpack Compose
- **Real-time Visualization:** Custom Canvas rendering
- **Network Analysis:** VpnService API

### Required Dependencies
- `androidx.compose.ui:ui`
- `androidx.compose.material3:material3`
- `androidx.lifecycle:lifecycle-viewmodel-ktx`
- `com.google.code.gson:gson`
- `androidx.work:work-runtime-ktx`
- `org.jetbrains.kotlinx:kotlinx-coroutines-android`

### Prompt
Develop a comprehensive "Privacy Radar" feature that provides real-time visualization of tracking attempts on the device. Display network activity, blocked trackers, and privacy threats in an intuitive dashboard. Include historical data tracking and analytics to show privacy protection trends over time.

### Goal
Create a unified privacy dashboard that visualizes real-time and historical tracking prevention across the entire device, enabling users to understand their privacy protection status at a glance with actionable insights.

---

## DDG-07: Domain Spoofing Patch

**Category:** 06 | **Commit SHA:** `f6a1b2c3`

### Tech Stack
- **Language:** Kotlin
- **Platform:** Android (Native)
- **Minimum API Level:** Android 21 (Android 5.0 Lollipop)
- **Target API Level:** Android 34 (Android 14)
- **Architecture:** Service-based with background processing
- **DNS Resolution:** Custom DNS client implementation

### Required Dependencies
- `org.jetbrains.kotlinx:kotlinx-coroutines-core`
- `com.google.code.gson:gson`
- `androidx.work:work-runtime-ktx`
- `androidx.lifecycle:lifecycle-runtime-ktx`

### Prompt
Implement protection against domain spoofing attacks where malicious actors register domains with characters that look visually similar to legitimate domains (homograph attacks). Create a system to detect and warn users about suspicious domain variations, comparing against known legitimate domains in a database.

### Goal
Protect users from domain spoofing and homograph attacks by implementing character-level domain analysis that alerts users to suspicious domain similarity before connecting to potentially malicious websites.

---

## DDG-08: AppTP Performance Optimization

**Category:** 07 | **Commit SHA:** `a2b3c4d5`

### Tech Stack
- **Language:** Kotlin
- **Platform:** Android (Native)
- **Minimum API Level:** Android 21 (Android 5.0 Lollipop)
- **Target API Level:** Android 34 (Android 14)
- **Architecture:** MVVM with Coroutines
- **Profiling:** Android Profiler compatible
- **Memory Management:** Custom object pooling

### Required Dependencies
- `org.jetbrains.kotlinx:kotlinx-coroutines-core`
- `org.jetbrains.kotlinx:kotlinx-coroutines-android`
- `androidx.lifecycle:lifecycle-runtime-ktx`
- `androidx.work:work-runtime-ktx`

### Prompt
Optimize AppTP performance to reduce CPU usage, memory footprint, and battery drain. Profile the VPN service and blocking mechanisms to identify bottlenecks. Implement efficient data structures and algorithms for traffic analysis, and optimize coroutine management to prevent unnecessary thread spawning.

### Goal
Achieve measurable performance improvements in AppTP's CPU usage, memory consumption, and battery impact while maintaining or enhancing the effectiveness of tracker blocking.

---

## DDG-09: Tracker Radar Kit Update

**Category:** 05 | **Commit SHA:** `b3c4d5e6`

### Tech Stack
- **Language:** Kotlin
- **Platform:** Android (Native)
- **Minimum API Level:** Android 21 (Android 5.0 Lollipop)
- **Target API Level:** Android 34 (Android 14)
- **Data Format:** JSON-based tracker databases
- **Architecture:** Data-driven with Room Database
- **Networking:** Retrofit + OkHttp

### Required Dependencies
- `androidx.room:room-runtime`
- `androidx.room:room-ktx`
- `com.squareup.retrofit2:retrofit`
- `com.squareup.okhttp3:okhttp`
- `com.google.code.gson:gson`
- `org.jetbrains.kotlinx:kotlinx-coroutines-core`

### Prompt
Update the Tracker Radar Kit database to include the latest tracker intelligence, domains, and categorizations. Implement mechanisms to check for and download updated tracker databases without requiring app updates. Ensure backward compatibility with older tracker database versions during the transition period.

### Goal
Maintain an up-to-date tracker intelligence database that protects users against the latest tracking technologies and domains, with automated update mechanisms that keep protection current without manual app updates.

---

## DDG-10: Privacy Sync E2E Tests

**Category:** 10 | **Commit SHA:** `c4d5e6f7`

### Tech Stack
- **Language:** Kotlin (test code)
- **Platform:** Android (Native)
- **Minimum API Level:** Android 21 (Android 5.0 Lollipop)
- **Target API Level:** Android 34 (Android 14)
- **Testing Framework:** Espresso + JUnit 4
- **Mocking:** Mockito-Kotlin
- **Cloud Sync:** Firebase Firestore (or custom backend)

### Required Dependencies
- `androidx.test.espresso:espresso-core`
- `androidx.test:runner`
- `androidx.test:rules`
- `junit:junit`
- `org.mockito.kotlin:mockito-kotlin`
- `com.google.firebase:firebase-firestore`
- `androidx.lifecycle:lifecycle-runtime-testing`

### Prompt
Develop comprehensive end-to-end tests for the privacy synchronization feature across devices. Test scenarios include syncing privacy settings between devices, verifying tracker blocking configurations are consistent, and ensuring encrypted sync data integrity. Test network failures and recovery scenarios.

### Goal
Establish robust end-to-end test coverage for privacy sync functionality, ensuring data consistency, security, and reliability across multiple devices with comprehensive failure scenario handling.
