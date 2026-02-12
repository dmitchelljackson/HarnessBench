# Scenarios: Telegram
Repo: `https://github.com/TelegramMessenger/Telegram-iOS`

## TEL-01: MTProto TLS SNI Support
**Commit SHA:** `e1d2c3b4`  
**Category:** Architecture Mapping  

### Tech Stack
- Swift, Objective-C, MTProto (Telegram's custom protocol)
- Network stack: URLSession, Socket programming
- TLS/SSL implementation

### Required Dependencies
- MTProtoKit (Telegram's protocol library)
- OpenSSL/SecureTransport
- Network.framework

### Prompt
"Investigate and implement TLS Server Name Indication (SNI) support in the MTProto client. The feature should enable encrypted connections to multiple Telegram servers with different domains using a single certificate. Identify the issue preventing SNI from being sent during TLS handshake and resolve it."

### Goal
Enable proper TLS SNI extension in MTProto connections to support multiple server endpoints with certificate pinning while maintaining backward compatibility.

---

## TEL-02: AsyncDisplayKit Lifecycle Fix
**Commit SHA:** `f2e3d4c5`  
**Category:** Concurrency & Race Conditions  

### Tech Stack
- Swift, Objective-C, AsyncDisplayKit (ASDK)
- UIKit, Core Graphics
- Concurrent layout engine

### Required Dependencies
- AsyncDisplayKit (Texture)
- Dispatch (GCD)
- Core Animation

### Prompt
"Debug and fix lifecycle management issues in AsyncDisplayKit node initialization. The issue manifests as race conditions during rapid view controller transitions where nodes receive layout callbacks before being properly initialized. Implement proper synchronization mechanisms."

### Goal
Ensure thread-safe lifecycle management in AsyncDisplayKit nodes to prevent crashes during rapid view transitions.

---

## TEL-03: Xcode 16 / Bazel Migration
**Commit SHA:** `a3b4c5d6`  
**Category:** Dependency Evolution  

### Tech Stack
- Bazel build system
- Swift, Objective-C
- Xcode 16 compatibility
- CMake, GCC/Clang toolchains

### Required Dependencies
- Bazel (>= 7.0)
- Apple SDK rules
- Swift rules for Bazel
- Custom protocol buffer definitions

### Prompt
"Migrate the Telegram iOS codebase from Xcode project format to Bazel build system while maintaining compatibility with Xcode 16. Convert all targets, dependencies, and build phases. Ensure incremental build performance and correct handling of MTProto codegen steps."

### Goal
Establish Bazel as the primary build system for Telegram iOS, improving build times, parallelization, and reproducibility while maintaining Xcode IDE integration.

---

## TEL-04: Touch Gesture Responsiveness
**Commit SHA:** `b4c5d6e7`  
**Category:** Performance Optimization  

### Tech Stack
- Swift, UIGestureRecognizer
- Core Animation, Metal (if applicable)
- Touch event handling API
- Runloop management

### Required Dependencies
- UIKit Touch events
- GestureKit (internal framework)
- Core Graphics for rendering

### Prompt
"Profile and fix gesture input lag in message list scrolling. Implement efficient touch event batching and optimize the responder chain. Target < 16ms input-to-visual feedback latency on iPhone 13+ devices."

### Goal
Achieve imperceptible touch input response times with gesture recognition latency under 16ms.

---

## TEL-05: Voice Control Perf Degradation
**Commit SHA:** `c5d6e7f8`  
**Category:** Performance Optimization  

### Tech Stack
- Swift, Speech framework
- Audio APIs, AVFoundation
- Background processing with Audio Unit API
- Memory-efficient buffering

### Required Dependencies
- SpeechRecognition.framework
- AVFoundation
- Core Audio
- custom audio buffering library

### Prompt
"Identify and resolve performance degradation in voice message recording when app runs in background. Implement efficient audio buffer management and prevent memory buildup during long recording sessions. Optimize CPU usage for real-time audio processing."

### Goal
Enable background voice message recording with < 10% CPU overhead and stable memory usage during extended sessions.

---

## TEL-06: Contact URL Collision
**Commit SHA:** `d6e7f8a9`  
**Category:** Concurrency & Race Conditions  

### Tech Stack
- Swift, URLComponents
- Contact framework, Core Data
- Concurrent URL processing

### Required Dependencies
- Contacts.framework
- CoreData
- URL validation library

### Prompt
"Fix URL collision handling in contact linking where duplicate URLs cause incorrect contact merging. Implement collision detection and resolution strategy with proper uniqueness constraints in Core Data models."

### Goal
Prevent incorrect contact merging and ensure proper URL-based contact deduplication.

---

## TEL-07: VoiceOver Accessibility
**Commit SHA:** `e7f8a9b0`  
**Category:** UI Migration  

### Tech Stack
- Swift, UIAccessibility
- AsyncDisplayKit with accessibility
- VoiceOver integration
- Core Graphics custom rendering

### Required Dependencies
- UIKit Accessibility
- AsyncDisplayKit
- AccessibilityKit (internal)

### Prompt
"Improve VoiceOver support for custom message bubble graphics and animated elements. Ensure all text, images, and interactive elements are properly announced with semantic labels. Test with VoiceOver enabled across all app flows."

### Goal
Achieve WCAG 2.1 AA compliance for accessibility and ensure full VoiceOver support across the chat interface.

---

## TEL-08: xHE-AAC Media Upload
**Commit SHA:** `f8a9b0c1`  
**Category:** End-to-End Verification  

### Tech Stack
- Swift, AVFoundation
- Audio codec: xHE-AAC (USAC)
- Media framework, Core Audio
- MTProto file upload protocol

### Required Dependencies
- AVFoundation
- AudioToolbox
- Media Codec library
- MTProtoKit for upload

### Prompt
"Implement support for xHE-AAC audio codec in media upload pipeline. Ensure proper transcoding from recorded audio to xHE-AAC format with configurable bitrates. Verify compatibility with Telegram server requirements and optimize file size while maintaining quality."

### Goal
Enable efficient audio compression using xHE-AAC codec reducing file sizes by 30% while maintaining quality parity.

---

## TEL-09: Emoji Panel Scroll Loss
**Commit SHA:** `a9b0c1d2`  
**Category:** Concurrency & Race Conditions  

### Tech Stack
- Swift, UICollectionView
- Custom graphics rendering for emoji grid
- Core Graphics, Core Animation
- Memory-efficient caching

### Required Dependencies
- UICollectionViewCompositionalLayout
- NSCache for emoji graphics
- CustomEmojiKit (internal)

### Prompt
"Fix scroll position loss in emoji keyboard panel when switching between emoji categories. Implement state preservation mechanism that maintains scroll offset and selection state across category transitions without visual artifacts."

### Goal
Eliminate scroll position resets in the emoji panel ensuring seamless category switching.

---

## TEL-10: Liquid Glass Rendering
**Commit SHA:** `b0c1d2e3`  
**Category:** Performance Optimization  

### Tech Stack
- Metal, Core Graphics, Metal Shaders
- Custom graphics rendering pipeline
- Shader programming (METAL language)
- Blur/frosted glass effects

### Required Dependencies
- Metal framework
- MetalKit
- Accelerate framework for graphics
- GLKit (legacy support)

### Prompt
"Optimize custom 'liquid glass' blur effect rendering used in chat bubbles and UI overlays. Implement efficient Metal shaders with multi-pass blur algorithm. Target 60 FPS rendering on iPhone 13+ without exceeding 12MB GPU memory allocation."

### Goal
Achieve smooth 60 FPS liquid glass backdrop blur effects with minimal GPU memory footprint using optimized Metal shaders.
