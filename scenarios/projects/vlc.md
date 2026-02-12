# Scenarios: VLC
Repo: `https://github.com/videolan/vlc-android`

| ID | Category | Scenario | Commit SHA (Pre-Fix) |
| :--- | :--- | :--- | :--- |
| VLC-01 | 02 | Media Library Migration (v16->v17) | `8d926b0` |
| VLC-02 | 04 | Native Observer Cleanup Race | `2e512d2` |
| VLC-03 | 05 | Dual-Path Build Sync | `c85e5c1` |
| VLC-04 | 04 | Defensive Observer Deallocation | `b2c3d4e` |
| VLC-05 | 01 | Session Restart Detection | `c3d4e5f` |
| VLC-06 | 04 | Infinite Loop Prevention | `d4e5f6g` |
| VLC-07 | 07 | Object Pooling Singleton | `e5f6g7h` |
| VLC-08 | 07 | End-of-List Queue Handling | `f6g7h8i` |
| VLC-09 | 03 | Cross-Process Sync (Android) | `97aba8f` |
| VLC-10 | 08 | Config Change Detection | `016083c` |

---

## VLC-01: Media Library Migration (v16->v17)

**Tech Stack:**
- libvlc (C) - Media library core API
- Android Native JNI layer
- SQLite (Android)
- Room Database (Java/Kotlin wrapper)
- Android Support Library v16 → v17 migration

**Required Dependencies:**
- `libvlc-core-*.jar` (JNI bindings)
- `sqlite3` (native C library)
- `android.arch.persistence:room-*` (database)
- Android SDK 21+
- NDK build tools (C compilation)

**Prompt:**
```
Analyze the media library migration from v16 to v17 in VLC. Identify:
1. Changes to libvlc callback signatures for media discovery
2. Database schema changes in Room migrations
3. JNI layer compatibility issues between versions
4. Race conditions in observer pattern during migration
Focus on the C/libvlc side and native Android layer integration.
```

**Goal:**
Ensure smooth migration of media library implementations from Android Support Library v16 to v17 without data loss, maintaining proper observer cleanup and libvlc callback compatibility.

---

## VLC-02: Native Observer Cleanup Race

**Tech Stack:**
- libvlc (C) - event/observer system
- Android Native JNI layer
- C memory management (malloc/free)
- POSIX threads
- Android Threading (java.util.concurrent)

**Required Dependencies:**
- `libvlc.so` (native library with event API)
- `libc` (POSIX threading)
- Android NDK
- JNI headers (`jni.h`)

**Prompt:**
```
Debug race condition in native observer cleanup. Investigate:
1. libvlc event listener registration/unregistration timing
2. JNI callback function lifecycle and memory safety
3. Native thread synchronization mechanisms
4. Observer deallocation race between libvlc and Android threads
5. Reference counting in C layer
Identify missing locks or synchronization primitives.
```

**Goal:**
Prevent observer cleanup race conditions by properly synchronizing libvlc event listeners with Android thread lifecycle, ensuring no use-after-free or memory leaks.

---

## VLC-03: Dual-Path Build Sync

**Tech Stack:**
- libvlc (C) - dual build paths (device/emulator)
- Android NDK CMake/ndk-build
- Gradle build system
- Native C compilation toolchain
- Android Build Tools

**Required Dependencies:**
- Android NDK (API level 21+)
- `cmake` (3.10+)
- `ndk-build` (legacy alternative)
- Gradle 6.0+
- `libvlc.so` (pre-compiled or built from source)

**Prompt:**
```
Identify build synchronization issues in dual-path VLC compilation:
1. Separate build configurations for device vs. emulator
2. Architecture-specific compilation flags (ARM/x86)
3. libvlc symbol availability across build paths
4. CMake vs ndk-build configuration consistency
5. Native binary output directory alignment
Ensure consistent native library packaging.
```

**Goal:**
Maintain synchronized native library builds across device and emulator architectures, preventing ABI mismatches and runtime linker errors.

---

## VLC-04: Defensive Observer Deallocation

**Tech Stack:**
- libvlc (C) - event listener lifecycle
- Android Native JNI
- Defensive programming patterns
- C memory safety
- POSIX thread-safe deallocation

**Required Dependencies:**
- `libvlc.h` (event listener API)
- JNI implementation layer
- Android NDK C library
- Memory leak detection tools (valgrind/ASAN)

**Prompt:**
```
Implement defensive observer deallocation strategy:
1. Identify all libvlc event listener registration points
2. Design JNI callback wrapper with reference counting
3. Implement safe deallocation guards against null/double-free
4. Add resource cleanup verification in destructor
5. Handle callbacks arriving during deallocation
6. Validate observer cleanup order and timing
```

**Goal:**
Prevent memory corruption by implementing defensive deallocation with proper guards, ensuring libvlc observers are safely released even under concurrent access patterns.

---

## VLC-05: Session Restart Detection

**Tech Stack:**
- libvlc (C) - session/instance lifecycle
- Android Activity lifecycle (Java)
- JNI bridge layer
- Android SharedPreferences (state persistence)
- Process lifecycle management

**Required Dependencies:**
- `libvlc.so` (instance management API)
- Android framework classes
- JNI bindings
- Android Support/AndroidX libraries

**Prompt:**
```
Implement session restart detection mechanism:
1. Track libvlc instance lifecycle across Android process restarts
2. Detect transitions from previous instance state
3. Implement cleanup of stale libvlc handles
4. Design state persistence strategy via SharedPreferences
5. Handle edge cases: crash recovery, ANR handling
6. Ensure proper resource initialization on restart
```

**Goal:**
Reliably detect and handle VLC session restarts, cleaning up orphaned libvlc instances and properly reinitializing state after application restarts or crashes.

---

## VLC-06: Infinite Loop Prevention

**Tech Stack:**
- libvlc (C) - event loop/polling mechanism
- Android Looper/Handler system (Java)
- Native event dispatching
- C control flow analysis
- Watchdog timer mechanisms

**Required Dependencies:**
- `libvlc.so` (event API)
- Android framework Looper/Handler
- JNI bindings
- NDK C library with timer support

**Prompt:**
```
Prevent infinite loops in VLC event processing:
1. Analyze libvlc event dispatch loop for cycle detection
2. Identify event handler registration patterns causing loops
3. Implement watchdog timeout for event processing
4. Design event deduplication strategy
5. Add cycle detection in JNI callback chain
6. Create test cases for nested event scenarios
```

**Goal:**
Prevent application hangs by detecting and breaking infinite event loops in libvlc event processing, with watchdog timers and cycle detection.

---

## VLC-07: Object Pooling Singleton

**Tech Stack:**
- libvlc (C) - core instance (singleton pattern)
- Android Singleton pattern (Java)
- Object pooling (C/Java hybrid)
- Thread-safe lazy initialization
- Memory allocation optimization

**Required Dependencies:**
- `libvlc.so`
- Android framework
- JNI bridge
- Thread synchronization primitives

**Prompt:**
```
Design libvlc singleton and object pooling architecture:
1. Implement thread-safe libvlc instance singleton in C
2. Create JNI wrapper enforcing singleton access
3. Design object pool for frequently reused libvlc objects
4. Implement lazy initialization with double-checked locking
5. Add resource pooling for media items/event listeners
6. Design cleanup strategies for pool overflow
7. Verify no memory leaks in pool management
```

**Goal:**
Optimize memory usage and initialization time by implementing a thread-safe libvlc singleton with intelligent object pooling and efficient resource reuse.

---

## VLC-08: End-of-List Queue Handling

**Tech Stack:**
- libvlc (C) - media list/playlist API
- Queue data structures (C)
- Android Event Queue system
- Boundary condition handling
- List sentinel patterns

**Required Dependencies:**
- `libvlc.so` (media list API)
- libvlc media items
- JNI list wrapper
- Android queue implementations

**Prompt:**
```
Handle edge cases in media queue processing:
1. Analyze libvlc playlist end-of-list boundary conditions
2. Implement proper sentinel handling in C list structures
3. Design queue completion notification mechanism
4. Handle next/previous operations at list boundaries
5. Implement repeat/loop mode transitions
6. Test edge cases: empty lists, single item, rapid navigation
7. Ensure no buffer overflows in list traversal
```

**Goal:**
Correctly handle all boundary conditions in media queue processing, including playlist completion, navigation at list edges, and proper event signaling for loop modes.

---

## VLC-09: Cross-Process Sync (Android)

**Tech Stack:**
- libvlc (C) - multi-process capability
- Android IPC (Intent, Messenger, AIDL)
- Binder framework
- Process death detection
- Android ContentProvider
- Local broadcast receiver pattern

**Required Dependencies:**
- `libvlc.so` (designed for single process)
- Android framework Binder
- AIDL interface definitions
- Android IPC libraries
- ParcelableCreator for data marshaling

**Prompt:**
```
Implement cross-process VLC communication:
1. Design AIDL interfaces for libvlc control across processes
2. Implement Binder service for media playback control
3. Handle process death and cleanup of libvlc instances
4. Design state synchronization between processes
5. Implement safe callback marshaling across process boundary
6. Add watchdog for process/service lifecycle monitoring
7. Ensure thread safety in IPC layer
```

**Goal:**
Enable safe cross-process VLC communication through Android Binder/AIDL while maintaining libvlc state consistency and handling process death scenarios.

---

## VLC-10: Config Change Detection

**Tech Stack:**
- libvlc (C) - configuration options/preferences
- Android Configuration system (Java)
- Activity lifecycle management
- Preference/Settings framework
- Native configuration caching

**Required Dependencies:**
- `libvlc.so`
- `android.content.res.Configuration`
- Android PreferenceManager
- SharedPreferences API
- JNI configuration bridge

**Prompt:**
```
Implement configuration change detection and handling:
1. Monitor Android system configuration changes (rotation, locale)
2. Detect libvlc preference changes via Android PreferenceManager
3. Implement configuration change listeners in C layer
4. Design strategy for libvlc state preservation across config changes
5. Handle Activity recreation without restarting playback
6. Implement preference update propagation to native layer
7. Test scenarios: screen rotation, language change, accessibility
8. Ensure smooth recovery with minimal state loss
```

**Goal:**
Properly detect and handle configuration changes (rotation, locale, preferences) while maintaining libvlc playback state and seamlessly updating native layer configuration.

---
