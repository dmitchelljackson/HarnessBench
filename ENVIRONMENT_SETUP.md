# HarnessBench: Environment Setup Guide

This document tracks the infrastructure requirements for running the 10 target environments.

## Global Prerequisites
- **macOS (Darwin)**: Required for iOS/Xcode scenarios.
- **Android Studio & SDK**: Required for all Android scenarios.
- **Docker & Docker Compose**: For spinning up backends (Mastodon, Nextcloud, etc.).
- **Node.js (v20+)**: For React Native and Web-based frontends.

## Infrastructure Breakdown

| Project | Primary Language | Build System | Heavy Dependencies |
| :--- | :--- | :--- | :--- |
| DuckDuckGo | Kotlin, Swift | Gradle, Xcode | Privacy engine logic |
| Signal | Kotlin, Rust | Gradle, Cargo | `libsignal` native libs |
| Telegram | C++, Swift | Bazel, Gradle | MTProto / Custom Graphics |
| Nextcloud | PHP | Composer | Apache/Nginx, MySQL |
| MetaMask | TypeScript | npm/yarn | React Native, Cocoapods |
| Bitwarden | C# | .NET SDK | SQL Server, MAUI |
| Mattermost | Go, TypeScript | Make, npm | PostgreSQL, Go Toolchain |
| Mastodon | Ruby, Kotlin | Bundler, Gradle | Redis, PostgreSQL, Sidekiq |
| Chatbox | TypeScript | npm | React, Capacitor, Mobile APIs |
| VLC | C, Kotlin, Swift | Make, Gradle | `libvlc` native binaries |

## Image Requirements
To ensure consistency, the benchmarking image should contain the following toolchains:

### 1. Languages & Runtimes
- **Go 1.21+** (Mattermost)
- **PHP 8.2 + Composer** (Nextcloud)
- **Ruby 3.2 + Bundler** (Mastodon)
- **.NET 8.0 SDK** (Bitwarden)
- **Node.js 20 + npm/pnpm** (Chatbox, MetaMask, Mattermost UI)
- **Rust Toolchain (Cargo)** (Signal/libsignal)
- **Python 3.11+** (Home Assistant scenarios & Scripting)

### 2. Databases & Services
- **PostgreSQL 15+**
- **Redis 7+**
- **MySQL / MariaDB**

### 3. Build & System Tools
- **Gradle 8+** (Android components)
- **Bazel** (Telegram components)
- **CMake / Make / Ninja** (VLC / Native components)
- **Git & GitHub CLI (gh)**
- **Android Command Line Tools** (SDKManager, ADB)

## Host Requirements (macOS)
The host must provide the "Runtime Environment" for mobile:
- **Xcode 15+** (iOS Simulator & Build)
- **Android Emulator** (with hardware acceleration)
- **ADB** (connected to the benchmark environment)
