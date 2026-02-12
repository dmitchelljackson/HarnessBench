# Scenarios: Chatbox
Repo: `https://github.com/Bin-Huang/chatbox`

| ID | Category | Scenario | Commit SHA (Pre-Fix) |
| :--- | :--- | :--- | :--- |
| CBX-01 | 04 | Update Queue Sync | `c87fd080` |
| CBX-02 | 02 | IndexedDB-to-Storage Migration | `07e7af8f` |
| CBX-03 | 07 | Mermaid Rendering Perf | `e1b5d8d6` |
| CBX-04 | 01 | Mobile Platform Abstraction | `2168dd3d` |
| CBX-05 | 03 | Session Settings Threading | `846df96f` |
| CBX-06 | 06 | Mobile Proxy Validation | `1582` |
| CBX-07 | 08 | iOS Native Swipe Gestures | `532d2c7d` |
| CBX-08 | 09 | File Toolsets Unification | `de1fb2a6` |
| CBX-09 | 10 | Storage Migration E2E Tests | `migration.test` |
| CBX-10 | 05 | Vitest Migration | `c5445036` |

---

## CBX-01: Update Queue Sync

**Tech Stack:** React, TypeScript, Capacitor, Redux, Node.js

**Required Dependencies:**
- `@capacitor/core`: ^5.0.0+
- `@capacitor/preferences`: For secure storage sync
- `@capacitor/app`: For app state monitoring
- `redux`: State management
- `typescript`: Type safety

**Prompt:** 
Implement a robust queue synchronization system for updates that works seamlessly across web and native platforms using Capacitor. The queue should persist updates when offline, sync them when the connection is restored, and maintain consistency across multiple app instances.

**Goal:**
Create a cross-platform update queue mechanism that leverages Capacitor's native storage and networking capabilities to ensure reliable update synchronization, preventing data loss and maintaining app state consistency across platform boundaries.

---

## CBX-02: IndexedDB-to-Storage Migration

**Tech Stack:** React, TypeScript, Capacitor, IndexedDB API, Preferences Plugin

**Required Dependencies:**
- `@capacitor/core`: ^5.0.0+
- `@capacitor/preferences`: For native key-value storage
- `idb`: IndexedDB wrapper library (optional)
- `typescript`: Type safety

**Prompt:**
Migrate the application's data storage layer from IndexedDB to Capacitor's native storage solutions. Ensure backward compatibility, seamless data transfer, and maintain performance across iOS, Android, and web platforms.

**Goal:**
Establish a unified storage abstraction that replaces browser-specific IndexedDB with Capacitor's cross-platform storage APIs, ensuring native platform benefits (better performance, security) while maintaining data integrity during migration.

---

## CBX-03: Mermaid Rendering Perf

**Tech Stack:** React, TypeScript, Mermaid.js, Web Workers, Capacitor

**Required Dependencies:**
- `mermaid`: ^10.0.0+
- `@capacitor/core`: ^5.0.0+
- `web-worker`: For offloading rendering
- `typescript`: Type safety

**Prompt:**
Optimize Mermaid diagram rendering performance, particularly on mobile platforms. Implement Web Workers for async rendering, lazy loading for diagrams, and native rendering bridging through Capacitor to delegate complex diagrams to native components where beneficial.

**Goal:**
Improve diagram rendering performance on low-end mobile devices by offloading computation to Web Workers and leveraging Capacitor native bridges to optimize memory usage and frame rates on iOS/Android.

---

## CBX-04: Mobile Platform Abstraction

**Tech Stack:** React, TypeScript, Capacitor, Native Plugins, Platform-specific APIs

**Required Dependencies:**
- `@capacitor/core`: ^5.0.0+
- `@capacitor/filesystem`: File operations
- `@capacitor/device`: Device information
- `@capacitor/keyboard`: Keyboard management
- `@capacitor/screen-brightness`: Screen controls
- `typescript`: Type safety

**Prompt:**
Create a comprehensive platform abstraction layer that encapsulates iOS and Android differences, allowing the React codebase to write once and run on all platforms. Use Capacitor plugins for native functionality access while maintaining clean TypeScript interfaces.

**Goal:**
Develop a robust platform abstraction that hides Capacitor implementation details behind a clean API, enabling native feature access (file system, device info, keyboard, screen controls) without platform-specific code in components.

---

## CBX-05: Session Settings Threading

**Tech Stack:** React, TypeScript, Capacitor, Web Workers, Native Threading

**Required Dependencies:**
- `@capacitor/core`: ^5.0.0+
- `@capacitor/preferences`: Settings persistence
- `web-worker`: For background threads
- `typescript`: Type safety

**Prompt:**
Implement thread-safe session settings management that handles concurrent access from the UI thread, background workers, and native code via Capacitor bridges. Ensure settings changes are atomic and don't cause race conditions or data corruption.

**Goal:**
Create a thread-safe settings system leveraging Capacitor's native threading capabilities and Web Workers to prevent race conditions, ensuring reliable session configuration management across concurrent access points.

---

## CBX-06: Mobile Proxy Validation

**Tech Stack:** React, TypeScript, Capacitor, HTTP Client, Native Networking

**Required Dependencies:**
- `@capacitor/core`: ^5.0.0+
- `@capacitor/http`: Native HTTP client for proxy support
- `typescript`: Type safety

**Prompt:**
Implement proxy configuration validation for mobile platforms using Capacitor's native HTTP client. Validate proxy settings on iOS and Android before allowing network requests, handle certificate pinning, and fallback gracefully when proxy validation fails.

**Goal:**
Establish secure proxy validation using Capacitor's native HTTP bridges to validate proxy configurations on mobile, ensuring network security policies are enforced at the native level before web requests are made.

---

## CBX-07: iOS Native Swipe Gestures

**Tech Stack:** React, TypeScript, Capacitor, iOS Plugins, Native Gestures

**Required Dependencies:**
- `@capacitor/core`: ^5.0.0+
- `@capacitor/gesture`: For custom gesture handling
- `typescript`: Type safety

**Prompt:**
Implement native iOS swipe gesture recognition that bridges to web UI components. Handle swipe gestures at the native level through Capacitor, translate them to web events, and ensure smooth integration with React's event system for navigation and interaction patterns.

**Goal:**
Create a native iOS gesture bridge using Capacitor to handle platform-specific swipe gestures, enabling natural iOS interactions while maintaining React component reactivity and smooth animation performance.

---

## CBX-08: File Toolsets Unification

**Tech Stack:** React, TypeScript, Capacitor, File System APIs, Native File Handling

**Required Dependencies:**
- `@capacitor/core`: ^5.0.0+
- `@capacitor/filesystem`: File system access
- `@capacitor/share`: File sharing
- `typescript`: Type safety

**Prompt:**
Unify file operations across web, iOS, and Android by creating a consistent API that abstracts platform differences. Implement file reading, writing, sharing, and picker functionality using Capacitor's filesystem and plugins, with fallbacks for web environments.

**Goal:**
Develop a cross-platform file toolset using Capacitor that abstracts file system operations, providing a unified API for file access, manipulation, and sharing while respecting each platform's permissions model and storage limitations.

---

## CBX-09: Storage Migration E2E Tests

**Tech Stack:** React, TypeScript, Capacitor, Vitest, Playwright/E2E Framework

**Required Dependencies:**
- `@capacitor/core`: ^5.0.0+
- `@capacitor/preferences`: Storage layer
- `vitest`: Unit testing
- `playwright` or `detox`: E2E testing
- `typescript`: Type safety

**Prompt:**
Create comprehensive end-to-end tests for storage migration scenarios, ensuring data integrity across IndexedDB and Capacitor storage transitions. Test on iOS, Android, and web platforms with various network conditions and app state transitions.

**Goal:**
Establish robust E2E test coverage for storage migration using Capacitor APIs across platforms, validating data consistency, performance, and error handling during and after storage layer transitions.

---

## CBX-10: Vitest Migration

**Tech Stack:** React, TypeScript, Capacitor, Vitest, Native Module Mocking

**Required Dependencies:**
- `vitest`: ^1.0.0+
- `@capacitor/core`: ^5.0.0+
- `@vitest/ui`: Test UI
- `jsdom`: DOM simulation
- `typescript`: Type safety
- `c8`: Code coverage

**Prompt:**
Migrate existing test suite from another testing framework to Vitest while ensuring Capacitor plugin mocking works correctly. Set up native module mocks, platform detection mocks, and bridge communication stubs for reliable testing.

**Goal:**
Convert the test suite to Vitest with proper Capacitor plugin mocking, ensuring tests run reliably in CI/CD environments while maintaining coverage for native bridge interactions and platform-specific code paths.
