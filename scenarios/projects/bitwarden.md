# Scenarios: Bitwarden
Repo: `https://github.com/bitwarden/server`

| ID | Category | Scenario | Commit SHA (Pre-Fix) |
| :--- | :--- | :--- | :--- |
| BIT-01 | 02 | SQLite/EF Core Consistency | `h7i8j9k0` |
| BIT-02 | 03 | Mobile/Server Permission Sync | `i8j9k0l1` |
| BIT-03 | 06 | OIDC Standards Hardening | `j9k0l1m2` |
| BIT-04 | 09 | ASP.NET Core DI Refactor | `k0l1m2n3` |
| BIT-05 | 05 | Docker Schema Evolution | `l1m2n3o4` |
| BIT-06 | 05 | .NET Runtime Mismatch | `m2n3o4p5` |
| BIT-07 | 02 | Email Character Encoding | `n3o4p5q6` |
| BIT-08 | 06 | Timezone-Sensitive TOTP | `o4p5q6r7` |
| BIT-09 | 03 | Collection Authorization Sync | `p5q6r7s8` |
| BIT-10 | 06 | Encryption Migration v1->v2 | `q6r7s8t9` |

---

## BIT-01: SQLite/EF Core Consistency

**Category:** 02 (Data Migration)

**Tech Stack:**
- .NET 8
- Entity Framework Core 8
- SQLite
- Cross-platform (Windows, Linux, macOS)

**Required Dependencies:**
- `Microsoft.EntityFrameworkCore` (8.0+)
- `Microsoft.EntityFrameworkCore.Sqlite` (8.0+)
- `Microsoft.EntityFrameworkCore.Tools` (8.0+)
- `System.Data.SQLite.Core` (1.0.118+)

**Prompt:**
Resolve data consistency issues between SQLite schema and EF Core migrations in the Bitwarden self-hosted server. When using SQLite as the primary database, certain entity mappings diverge from the generated schema, causing failed migrations and data loss during sync operations. Ensure SQLite provider correctly handles cascade deletes, column constraints, and decimal precision across Windows, Linux, and macOS deployments.

**Goal:**
Ensure SQLite schema matches EF Core migration definitions with proper cascade delete semantics, correct decimal precision for cryptographic operations, and cross-platform consistency. Validate all data migrations execute successfully across all supported operating systems without data loss or constraint violations.

---

## BIT-02: Mobile/Server Permission Sync

**Category:** 03 (Full-Stack Propagation)

**Tech Stack:**
- .NET 8 (ASP.NET Core)
- Entity Framework Core 8
- SignalR for real-time sync
- Cross-platform (Android, iOS, Windows, Linux)

**Required Dependencies:**
- `Microsoft.AspNetCore.SignalR.Core` (8.0+)
- `Microsoft.EntityFrameworkCore` (8.0+)
- `System.Text.Json` (8.0+)
- `Microsoft.Extensions.Caching.StackExchangeRedis` (8.0+)

**Prompt:**
Implement robust permission synchronization between mobile clients and the Bitwarden server to prevent authorization inconsistencies. Mobile applications cached permissions locally, but server-side permission changes were not reliably propagated during sync cycles. Design a cross-platform solution that handles offline-first mobile clients, eventual consistency, and prevents unauthorized access due to stale permissions.

**Goal:**
Create a real-time SignalR-based notification system that propagates permission changes to all connected clients within 2 seconds. Implement conflict resolution for offline mobile clients to merge local changes with server state. Ensure zero-day permission vulnerabilities through event-driven architecture. Test sync consistency across iOS, Android, web, and desktop platforms.

---

## BIT-03: OIDC Standards Hardening

**Category:** 06 (Security Patch)

**Tech Stack:**
- .NET 8 (ASP.NET Core)
- OpenID Connect (OIDC)
- Cryptographic standards
- Cross-platform authentication

**Required Dependencies:**
- `IdentityModel` (5.0+)
- `System.IdentityModel.Tokens.Jwt` (7.0+)
- `Microsoft.IdentityModel.Protocols.OpenIdConnect` (7.0+)
- `Microsoft.AspNetCore.Authentication.OpenIdConnect` (8.0+)

**Prompt:**
Harden OpenID Connect (OIDC) implementation in Bitwarden to meet current security standards and mitigate known vulnerabilities. The existing OIDC handler doesn't validate all required claims, uses weak cryptographic algorithms for signature verification, and fails to implement proper token revocation. Ensure compliance with OAuth 2.0 security best practices and NIST guidelines.

**Goal:**
Implement comprehensive OIDC claim validation, enforce RSA-2048 minimum key size, implement token revocation endpoints, add PKCE support, and validate state parameter handling. Create cross-platform tests for multiple identity providers (Azure AD, Google, Okta, Keycloak). Ensure zero token-based authentication bypasses.

---

## BIT-04: ASP.NET Core DI Refactor

**Category:** 09 (Massive Refactor)

**Tech Stack:**
- .NET 8 (ASP.NET Core)
- Dependency Injection Container
- Service lifetime management
- Cross-platform .NET runtime

**Required Dependencies:**
- `Microsoft.Extensions.DependencyInjection` (8.0+)
- `Microsoft.Extensions.DependencyInjection.Abstractions` (8.0+)
- `Scrutor` (4.2+)
- `Microsoft.Extensions.Logging` (8.0+)

**Prompt:**
Refactor ASP.NET Core dependency injection configuration throughout the Bitwarden server to improve testability, reduce circular dependencies, and enable cross-platform compatibility. The current DI container setup has transient/scoped/singleton misconfigurations causing memory leaks, request isolation violations, and unreliable startup on ARM-based systems. Migrate to explicit service registration patterns with factory methods for complex object graphs.

**Goal:**
Reorganize 50+ service registrations into logical modules with clear responsibility boundaries. Fix transient/scoped/singleton lifetime mismatches that cause memory leaks. Implement factory pattern for complex dependencies. Ensure service resolution time < 100ms at startup. Add dependency validation in integration tests. Validate DI behavior on .NET 8 running on Windows, Linux (x64/ARM64), and macOS.

---

## BIT-05: Docker Schema Evolution

**Category:** 05 (Dependency Evolution)

**Tech Stack:**
- .NET 8 (containerized)
- Docker & Docker Compose
- SQL Server / PostgreSQL / SQLite
- Cross-platform containers (amd64, arm64)

**Required Dependencies:**
- `Microsoft.EntityFrameworkCore` (8.0+)
- `Microsoft.EntityFrameworkCore.Migrations` (8.0+)
- Database provider (SqlServer, PostgreSQL, Sqlite)
- Docker runtime

**Prompt:**
Resolve schema evolution failures in containerized Bitwarden deployments. Docker Compose environments fail to apply EF Core migrations in the correct order, causing database initialization failures on both amd64 and ARM64 architectures. The migration system doesn't handle concurrent container startups, version mismatches between images, and cross-platform storage layer inconsistencies.

**Goal:**
Implement health checks and migration orchestration in Docker Compose to ensure sequential schema evolution. Create idempotent migrations that handle partial application states. Add architecture-specific Docker images (amd64/arm64) with verified EF Core behavior. Implement rollback mechanisms for failed migrations. Test multi-node Docker Swarm deployments with cross-platform consistency.

---

## BIT-06: .NET Runtime Mismatch

**Category:** 05 (Dependency Evolution)

**Tech Stack:**
- .NET 8 (multiple runtime versions)
- Cross-platform deployment
- Runtime configuration
- Windows/Linux/macOS hosting

**Required Dependencies:**
- .NET 8 SDK (8.0+)
- .NET 8 Runtime (8.0+)
- Global tool configurations
- Runtime configuration files

**Prompt:**
Fix .NET runtime version mismatches that prevent Bitwarden from running consistently across development, staging, and production environments. Windows servers run .NET 8.0.0, Linux containers use 8.0.1, and macOS developers have 8.0.2, causing subtle behavioral differences in cryptographic operations, file handling, and memory management. Global.json version constraints are ignored, and build artifacts don't embed runtime information.

**Goal:**
Establish unified .NET 8.0.x runtime baseline across all deployment targets. Update global.json to enforce strict version ranges. Create build artifacts that validate runtime compatibility at startup. Implement runtime telemetry to detect version mismatches in production. Test deployment scenarios: Docker (amd64/arm64), Windows Server, Azure App Service, self-hosted Linux. Create automated runtime verification in CI/CD pipeline.

---

## BIT-07: Email Character Encoding

**Category:** 02 (Data Migration)

**Tech Stack:**
- .NET 8 (ASP.NET Core)
- Email services (SMTP/SendGrid)
- Character encoding (UTF-8, ASCII)
- Cross-platform string handling

**Required Dependencies:**
- `System.Net.Mail` (or `MailKit` 4.0+)
- `System.Text.Encoding` (8.0+)
- `System.Net.Http` (8.0+)
- `MimeKit` (4.0+)

**Prompt:**
Resolve email character encoding failures in Bitwarden's user communication system. Outbound emails contain garbled characters when users have international domain names, special symbols in vault names, or non-ASCII organization titles. The email pipeline doesn't properly handle UTF-8 encoding across Windows (default Code Page 1252) and Linux (default UTF-8) systems, causing encoding mismatches in headers and body content.

**Goal:**
Standardize email encoding to UTF-8 with proper MIME headers across all platforms. Implement character encoding validation in email template rendering. Add test cases for international characters (CJK, Cyrillic, Arabic). Create cross-platform integration tests with real email services (SMTP, SendGrid). Ensure email deliverability and proper character rendering on all major email clients.

---

## BIT-08: Timezone-Sensitive TOTP

**Category:** 06 (Security Patch)

**Tech Stack:**
- .NET 8
- TOTP (Time-based One-Time Password)
- Cryptography (HMAC-SHA1)
- Timezone handling

**Required Dependencies:**
- `OtpNet` (1.3+) or `Google.Authenticator` (1.0+)
- `System.Security.Cryptography` (8.0+)
- `System.Diagnostics.Contracts` (4.3+)
- Time synchronization libraries

**Prompt:**
Fix TOTP (Time-based One-Time Password) validation failures caused by timezone and time synchronization inconsistencies. Users in certain timezones experience authentication failures because server-side time calculation doesn't account for DST transitions, server clock drift, or cross-platform time representation differences. The 30-second TOTP window is applied inconsistently across Windows, Linux, and macOS systems with different system clocks.

**Goal:**
Implement robust timezone-aware TOTP validation with UTC normalization. Add grace period handling (±30 seconds) with drift tolerance up to 60 seconds. Implement NTP time synchronization verification. Create integration tests across multiple timezones and DST transitions (US/Eastern, Europe/London, Asia/Shanghai, Australia/Sydney). Validate TOTP consistency across different authenticator apps (Google Authenticator, Microsoft Authenticator, Authy).

---

## BIT-09: Collection Authorization Sync

**Category:** 03 (Full-Stack Propagation)

**Tech Stack:**
- .NET 8 (ASP.NET Core)
- Entity Framework Core 8
- Authorization/Access Control
- Cross-platform sync

**Required Dependencies:**
- `Microsoft.AspNetCore.Authorization` (8.0+)
- `Microsoft.EntityFrameworkCore` (8.0+)
- `System.Security.Claims` (8.0+)
- `Microsoft.Extensions.Caching.StackExchangeRedis` (8.0+)

**Prompt:**
Resolve collection authorization synchronization failures that prevent proper role-based access control propagation across the Bitwarden platform. When collection permissions change (e.g., manager upgrades to admin, user removal), cached authorization tokens on clients become stale, allowing unauthorized vault access. The distributed cache isn't invalidated across multiple server instances, and mobile/desktop clients don't receive update notifications.

**Goal:**
Implement cache invalidation events that propagate across server instances via message bus. Create authorization change notifications that reach all connected clients in real-time. Implement pessimistic token expiration for sensitive operations (edit, delete collections). Add comprehensive authorization tests for cross-functional user roles. Ensure zero authorization bypass vulnerabilities across web, mobile, and desktop clients.

---

## BIT-10: Encryption Migration v1->v2

**Category:** 06 (Security Patch)

**Tech Stack:**
- .NET 8 (Cryptography)
- AES encryption algorithms
- Key derivation (PBKDF2, Argon2)
- Data migration at scale

**Required Dependencies:**
- `System.Security.Cryptography` (8.0+)
- `Bouncy Castle` (2.2+) or `NSec` (1.1+)
- `Microsoft.EntityFrameworkCore` (8.0+)
- Cryptographic libraries for Argon2

**Prompt:**
Manage encryption algorithm migration from v1 (AES-128-CBC with PBKDF2-SHA256) to v2 (AES-256-GCM with Argon2) in Bitwarden's vault encryption system. The migration must handle millions of encrypted items without downtime, maintain backward compatibility during transition, and ensure all data is re-encrypted within SLA. Partial migrations cause decryption failures, and the migration process doesn't handle user-initiated password changes during the transition period.

**Goal:**
Design zero-downtime encryption migration strategy with dual-read capability for both v1 and v2 encrypted data. Implement background job system for batch re-encryption of historical items. Create transparent encryption version detection that handles mixed-version vaults. Build comprehensive test suite for encryption consistency across v1↔v2 conversions. Validate performance impact of AES-256-GCM vs AES-128-CBC. Ensure cryptographic strength meets NIST SP 800-38D standards.
