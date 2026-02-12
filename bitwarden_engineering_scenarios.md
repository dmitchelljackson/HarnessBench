# Bitwarden Engineering Scenarios Research
## Significant Bugs, Migrations, and Feature Requests

Based on research of `bitwarden/server` and `bitwarden/mobile` repositories, this document identifies 8 significant engineering scenarios across key architectural categories.

---

## Scenario 1: Database Migration State Consistency

**Category:** Database Schema & Migrations

**Summary/Prompt Idea:**
"SQLite migration fails when upgrading Bitwarden Lite to v2026.1.0 - missing columns (UseDisableSmAdsForUsers, UsePhishingBlocker, UseRiskInsights) cause Organization operations to fail. ValidateOrganizationsJob runs repeatedly, preventing vault item operations. Design a robust migration strategy that validates all expected columns exist before dependent jobs execute, and implement a recovery mechanism for partially-migrated databases."

**Why It Matters:**
- EntityFrameworkCore migrations across SQLite, MySQL/MariaDB, and MSSQL have different constraint handling
- Silent migration failures leave databases in inconsistent states
- Cross-database migration consistency is crucial for self-hosted deployments
- Migration code affects backward compatibility with older database versions

**Target Branch/Commit:**
- Issue: https://github.com/bitwarden/server/issues/6928
- Related: Issue #2744 (previous similar migration failure)
- Migration context likely in: `src/Infrastructure/EntityFramework/Repositories/DatabaseContext.cs`
- Jobs affected: `ValidateOrganizationsJob`

---

## Scenario 2: API Contract & OpenID Connect Validation

**Category:** Strict API Contracts & Standards Compliance

**Summary/Prompt Idea:**
"OpenID Connect response_mode handling has two bugs: (1) Bitwarden doesn't read the IdP's optional discovery field `response_modes_supported`, defaulting to unsupported `form_post` instead of spec-compliant `query`. (2) No validation that the actual response matches the requested response_mode. Design a standards-compliant OIDC client that validates server discovery responses and handles mismatches gracefully, with configuration overrides for strict IdPs."

**Why It Matters:**
- OIDC is a complex federated auth standard with many optional/required fields
- Strict validation is critical for security-sensitive SSO flows
- Discovery document parsing affects interoperability across IdP implementations
- Response mode mismatch can silently fail or accept invalid auth responses

**Target Branch/Commit:**
- Issue: https://github.com/bitwarden/server/issues/5461
- Components: Identity Service, OIDC middleware
- File likely: `src/Identity/IdentityServer/Quickstart/Account/LoginController.cs`

---

## Scenario 3: Cross-Platform Encryption & Sync State Desynchronization

**Category:** Cross-Platform Data Synchronization

**Summary/Prompt Idea:**
"Mobile app (MAUI/Xamarin) and web vault experience inconsistent sync states during multi-device operations. Vault items appear out of sync on iOS vs Android despite successful server sync acknowledgment. Design a sync state machine that detects conflicts, implements a deterministic merge strategy (last-write-wins vs. version vectors), and communicates desync states clearly to users. Handle encryption key rotation during active sync."

**Why It Matters:**
- Mobile platforms (iOS/Android) use different encryption libraries
- Offline-first sync creates race conditions with timestamp-based conflict resolution
- Multi-platform user base can experience data loss if merge strategy is wrong
- Cache invalidation on key rotation must be atomic across platforms

**Target Branch/Commit:**
- Related Issues: https://github.com/bitwarden/mobile/issues/457, #478
- Community reports: Vault not syncing across devices, sync failures on Android
- Mobile app repo: https://github.com/bitwarden/mobile (retired, but historical reference)
- State management likely in sync service (`SyncService.cs` in mobile codebase)

---

## Scenario 4: .NET Dependency Injection & Missing Service Registration

**Category:** .NET/C# Consistency & Framework Patterns

**Summary/Prompt Idea:**
"OSS flag build fails at runtime: 'Unable to resolve service IBusinessUnitConverter while activating OrganizationBillingController'. Conditional dependency injection (DI) registration is missing for billing services when OSS flag is enabled. Design a DI registration pattern that validates all controllers have their dependencies registered, fails fast during startup (not runtime), and supports feature flag-based service registration without breaking existing code paths."

**Why It Matters:**
- ASP.NET Core DI is validation-light; missing registrations only fail at controller activation
- Feature flags often toggle features conditionally, breaking DI assumptions
- Multiple entry points (API, Identity, Admin services) have separate DI containers
- Large codebase needs DI validation to prevent production failures

**Target Branch/Commit:**
- Issue: https://github.com/bitwarden/server/issues/6292
- Related PR: #6278 (OSS flag fix)
- Startup configuration: `src/Api/Startup.cs` or `Program.cs`
- DI registration: `src/Infrastructure/DependencyInjection.cs`

---

## Scenario 5: Docker Compose Schema Evolution & Breaking Changes

**Category:** Deployment & Configuration Compatibility

**Summary/Prompt Idea:**
"Update from v2024.4.1 to v2024.4.2 breaks docker-compose.yml with 'Unsupported config option' errors (random service/network config failures). Generated compose files add new services without proper schema versioning, causing old docker-compose (v1.24.1) to reject the file. Design a compose file generator that maintains backward compatibility, validates minimum docker-compose version, and provides migration guidance when format changes occur."

**Why It Matters:**
- Self-hosted deployments pin docker-compose versions; can't upgrade tooling easily
- Bitwarden generates compose files; breaking format is a breaking change for users
- Service/network ordering in YAML can cause parsing differences across versions
- Release notes don't always mention docker-compose version requirements

**Target Branch/Commit:**
- Issue: https://github.com/bitwarden/server/issues/4078 (CLOSED - docker-compose.yml validation issue)
- Related: Issue #4067 (config version mismatch)
- Setup tooling: `https://github.com/bitwarden/server/tree/master/src/Setup`
- Docker-compose template likely in setup scripts

---

## Scenario 6: .NET Framework Version Mismatch & Runtime Environment

**Category:** .NET/C# Consistency

**Summary/Prompt Idea:**
"Upgrade to v2024.12.1 fails with '.NET 6.0.0 required but only 8.0.1 available' error, causing 502 Bad Gateway in web vault. Docker image contains wrong .NET runtime version or missing dependencies. Design a .NET version management strategy that pins compatible runtimes in Docker images, validates runtime compatibility at container startup, and provides clear error messages when version mismatches occur."

**Why It Matters:**
- .NET version compatibility is strict; wrong version breaks entire service
- Docker image building and runtime validation are critical for self-hosted users
- Version pinning needs balancing (security updates vs. compatibility)
- Build/release pipeline must test image startup before release

**Target Branch/Commit:**
- Issue: https://github.com/bitwarden/server/issues/5260
- Docker images: `bitwarden/admin:2024.12.1` (affected)
- Dockerfile likely specifies base image: `FROM mcr.microsoft.com/dotnet/aspnet:6.0`
- Entrypoint validation: `docker/entrypoint.sh` or similar

---

## Scenario 7: Email Character Encoding & Internationalization

**Category:** Data Integrity & Encoding Consistency

**Summary/Prompt Idea:**
"Emergency access invitation emails display special characters incorrectly: 'Stephan Windmüller' renders as 'Stephan Windm&#252;ller' (HTML entity encoding leaks to plaintext email). Design an email template system that handles encoding correctly across plain text and HTML variants, respects user locale settings, and validates encoding round-trips during testing."

**Why It Matters:**
- Email encoding (UTF-8 vs. HTML entities) can silently fail in templates
- Internationalization affects user names, organization names, etc.
- Email clients render HTML entities differently (some as entities, some as chars)
- Template systems need testing for non-ASCII character encoding

**Target Branch/Commit:**
- Issue: https://github.com/bitwarden/server/issues/4845
- Email service likely in: `src/Core/Mail/` or `src/Infrastructure/Mail/`
- Template files: `src/Core/Mail/Templates/` (if templated)
- Affected flow: Emergency Access invitation emails

---

## Scenario 8: Timezone-Sensitive TOTP/2FA State Management

**Category:** Cross-Platform State Management & Time-Sensitive Operations

**Summary/Prompt Idea:**
"Setting TZ=Europe/Amsterdam environment variable doesn't propagate to .NET application running inside container; system clock remains UTC. Time-based OTP (TOTP) generators fail because server-side time validation diverges from client-side TOTP generation. Design a timezone-aware configuration system that ensures consistent time references across host and container, validates time drift during startup, and provides diagnostics for timezone mismatches."

**Why It Matters:**
- TOTP validation has narrow ±30-second window; timezone errors break 2FA
- Environment variables don't always propagate to .NET timezone settings
- Container time is often inherited from host; ENV overrides may be ignored
- Time sync issues affect security-sensitive features (2FA, session timing)

**Target Branch/Commit:**
- Issue: https://github.com/bitwarden/server/issues/6190
- Related: Issue #2480 (root cause tracking)
- TOTP validation: `src/Core/Services/` (TwoFactorService or similar)
- Timezone handling: `.NET CultureInfo` and `TimeZoneInfo` usage
- Docker: Check entrypoint and `Program.cs` for `TimeZoneInfo.FindSystemTimeZoneById()`

---

## Scenario 9: Collection Permissions & Organization Access Control Sync

**Category:** Cross-Platform Authorization & Sync Logic

**Summary/Prompt Idea:**
"Feature regression in v2023.5.0: Users successfully saved to Collection access control UI, but permission changes don't persist to database. Groups can be assigned but individual users can't. Design a bidirectional sync for organization collection permissions that validates ACL changes atomically, handles concurrent updates from web and mobile clients, and provides audit trails for failed permission operations."

**Why It Matters:**
- Organization feature uses nested entities (User → Organization → Collection)
- Web and mobile clients both modify permissions; sync must be consistent
- UI success feedback (green popup) but silent DB failure causes data loss
- Access control changes are security-critical and need audit trails

**Target Branch/Commit:**
- Issue: https://github.com/bitwarden/server/issues/5815
- Affected version: v2023.5.0 and later
- Collection service: `src/Core/Services/CollectionService.cs`
- Permissions model: `src/Core/Models/Table/Collection.cs`
- Database context: `src/Infrastructure/EntityFramework/Repositories/CollectionRepository.cs`

---

## Scenario 10: Account Encryption Migration (v1 → v2) with Master Password Salt

**Category:** Data Migration & Encryption Scheme Evolution

**Summary/Prompt Idea:**
"Add MasterPasswordSalt column to User table to support v2 account encryption scheme. JIT (Just-In-Time) master password registration for SSO users needs separate code path from existing v1 logic. Design a backward-compatible encryption migration that (1) adds new columns without downtime, (2) separates v1 and v2 initialization paths (SetInitialMasterPasswordCommandV1 vs. V2), (3) handles users with TDE (token derviation encryption) already initialized, and (4) provides transparent fallback to v1 if v2 decryption fails."

**Why It Matters:**
- Encryption scheme changes affect password derivation (KDF iterations, algorithms)
- Master key rotation and salt changes are critical for security
- JIT SSO users bypass normal registration; need different crypto initialization
- TDE users already have encryption keys; MP setting doesn't reinitialize them
- Silent encryption migration failures compromise password security

**Target Branch/Commit:**
- PR: https://github.com/bitwarden/server/pull/6777 (merged) - "[PM-27281] Support v2 account encryption on JIT master password signups"
- Merged commit: `2e92a53f1129679c80d889b886f55914a0234555`
- Related PR: #6950 "[PM-21925] Add MasterPasswordSalt Column to User Table" (OPEN)
- Code: `SetInitialMasterPasswordCommandV1` vs. new V2 logic
- Schema changes: `src/Infrastructure/EntityFramework/Migrations/`
- User encryption model: `src/Core/Models/Data/UserEncryptionKeys.cs`

---

## Summary Table

| # | Category | Issue/PR | Severity | Technologies |
|---|----------|----------|----------|--------------|
| 1 | DB Migrations | #6928 | High | EF Core, SQLite/MySQL/MSSQL |
| 2 | API Contracts | #5461 | Medium | OIDC, Identity Service |
| 3 | Cross-Platform Sync | #457, #478 | High | MAUI, Xamarin, encryption |
| 4 | DI & Framework | #6292 | Medium | ASP.NET Core, DI, feature flags |
| 5 | Deployment Config | #4078 | Medium | Docker, docker-compose |
| 6 | .NET Versions | #5260 | High | .NET 6/8 runtime, Docker |
| 7 | Email Encoding | #4845 | Low | SMTP, internationalization |
| 8 | Timezone State | #6190 | High | TOTP, timezone handling |
| 9 | Permissions Sync | #5815 | High | Authorization, sync logic |
| 10 | Encryption Migration | #6777 (merged), #6950 | High | KDF, master key, account encryption |

---

## Research Sources

- **Bitwarden Server Issues**: https://github.com/bitwarden/server/issues
- **Bitwarden Mobile Issues**: https://github.com/bitwarden/mobile/issues
- **Recent PRs (merged)**: #6777 (v2 encryption), #6953 (key protection)
- **Community Forums**: Self-hosted deployment issues, sync failures, permission bugs
- **Bitwarden Documentation**: https://contributing.bitwarden.com (architecture decisions)

