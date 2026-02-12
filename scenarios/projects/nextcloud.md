# Scenarios: Nextcloud
Repo: `https://github.com/nextcloud/server`

| ID | Category | Scenario | Commit SHA (Pre-Fix) |
| :--- | :--- | :--- | :--- |
| NXC-01 | 04 | Etag DB Deadlock | `a9b8c7d6` |
| NXC-02 | 02 | Large File Chunk Skipping | `b0c1d2e3` |
| NXC-03 | 07 | Trashbin Restoration Opt | `c1d2e3f4` |
| NXC-04 | 04 | iOS Background Task Stall | `d2e3f4g5` |
| NXC-05 | 07 | Background Job Memory Leak | `e3f4g5h6` |
| NXC-06 | 07 | Excessive DB Queries | `f4g5h6i7` |
| NXC-07 | 04 | Concurrent Deletion Perf | `g5h6i7j8` |
| NXC-08 | 04 | Android Sync Regression | `h6i7j8k9` |
| NXC-09 | 01 | Desktop Conflict Resolution | `i7j8k9l0` |
| NXC-10 | 07 | iOS Parallel Uploads | `j8k9l0m1` |

---

## NXC-01: Etag DB Deadlock

**Category:** 04 (Concurrency/Deadlocks)

### Tech Stack
- **Backend:** PHP 7.4+, OC\Files\Cache (File metadata cache system)
- **Database:** MySQL/PostgreSQL with locking mechanisms
- **Sync Client:** Nextcloud Desktop Client (C++/Qt), iOS/Android mobile clients

### Required Dependencies
- `doctrine/dbal` - Database abstraction layer
- `symfony/cache` - Cache management
- `nextcloud/server-core` - Core Nextcloud services
- iOS WebDAV/HTTP client libraries
- Android HTTP client libraries

### Prompt
"Debug and fix the database deadlock that occurs when multiple clients simultaneously update ETag (entity tag) values in the database during file synchronization. The deadlock happens in the file metadata cache system when clients from different platforms (Desktop, iOS, Android) simultaneously check and update file state. Analyze transaction isolation levels and locking order to resolve the concurrent access issue without breaking the sync consistency model."

### Goal
Resolve database deadlock in concurrent file metadata updates while maintaining data consistency across Desktop, iOS, and Android clients.

---

## NXC-02: Large File Chunk Skipping

**Category:** 02 (Incorrect Behavior)

### Tech Stack
- **Backend:** PHP, OC\Files\Storage (Storage abstraction layer)
- **Chunked Upload Protocol:** WebDAV with chunk handling
- **Database:** File state tracking
- **Sync Client:** Desktop Client, iOS/Android with chunked upload support

### Required Dependencies
- `nextcloud/chunked-upload-processor`
- `symfony/http-foundation` - HTTP request/response handling
- Mobile HTTP client libraries with resume capability
- WebDAV protocol implementation

### Prompt
"Fix the issue where large file uploads are skipping chunks during the transfer process, causing incomplete or corrupted files. This affects all sync clients (Desktop, iOS, Android) uploading files larger than the chunk threshold. Investigate the chunk verification mechanism, checksum validation, and the interaction between the PHP backend's chunk assembly logic and the various client implementations. Ensure proper chunk tracking and resumption logic."

### Goal
Ensure all file chunks are properly uploaded and reassembled without skipping, maintaining file integrity across all client platforms.

---

## NXC-03: Trashbin Restoration Optimization

**Category:** 07 (Performance)

### Tech Stack
- **Backend:** PHP, OC\Files\Trashbin (Trash management system)
- **Database:** Trashbin metadata storage
- **API:** REST API for restore operations
- **Sync Client:** Desktop Client, iOS/Android clients

### Required Dependencies
- `nextcloud/server-core` - Core file operations
- `symfony/process` - Process management for bulk operations
- Database query optimization tools
- Mobile UI frameworks for progress indication

### Prompt
"Optimize the trashbin restoration process which is currently slow when restoring multiple deleted files. The performance issue affects users attempting batch restore operations from the Web UI and from sync clients (Desktop, iOS, Android). Analyze the database queries, file system operations, and event hooks fired during restoration. Implement caching, batch processing, and query optimization to handle bulk restore operations efficiently while maintaining consistency."

### Goal
Significantly improve trashbin restoration performance for batch operations across web and all sync client platforms.

---

## NXC-04: iOS Background Task Stall

**Category:** 04 (Resource Stalls)

### Tech Stack
- **Mobile Client:** iOS (Swift/Objective-C)
- **Background Framework:** iOS Background Tasks API, URLSession background sessions
- **Backend:** PHP WebDAV/HTTP server
- **Networking:** HTTP/2, SSL/TLS

### Required Dependencies
- `BackgroundTasks` framework (iOS)
- `Foundation.URLSession` - HTTP session management
- iOS keychain for credential storage
- `os.log` for background task logging

### Prompt
"Debug and fix the iOS sync client which is stalling during background synchronization tasks. Background uploads and downloads are not completing, and the app is not resuming when brought to foreground. Investigate the iOS background task timeout issues, URLSession configuration, app lifecycle handling, and the interaction with the PHP backend. Ensure proper handling of background task expiration, network interruptions, and credential refresh during background operations."

### Goal
Enable reliable background synchronization on iOS with proper task completion and recovery from interruptions.

---

## NXC-05: Background Job Memory Leak

**Category:** 07 (Resource Leak)

### Tech Stack
- **Backend:** PHP with Background Job Queue system
- **Job Queue:** OC\BackgroundJob (Cron/SystemJob)
- **Memory Management:** PHP memory limits, garbage collection
- **Database:** Job state persistence

### Required Dependencies
- `nextcloud/server-core` - Background job infrastructure
- `symfony/process` - Background process management
- PHP memory profiling tools
- Database connection pooling

### Prompt
"Identify and fix the memory leak in the Nextcloud background job system that causes PHP processes to consume increasing memory over time. The leak affects scheduled jobs (notifications, index building, maintenance tasks) running on the backend. Profile memory usage across multiple job executions, analyze object references, database connections, and caching layers. Ensure proper cleanup of resources after each job completes."

### Goal
Eliminate memory leak in background job execution to maintain stable memory usage over extended periods.

---

## NXC-06: Excessive Database Queries

**Category:** 07 (Performance)

### Tech Stack
- **Backend:** PHP with ORM/Query Builder
- **Database:** MySQL/PostgreSQL with query profiling
- **Cache Layer:** Redis/APCu caching
- **API:** REST API endpoints

### Required Dependencies
- `doctrine/dbal` - Database abstraction
- `symfony/cache` - Cache management
- Database query logging/profiling tools
- Redis or APCu cache implementation

### Prompt
"Optimize file listing and directory navigation which generates excessive database queries. Each directory load is executing N+1 queries to fetch file metadata, folder contents, and permissions. Analyze the ORM usage patterns, implement query batching, add caching layers for file listings, and optimize the data fetching strategy. This affects performance for both web UI and sync clients (Desktop, iOS, Android) when navigating large directory structures."

### Goal
Reduce database query count for file operations and implement effective caching to improve response times.

---

## NXC-07: Concurrent Deletion Performance

**Category:** 04 (Concurrency)

### Tech Stack
- **Backend:** PHP file operations, lock/unlock mechanisms
- **Database:** Transaction management
- **Locking:** Distributed locks for concurrent operations
- **Sync Client:** Desktop, iOS, Android with concurrent operations

### Required Dependencies
- `nextcloud/server-core` - File operations
- `doctrine/dbal` - Database transactions
- Redis or database-based locks
- Mobile queue management systems

### Prompt
"Fix performance degradation when multiple clients attempt concurrent file deletion. The operation becomes extremely slow when Desktop, iOS, and Android clients simultaneously delete files or when a single client recursively deletes large directory trees. Investigate locking mechanisms, transaction handling, and cascading delete operations. Optimize the concurrent delete process to minimize lock contention while maintaining data consistency."

### Goal
Improve concurrent delete performance across multiple client platforms without sacrificing data integrity.

---

## NXC-08: Android Sync Regression

**Category:** 04 (Regression)

### Tech Stack
- **Mobile Client:** Android (Java/Kotlin)
- **Sync Engine:** Android ContentProvider or WorkManager
- **Backend:** PHP WebDAV/HTTP server
- **Networking:** HTTP client, SSL/TLS, background sync

### Required Dependencies
- `androidx.work.WorkManager` - Background work scheduling
- `okhttp3` or `retrofit` - HTTP client
- `android.content.ContentProvider` - Data synchronization
- Android keystore for credentials
- SQLite for local file state

### Prompt
"Debug the Android sync client which has regressed in the latest version, failing to properly synchronize file changes. The client is not detecting local changes, not uploading modified files, and not pulling remote updates. Investigate the sync worker configuration, file system monitoring, local database state management, and communication with the PHP backend. Ensure proper integration with Android background work scheduling and credential management."

### Goal
Restore full synchronization functionality on Android across file uploads, downloads, deletions, and conflict resolution.

---

## NXC-09: Desktop Conflict Resolution

**Category:** 01 (Feature Implementation)

### Tech Stack
- **Desktop Client:** C++/Qt framework
- **Sync Engine:** Custom sync algorithm with conflict detection
- **Backend:** PHP WebDAV/HTTP API
- **Storage:** Local file system with metadata tracking

### Required Dependencies
- Qt Framework (Core, Network, Widgets)
- `openssl` - HTTPS support
- Sqlite3 - Local sync database
- Platform-specific file system monitoring APIs

### Prompt
"Implement a robust conflict resolution system for the Nextcloud Desktop Client that intelligently handles cases where the same file is modified both locally and on the server. The client should detect conflicts, present options to the user (keep local, keep server, or merge), and handle edge cases like simultaneous deletions. Integrate with the PHP backend to verify server state and ensure consistency."

### Goal
Provide users with a reliable, intuitive conflict resolution mechanism when synchronized files diverge between local and server copies.

---

## NXC-10: iOS Parallel Uploads

**Category:** 07 (Performance)

### Tech Stack
- **Mobile Client:** iOS (Swift)
- **Networking:** URLSession with parallel task management
- **Backend:** PHP with concurrent upload handling
- **Protocol:** HTTP/2 for multiplexing

### Required Dependencies
- `Foundation.URLSession` - HTTP session management
- `os.log` - Performance logging
- iOS file I/O frameworks
- Certificate pinning libraries
- Local SQLite for upload queue management

### Prompt
"Optimize the iOS sync client to upload multiple files in parallel instead of sequentially, significantly improving overall sync performance. Implement parallel task queuing while respecting system resource limits, handling network interruptions for individual uploads, and maintaining proper progress reporting. Coordinate with the PHP backend to ensure it can handle parallel uploads from a single client without overwhelming resources or causing lock contention."

### Goal
Enable parallel file uploads on iOS with efficient resource utilization and network reliability while maintaining server stability.
