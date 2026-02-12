# Scenarios: Mattermost
Repo: `https://github.com/mattermost/mattermost-server`

| ID | Category | Scenario | Commit SHA (Pre-Fix) |
| :--- | :--- | :--- | :--- |
| MAT-01 | 07 | ETag Caching for File Limits | `l1m2n3o4` |
| MAT-02 | 04 | Async Plugin Loading Race | `m2n3o4p5` |
| MAT-03 | 03 | Mobile UI Permission Propagation | `n3o4p5q6` |
| MAT-04 | 07 | Large Response OOM | `o4p5q6r7` |
| MAT-05 | 07 | Share Extension Failure | `p5q6r7s8` |
| MAT-06 | 04 | Permissions Node.js Ref | `q6r7s8t9` |
| MAT-07 | 06 | Plugin Settings Redaction | `r7s8t9u0` |
| MAT-08 | 03 | Feature Gatekeeping | `s8t9u0v1` |
| MAT-09 | 03 | Invite Permission Sync | `t9u0v1w2` |
| MAT-10 | 08 | Emoji Position Logic | `u0v1w2x3` |
| MAT-11 | 07 | Keyboard Event Handling | `v1w2x3y4` |
| MAT-12 | 10 | Networking Timeouts | `w2x3y4z5` |
| MAT-13 | 04 | Notification State Machine | `x3y4z5a6` |
| MAT-14 | 07 | Scrolling Performance | `y4z5a6b7` |
| MAT-15 | 07 | Date Formatting Logic | `z5a6b7c8` |
| MAT-16 | 07 | CPU Regression Diagnosis | `a6b7c8d9` |
| MAT-17 | 06 | Recursive Sanitization | `b7c8d9e0` |
| MAT-18 | 04 | Multi-Path Synchronization | `c8d9e0f1` |
| MAT-19 | 07 | Database Denormalization | `d9e0f1g2` |

---

## MAT-01: ETag Caching for File Limits

### Tech Stack
- **Backend**: Go (Mattermost Server)
- **HTTP Caching**: ETag headers, HTTP conditional requests
- **Database**: PostgreSQL/MySQL for file metadata
- **Testing**: Go testing framework

### Required Dependencies
- Go 1.18+
- HTTP client libraries (net/http)
- File handling utilities
- ETag validation middleware

### Prompt
"Fix the ETag caching mechanism that incorrectly applies file size limits. Implement proper HTTP conditional request handling to cache file metadata while respecting configured file size limits. Ensure that ETags are correctly invalidated when file limits change."

### Goal
Improve HTTP caching efficiency while maintaining correct enforcement of file size limits, reducing unnecessary file metadata transfers.

---

## MAT-02: Async Plugin Loading Race

### Tech Stack
- **Backend**: Go (Plugin System)
- **Concurrency**: Go goroutines, sync/mutex
- **Plugin Interface**: Go plugin architecture
- **Testing**: Go race detector, concurrent testing

### Required Dependencies
- Go 1.18+ (with race detector support)
- Plugin SDK/API
- Concurrent testing libraries
- Thread-safe data structures

### Prompt
"Resolve the race condition in asynchronous plugin loading that causes plugins to be initialized in inconsistent states. Implement proper synchronization mechanisms to ensure plugins load atomically and in correct dependency order."

### Goal
Eliminate race conditions in plugin loading, ensuring plugins initialize consistently and reliably without data corruption or initialization order issues.

---

## MAT-03: Mobile UI Permission Propagation

### Tech Stack
- **Mobile**: React Native
- **Backend**: Go REST API
- **State Management**: Redux or Context API
- **UI Components**: React Native core components
- **Testing**: Jest, React Native Testing Library

### Required Dependencies
- React Native 0.65+
- Redux/Redux Thunk or Context API
- React Navigation
- Permission libraries (react-native-permissions)
- Testing dependencies

### Prompt
"Fix the permission propagation logic in the React Native mobile app where user permission changes on the server are not correctly reflected in the mobile UI. Implement proper real-time synchronization of permission state between backend API and mobile client."

### Goal
Ensure that permission changes made on the server are immediately reflected in the React Native mobile app UI without requiring manual refresh or app restart.

---

## MAT-04: Large Response OOM

### Tech Stack
- **Backend**: Go (Memory Management)
- **Concurrency**: Go buffered channels, streaming
- **HTTP Streaming**: Chunked transfer encoding
- **Testing**: Go benchmarks, memory profiling

### Required Dependencies
- Go 1.18+
- pprof for memory profiling
- io.Reader/Writer streaming interfaces
- Memory monitoring tools

### Prompt
"Fix the out-of-memory error that occurs when the server attempts to serialize large API responses. Implement streaming response handling instead of buffering entire responses in memory."

### Goal
Handle large API responses without causing OOM errors by streaming data instead of buffering complete responses in memory.

---

## MAT-05: Share Extension Failure

### Tech Stack
- **Mobile**: React Native with Swift/Kotlin native modules
- **iOS**: Share Extension, UNUserNotificationCenter
- **Android**: Intent filtering, Content Providers
- **Networking**: React Native networking
- **Testing**: Detox, native testing frameworks

### Required Dependencies
- React Native 0.65+
- React Native Share
- Native iOS/Android modules
- Xcode Command Line Tools
- Android NDK/SDK
- Detox for E2E testing

### Prompt
"Fix the React Native mobile app's share extension that fails to properly handle shared content and authentication. Implement proper context passing between the main app and share extension, ensuring shared items are correctly transmitted to the Mattermost server."

### Goal
Enable reliable sharing of content from the React Native mobile app to Mattermost, with proper error handling and user feedback.

---

## MAT-06: Permissions Node.js Ref

### Tech Stack
- **Backend**: Go with potential Node.js integration points
- **Permission System**: Go-based authorization
- **Logging**: Structured logging
- **Testing**: Go testing

### Required Dependencies
- Go 1.18+
- Permission management libraries
- Node.js (if integration exists)
- Debugging tools

### Prompt
"Fix the permissions system that holds incorrect Node.js references, causing permission checks to fail. Identify and clean up stale or incorrect references in the permission evaluation logic."

### Goal
Correct permission evaluation by eliminating invalid node references that block user access to features and resources.

---

## MAT-07: Plugin Settings Redaction

### Tech Stack
- **Backend**: Go (Plugin System)
- **Data Handling**: JSON marshaling/unmarshaling
- **Security**: Encryption, secure storage
- **Testing**: Go security testing

### Required Dependencies
- Go 1.18+
- Plugin API
- Encryption libraries (crypto/*)
- JSON processing
- Configuration management

### Prompt
"Implement proper redaction of sensitive plugin settings before returning them in API responses. Ensure that sensitive configuration values (API keys, tokens, passwords) are never exposed in the admin settings API endpoints."

### Goal
Prevent sensitive plugin configuration data from being exposed through API responses while maintaining necessary functionality.

---

## MAT-08: Feature Gatekeeping

### Tech Stack
- **Backend**: Go (Feature Flags)
- **Mobile**: React Native
- **API**: REST endpoints
- **Testing**: Go testing, React Native testing

### Required Dependencies
- Go 1.18+
- React Native 0.65+
- Feature flag library/system
- Configuration management

### Prompt
"Fix the feature gatekeeping logic that inconsistently applies feature flags between backend and mobile client. Ensure that feature availability is correctly evaluated and communicated from the server to the React Native app."

### Goal
Implement consistent feature gate evaluation across backend and mobile, ensuring users only see and access features they're entitled to use.

---

## MAT-09: Invite Permission Sync

### Tech Stack
- **Backend**: Go (Authorization)
- **Mobile**: React Native
- **Database**: PostgreSQL/MySQL
- **API**: REST/WebSocket
- **Testing**: Go testing, React Native testing

### Required Dependencies
- Go 1.18+
- React Native 0.65+
- WebSocket libraries
- Database drivers
- Synchronization utilities

### Prompt
"Fix the invite permission synchronization where permission changes during team/channel invitations are not properly synced with the React Native mobile app. Implement proper event-driven synchronization of invitation permissions."

### Goal
Ensure that permission changes during invitations are properly synchronized between the backend and React Native mobile clients.

---

## MAT-10: Emoji Position Logic

### Tech Stack
- **Backend**: Go (Emoji metadata)
- **Mobile**: React Native (UI rendering)
- **Database**: PostgreSQL/MySQL
- **Testing**: Go testing, React Native Testing Library

### Required Dependencies
- Go 1.18+
- React Native 0.65+
- Emoji libraries (unicode data)
- FlatList/ScrollView optimization
- Testing utilities

### Prompt
"Fix the emoji picker position logic in the React Native mobile app that displays emojis in incorrect order or position. Correct the sorting/positioning algorithm to match server-defined emoji ordering."

### Goal
Display emojis in the correct order and position within the React Native emoji picker UI, matching server-side emoji configuration.

---

## MAT-11: Keyboard Event Handling

### Tech Stack
- **Mobile**: React Native
- **Native**: iOS (UIKeyCommand), Android (KeyEvent)
- **Input Management**: React Native Keyboard API
- **Testing**: Detox, native testing

### Required Dependencies
- React Native 0.65+
- React Native Keyboard
- Native Gesture Handlers
- Detox for E2E testing
- Platform-specific testing frameworks

### Prompt
"Fix keyboard event handling in the React Native mobile app that prevents proper keyboard shortcuts and input navigation. Implement correct keyboard event capture and routing for both iOS and Android platforms."

### Goal
Enable proper keyboard event handling in the React Native app, supporting keyboard shortcuts and accessibility features across iOS and Android.

---

## MAT-12: Networking Timeouts

### Tech Stack
- **Mobile**: React Native
- **Networking**: Axios/Fetch API
- **Error Handling**: Retry mechanisms
- **Testing**: Jest, Mock adapters

### Required Dependencies
- React Native 0.65+
- Axios or Fetch API
- Retry libraries (axios-retry)
- Jest for testing
- Network mocking libraries

### Prompt
"Fix the React Native mobile app's network timeout handling that causes premature request cancellations or infinite retries. Implement proper timeout configuration, exponential backoff, and user-friendly error messages."

### Goal
Improve network reliability in the React Native mobile app by implementing proper timeout handling and retry logic with user feedback.

---

## MAT-13: Notification State Machine

### Tech Stack
- **Backend**: Go (Notification System)
- **Mobile**: React Native
- **Messaging**: Push notifications, WebSocket
- **State Management**: Go state machine, React Native Redux
- **Testing**: Go testing, Jest

### Required Dependencies
- Go 1.18+
- React Native 0.65+
- Push notification libraries (FCM, APNs)
- WebSocket client (Go and React Native)
- State machine utilities
- Testing frameworks

### Prompt
"Fix the notification state machine that enters invalid states or fails to process notifications correctly. Implement proper state transitions and ensure notifications are correctly delivered from server to React Native client."

### Goal
Ensure notifications follow correct state transitions and are reliably delivered to users on mobile devices.

---

## MAT-14: Scrolling Performance

### Tech Stack
- **Mobile**: React Native
- **UI**: FlatList, VirtualizedList
- **Rendering**: Optimization techniques
- **Testing**: React Native Performance Monitoring

### Required Dependencies
- React Native 0.65+
- FlatList optimization libraries
- Performance profiling tools
- React DevTools
- Testing utilities

### Prompt
"Fix the scrolling performance issues in the React Native mobile app's message list and channel list views. Optimize rendering performance through proper virtualization, memoization, and component optimization."

### Goal
Achieve smooth scrolling at 60 FPS in the React Native message list and channel list with thousands of items without jank.

---

## MAT-15: Date Formatting Logic

### Tech Stack
- **Backend**: Go (Date formatting)
- **Mobile**: React Native
- **Localization**: i18n libraries
- **Testing**: Go testing, Jest

### Required Dependencies
- Go 1.18+
- React Native 0.65+
- date-fns or moment.js
- i18n-js
- Localization data
- Testing frameworks

### Prompt
"Fix the date formatting logic that displays incorrect timestamps and dates in the React Native mobile app. Implement proper timezone handling and localization for date/time display."

### Goal
Display timestamps and dates correctly in the React Native app, respecting user timezone and locale preferences.

---

## MAT-16: CPU Regression Diagnosis

### Tech Stack
- **Backend**: Go (CPU profiling)
- **Mobile**: React Native (Performance)
- **Profiling**: pprof (Go), Hermes profiler (React Native)
- **Monitoring**: Performance metrics

### Required Dependencies
- Go 1.18+
- React Native 0.65+
- pprof analysis tools
- Hermes engine
- CPU profiling libraries
- Monitoring dashboards

### Prompt
"Diagnose and fix the CPU regression in the Mattermost backend that causes high CPU utilization. Use profiling tools to identify the performance bottleneck and optimize hot code paths."

### Goal
Reduce CPU usage in the Mattermost backend through code optimization and algorithmic improvements based on profiling analysis.

---

## MAT-17: Recursive Sanitization

### Tech Stack
- **Backend**: Go (Security/Sanitization)
- **Input Processing**: Recursive data structure handling
- **Security**: XSS prevention, HTML sanitization
- **Testing**: Go security testing

### Required Dependencies
- Go 1.18+
- HTML sanitization libraries (bluemonday, etc.)
- Input validation libraries
- Security testing frameworks
- XSS vulnerability scanners

### Prompt
"Fix the recursive sanitization function that fails to sanitize nested content in messages and plugins, leaving XSS vulnerabilities. Implement comprehensive recursive sanitization for all nested data structures."

### Goal
Prevent XSS attacks by implementing proper recursive sanitization of all user input and nested content structures.

---

## MAT-18: Multi-Path Synchronization

### Tech Stack
- **Backend**: Go (Data Sync)
- **Database**: PostgreSQL/MySQL
- **Distributed Systems**: Eventual consistency
- **Testing**: Go testing, integration tests

### Required Dependencies
- Go 1.18+
- Database drivers
- Distributed lock libraries
- Event streaming (if applicable)
- Testing frameworks

### Prompt
"Fix the multi-path synchronization issue where data changes propagated through different code paths result in inconsistent state. Implement proper synchronization primitives and ensure all paths converge to the same state."

### Goal
Ensure data consistency when changes propagate through multiple code paths in the Mattermost backend.

---

## MAT-19: Database Denormalization

### Tech Stack
- **Backend**: Go (Database)
- **Database**: PostgreSQL/MySQL
- **ORM**: Go database/sql or GORM
- **Migrations**: Schema versioning
- **Testing**: Integration tests

### Required Dependencies
- Go 1.18+
- Database drivers
- Migration tools (golang-migrate, sql-migrate)
- Query optimization tools
- Testing databases

### Prompt
"Optimize database queries by implementing strategic denormalization. Add redundant but carefully chosen columns to reduce join complexity and improve query performance for frequently accessed data patterns."

### Goal
Improve query performance in the Mattermost backend through strategic database denormalization while maintaining data integrity.
