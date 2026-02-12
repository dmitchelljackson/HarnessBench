# Scenarios: Mastodon
Repo: `https://github.com/mastodon/mastodon`

| ID | Category | Scenario | Commit SHA (Pre-Fix) |
| :--- | :--- | :--- | :--- |
| MSN-01 | 03 | Quote Posts (FEP-044f) | `86cff1a` |
| MSN-02 | 04 | ActivityPub Thread-Unsafety | `1958875` |
| MSN-03 | 07 | Sidekiq Mention Optimization | `dc6d8f8` |
| MSN-04 | 04 | Featured Collections NoMethodError | `77d2cdb` |
| MSN-05 | 04 | Delivery Worker HTTP Errors | `55a7b1e` |
| MSN-06 | 01 | Fetch All Replies Protocol | `faed9bf` |
| MSN-07 | 02 | Sidekiq JSON Serialization | `b2c3d4e` |
| MSN-08 | 09 | Activity Serialization Refactor | `c3d4e5f` |
| MSN-09 | 07 | Direct Inbox Delivery | `d4e5f6g` |
| MSN-10 | 04 | Stuck Notifications Race | `e5f6g7h` |
| MSN-11 | 10 | Android Media Upload | `f6g7h8i` |
| MSN-12 | 08 | iOS Navigation State | `g7h8i9j` |

---

## MSN-01: Quote Posts (FEP-044f)

**Tech Stack:**
- Ruby on Rails 7.x
- PostgreSQL
- ActivityPub Protocol (FEP-044f implementation)
- Redis (for caching)

**Required Dependencies:**
- `rails-activities` gem for ActivityPub serialization
- `json-ld` for ActivityPub JSON-LD context
- Database migrations for quote_uri column
- Test suite with RSpec

**Prompt:**
Implement FEP-044f Quote Posts support in Mastodon to allow users to quote other statuses with additional commentary. The feature should serialize quote posts correctly in ActivityPub format, ensuring compatibility with other fediverse implementations. Handle edge cases like quoted posts from blocked users or deleted statuses.

**Goal:**
Enable users to create quote posts (FEP-044f compliant) that reference other statuses while adding their own content. Ensure proper ActivityPub serialization and federation with other servers.

---

## MSN-02: ActivityPub Thread-Unsafety

**Tech Stack:**
- Ruby on Rails 7.x
- PostgreSQL
- ActivityPub Protocol
- Concurrent request handling

**Required Dependencies:**
- Thread-safe database adapters
- Mutex locks for critical sections
- Database constraints and migrations
- RSpec with concurrent testing

**Prompt:**
Fix race conditions in ActivityPub thread processing that occur when multiple workers attempt to fetch and store conversation threads simultaneously. Ensure database consistency when creating in-reply-to relationships and prevent duplicate status creation in thread hierarchies.

**Goal:**
Achieve thread-safe concurrent processing of ActivityPub activities to prevent data corruption, duplicate status creation, and inconsistent conversation hierarchies when handling high-volume federation traffic.

---

## MSN-03: Sidekiq Mention Optimization

**Tech Stack:**
- Ruby on Rails 7.x
- Sidekiq (background job processing)
- PostgreSQL
- Redis (Sidekiq queue)

**Required Dependencies:**
- Sidekiq job classes
- ActiveRecord batch operations
- Performance monitoring (New Relic or similar)
- Database indexes on mentions

**Prompt:**
Optimize Sidekiq workers that process mention notifications to reduce memory consumption and improve throughput. Replace N+1 queries with batch loading, optimize Redis usage, and implement backpressure mechanisms to prevent queue overload during high notification volumes.

**Goal:**
Reduce Sidekiq worker memory footprint and latency for mention processing, improving system performance during peak federation activity when many mentions are processed simultaneously.

---

## MSN-04: Featured Collections NoMethodError

**Tech Stack:**
- Ruby on Rails 7.x
- PostgreSQL
- ActivityPub Collections
- Ruby reflection/metaprogramming

**Required Dependencies:**
- ActiveRecord models for collections
- ActiveModelSerializers for JSON serialization
- Migration files for collection tables
- RSpec for testing edge cases

**Prompt:**
Fix NoMethodError exceptions occurring when featured collections contain references to deleted or inaccessible statuses. Implement robust collection filtering that gracefully handles missing objects without breaking the entire collection serialization.

**Goal:**
Ensure featured collections serialize correctly in ActivityPub responses even when they contain stale or invalid references, preventing server errors and improving federation reliability.

---

## MSN-05: Delivery Worker HTTP Errors

**Tech Stack:**
- Ruby on Rails 7.x
- Sidekiq workers
- HTTP client (httparty or similar)
- PostgreSQL

**Required Dependencies:**
- Delivery worker jobs
- HTTP retry libraries
- Error logging (Sentry)
- Network request mocking for tests

**Prompt:**
Improve error handling in ActivityPub delivery workers that POST activities to remote servers. Implement exponential backoff, circuit breaking for unreachable servers, and proper distinction between temporary network failures and permanent delivery failures (4xx vs 5xx responses).

**Goal:**
Increase reliability and efficiency of ActivityPub activity delivery by properly handling HTTP errors, reducing unnecessary retries, and preventing queue congestion from failed deliveries.

---

## MSN-06: Fetch All Replies Protocol

**Tech Stack:**
- Ruby on Rails 7.x
- ActivityPub Protocol
- PostgreSQL
- HTTP client for remote fetching

**Required Dependencies:**
- ActivityPub::FetchActivity class
- Collection pagination support
- Remote account resolver
- RSpec fixtures for ActivityPub collections

**Prompt:**
Implement protocol-compliant fetching of all replies in a conversation thread from remote ActivityPub servers. Handle pagination of Collection objects, respect rate limits, and ensure proper caching to avoid re-fetching the same conversations repeatedly.

**Goal:**
Allow Mastodon to correctly reconstruct complete conversation threads from federated data by fetching and properly handling ActivityPub Collection objects that contain reply hierarchies.

---

## MSN-07: Sidekiq JSON Serialization

**Tech Stack:**
- Ruby on Rails 7.x
- Sidekiq
- Redis
- Ruby JSON handling

**Required Dependencies:**
- Sidekiq job serialization
- Custom object serializers
- Redis schema migration tools
- RSpec job testing

**Prompt:**
Fix JSON serialization issues in Sidekiq jobs where complex Ruby objects fail to deserialize from Redis. Implement proper serialization of ActivityPub models, Status objects, and Account objects to ensure jobs can be reliably enqueued and processed even after server restarts.

**Goal:**
Ensure reliable serialization and deserialization of complex objects in Sidekiq jobs, preventing silent failures and data loss in background job processing.

---

## MSN-08: Activity Serialization Refactor

**Tech Stack:**
- Ruby on Rails 7.x
- ActiveModel serializers
- ActivityPub protocol
- PostgreSQL

**Required Dependencies:**
- Serializer classes (app/serializers)
- ActivityPub::Serializers
- Test fixtures with various Activity types
- Performance benchmarking tools

**Prompt:**
Refactor Activity serialization code to consolidate duplicate serialization logic across Create, Announce, Like, and other activity types. Ensure the refactored code maintains ActivityPub protocol compliance, improves maintainability, and reduces serialization overhead for high-volume federation scenarios.

**Goal:**
Improve code maintainability and performance by refactoring activity serialization to eliminate duplication while maintaining 100% ActivityPub compliance and improving serialization throughput.

---

## MSN-09: Direct Inbox Delivery

**Tech Stack:**
- Ruby on Rails 7.x
- ActivityPub Inbox protocol
- Sidekiq
- PostgreSQL

**Required Dependencies:**
- Inbox controller implementation
- Signature verification (HTTP Signatures)
- Activity processing pipeline
- Database auditing for delivery tracking

**Prompt:**
Optimize the ActivityPub direct inbox delivery process to handle high-frequency incoming activities from followed accounts. Implement efficient filtering of spam/abuse, signature verification caching, and database query optimization to prevent inbox delivery from becoming a bottleneck.

**Goal:**
Achieve high-throughput direct inbox delivery for ActivityPub activities while maintaining security (HTTP Signature verification) and preventing denial-of-service attacks through optimized processing pipelines.

---

## MSN-10: Stuck Notifications Race

**Tech Stack:**
- Ruby on Rails 7.x
- PostgreSQL (transactions)
- Sidekiq
- Redis

**Required Dependencies:**
- Notification model
- Database transaction management
- Lock mechanisms (SELECT FOR UPDATE)
- RSpec with transaction testing

**Prompt:**
Fix race conditions where notification creation gets stuck or duplicated when multiple workers process the same event simultaneously. Implement proper database locking, idempotent operations, and atomic updates to ensure notification uniqueness and prevent notification loss.

**Goal:**
Eliminate race conditions in notification creation and delivery to ensure users receive notifications reliably without duplicates or missing notifications.

---

## MSN-11: Android Media Upload

**Tech Stack:**
- Ruby on Rails 7.x (backend API)
- Android SDK (native client)
- Kotlin
- MediaStore API
- Multipart HTTP/REST

**Required Dependencies:**
- Android media picker libraries (androidx.activity.result.contract)
- Media compression libraries
- Retrofit or OkHttp for HTTP client
- Mastodon API client (mastodon4j or similar)
- Database migration for media metadata

**Prompt:**
Implement robust media upload support in the Mastodon Android app. Handle large file uploads with progress tracking, implement media compression/optimization for bandwidth, support various media types (images, video, audio), and ensure proper error recovery when uploads fail or are interrupted.

**Goal:**
Enable Mastodon Android users to upload media to statuses with reliable, resumable uploads, proper progress indication, and automatic media optimization for mobile networks.

---

## MSN-12: iOS Navigation State

**Tech Stack:**
- Ruby on Rails 7.x (backend)
- Swift/SwiftUI
- iOS SDK 14+
- URLScheme / DeepLinking

**Required Dependencies:**
- SwiftUI Navigation Stack
- Combine framework for reactive updates
- Core Data for offline navigation state persistence
- URLComponents for deep link parsing
- Mastodon iOS SDK (marstodon)

**Prompt:**
Fix navigation state persistence issues in the Mastodon iOS app where the navigation stack becomes corrupted when the app is backgrounded/foregrounded or when deep linking is used. Ensure proper restoration of navigation context, tab state, and view controller hierarchy across app lifecycle transitions.

**Goal:**
Achieve robust navigation state management in the Mastodon iOS app supporting proper app lifecycle handling, deep linking, and restoration of user context across app suspension/resumption cycles.
