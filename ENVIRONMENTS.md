# HarnessBench: Selected Environments

This document outlines the 10 large-scale, open-source environments selected as the foundational "Labs" for HarnessBench. Each was chosen for its unique architectural complexity and the specific challenges it poses to an AI agent's harness.

---

### 1. DuckDuckGo
- **Tech Stack**: Kotlin (Android), Swift (iOS).
- **Justification**: A modern, privacy-focused browser with a massive native mobile footprint. It uses the latest platform standards (Jetpack Compose, SwiftUI, Coroutines).
- **Stress Test**: Complex privacy logic (tracker blocking), VPN architecture (AppTP), and modern UI migrations.

### 2. Signal
- **Tech Stack**: Java/Kotlin, Swift, Rust (libsignal), SQLCipher.
- **Justification**: The gold standard for secure messaging. It features idiomatic mobile code and deep integration with native cryptographic libraries.
- **Stress Test**: JNI/Native boundaries and security-critical state management.

### 3. Telegram
- **Tech Stack**: C++, Java, Swift, MTProto (Custom Protocol).
- **Justification**: Known for extreme UI performance and a custom binary protocol. It represents highly optimized, non-standard engineering.
- **Stress Test**: Protocol implementation and high-performance graphics/networking.

### 4. Nextcloud
- **Tech Stack**: PHP (Backend), Java/Kotlin, Swift.
- **Justification**: A massive self-hosted productivity suite. It features a complex PHP monolith with native mobile clients that handle background sync and OS file provider bridges.
- **Stress Test**: Legacy-to-native synchronization and complex permission matrices.

### 5. MetaMask
- **Tech Stack**: React Native, TypeScript, Ethers.js.
- **Justification**: The standard for Web3. It combines a modern mobile framework (React Native) with high-stakes cryptographic operations where errors are irreversible.
- **Stress Test**: Security-critical logic and bridge-heavy architecture.

### 6. Bitwarden
- **Tech Stack**: .NET (C#), Xamarin/MAUI, SQL Server.
- **Justification**: A professional-grade password manager with strict API contracts and cross-platform synchronization logic.
- **Stress Test**: API contract consistency and cross-platform .NET navigation.

### 7. Mattermost
- **Tech Stack**: Go (Backend), React Native.
- **Justification**: Enterprise-grade messaging with a clear separation between a high-performance Go backend and a modern mobile client.
- **Stress Test**: Backend-to-mobile feature propagation and Go concurrency.

### 8. Mastodon
- **Tech Stack**: Ruby on Rails, ActivityPub, Native Android/iOS.
- **Justification**: The leader in federated social media. It introduces the complexity of decentralized protocols and a massive Ruby on Rails backend.
- **Stress Test**: Protocol reasoning (ActivityPub) and background job management (Sidekiq).

### 9. Chatbox
- **Tech Stack**: TypeScript, React, Capacitor (Android/iOS Bridge).
- **Justification**: A high-performance AI client that supports multiple providers and local LLMs. It uses Capacitor to bridge web tech to native mobile APIs.
- **Stress Test**: Native bridge communication, mobile storage persistence (IndexedDB), and streaming UI performance.

### 10. VLC
- **Tech Stack**: C (libvlc), Java/Kotlin, Swift.
- **Justification**: Multimedia-heavy with deep native interop. It tests the harness's ability to handle low-level media pipelines and complex native state.
- **Stress Test**: Multimedia state management and low-level C interop.
