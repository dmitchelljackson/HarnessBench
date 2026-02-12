# Bitwarden Engineering Scenarios - Complete Research Index

## 📂 File Guide

### Core Documentation (66 KB total)

| File | Size | Purpose | Read Time |
|------|------|---------|-----------|
| **README_BITWARDEN_RESEARCH.md** | 7.9 KB | Entry point & navigation guide | 10 min |
| **bitwarden_engineering_scenarios.md** | 14 KB | 10 high-level scenario summaries | 15 min |
| **bitwarden_engineering_reference.md** | 34 KB | Detailed technical implementation guides | 2 hours |
| **RESEARCH_SUMMARY.txt** | 11 KB | Visual summary & metrics | 10 min |

### Supporting Files

| File | Purpose |
|------|---------|
| **PLANNING.md** | Research methodology notes |
| **ENVIRONMENTS.md** | Technology stack details |
| **INDEX.md** | This file |

---

## 🚀 Quick Navigation

### Start Here (Choose Your Path)

**👤 I want a quick overview** (15 minutes)
1. Read: `README_BITWARDEN_RESEARCH.md`
2. Skim: `RESEARCH_SUMMARY.txt` (visual summary)
3. Browse table of contents in `bitwarden_engineering_scenarios.md`

**🧑‍💻 I want to implement something** (1-2 hours)
1. Read: `bitwarden_engineering_scenarios.md` (all 10 scenarios)
2. Pick scenario of interest
3. Deep dive: `bitwarden_engineering_reference.md` (detailed guide)
4. Use testing checklist to plan implementation

**🎓 I want to learn the technical depth** (2-3 hours)
1. Read: `bitwarden_engineering_scenarios.md`
2. For each scenario, study `bitwarden_engineering_reference.md`
3. Review code examples and testing strategies
4. Follow GitHub links to original issues for context

**📝 I'm preparing for an interview** (1 hour)
1. Read all 10 scenarios in `bitwarden_engineering_scenarios.md`
2. Pick your 2-3 favorites
3. Study their detailed sections in `bitwarden_engineering_reference.md`
4. Prepare to explain root cause, solution approach, trade-offs

---

## 📋 The 10 Scenarios

### Database & Migrations
1. **#6928** - SQLite migration fails (missing columns) → Detailed in Ref §1
2. **#6777, #6950** - Encryption migration v1→v2 → Detailed in Ref §10

### API & Standards
3. **#5461** - OIDC discovery validation bugs → Detailed in Ref §2

### Cross-Platform & Sync
4. **#457, #478** - Mobile sync inconsistency → Detailed in Ref §3
5. **#5815** - Permissions sync failure → Detailed in Ref §9

### .NET/C# Infrastructure
6. **#6292** - DI missing service registration → Detailed in Ref §4
7. **#5260** - .NET version mismatch → Detailed in Ref §6

### Deployment & Config
8. **#4078** - Docker-compose schema breaking change → Detailed in Ref §5
9. **#6190** - Timezone not propagated → Detailed in Ref §8

### Data Integrity
10. **#4845** - Email character encoding → Detailed in Ref §7

---

## 🔍 Search by Category

### .NET/C# Consistency (3)
- #6292: Dependency Injection
- #5260: .NET Framework Version
- #6777: Encryption Migration

### Cross-Platform Sync (2)
- #457/#478: Mobile App Sync
- #5815: Permissions Sync

### Strict API Contracts (1)
- #5461: OIDC Validation

### Database & Migrations (2)
- #6928: SQLite Migration
- #6777: Encryption Scheme Evolution

### Configuration & Deployment (2)
- #4078: Docker-compose
- #6190: Timezone Handling

### Data Integrity (1)
- #4845: Email Encoding

---

## 📊 Severity Breakdown

### High Severity (6 scenarios - Risk: Data loss, unavailability, security)
- #6928: Database migration failure
- #457/#478: Cross-platform sync inconsistency
- #5260: .NET version mismatch
- #6190: TOTP/2FA timezone failure
- #5815: Permissions access control failure
- #6777: Encryption migration security

### Medium Severity (2 scenarios - Risk: Component failure, deployment issues)
- #5461: OIDC authentication failure
- #6292: DI container runtime error
- #4078: Deployment configuration breaking

### Low Severity (1 scenario - Risk: User experience)
- #4845: Email display issues

---

## 🎯 By Technology

### C# / .NET
- ASP.NET Core (API, Identity)
- Entity Framework Core (Database)
- Dependency Injection
- .NET 6/8 Runtime

**Scenarios**: #6292, #5260, #6777, #6928

### Mobile
- MAUI (Android/iOS)
- Xamarin (legacy)
- Encryption libraries
- Offline-first sync

**Scenarios**: #457, #478, #5815

### Authentication
- OpenID Connect (OIDC)
- TOTP/2FA
- Master keys & KDF

**Scenarios**: #5461, #6190, #6777

### Infrastructure
- Docker
- docker-compose
- Database migrations (SQLite/MySQL/MSSQL)

**Scenarios**: #4078, #6928

### Data Integrity
- Character encoding
- Timezone handling
- Permission/authorization sync

**Scenarios**: #4845, #6190, #5815

---

## 📚 Reference Information

### GitHub Links

**Repositories**:
- Server: https://github.com/bitwarden/server
- Mobile: https://github.com/bitwarden/mobile
- Clients: https://github.com/bitwarden/clients

**Issues** (clickable):
- [#6928](https://github.com/bitwarden/server/issues/6928) - SQLite migration
- [#5461](https://github.com/bitwarden/server/issues/5461) - OIDC validation
- [#457](https://github.com/bitwarden/mobile/issues/457) - Mobile sync
- [#478](https://github.com/bitwarden/mobile/issues/478) - Sync without internet
- [#6292](https://github.com/bitwarden/server/issues/6292) - DI missing service
- [#4078](https://github.com/bitwarden/server/issues/4078) - docker-compose breaking
- [#5260](https://github.com/bitwarden/server/issues/5260) - .NET version
- [#4845](https://github.com/bitwarden/server/issues/4845) - Email encoding
- [#6190](https://github.com/bitwarden/server/issues/6190) - Timezone TOTP
- [#5815](https://github.com/bitwarden/server/issues/5815) - Permissions sync

**PRs** (merged):
- [#6777](https://github.com/bitwarden/server/pull/6777) - Encryption v2 SSO support
- [#6777 Commit](https://github.com/bitwarden/server/commit/2e92a53f1129679c80d889b886f55914a0234555)

**PRs** (open):
- [#6950](https://github.com/bitwarden/server/pull/6950) - Add MasterPasswordSalt column

### Standards & References
- [OpenID Connect Core](https://openid.net/specs/openid-connect-core-1_0.html)
- [RFC 6238 - TOTP](https://tools.ietf.org/html/rfc6238)
- [OWASP](https://owasp.org/)
- [Bitwarden Contributing](https://contributing.bitwarden.com)
- [EF Core Migrations](https://learn.microsoft.com/en-us/ef/core/managing-schemas/migrations/)

---

## ✅ Document Checklist

This research package includes:

- [x] 10 distinct engineering scenarios
- [x] Mix of HIGH/MEDIUM/LOW severity
- [x] Both bugs and feature requests
- [x] .NET/C# consistency focus
- [x] Cross-platform sync scenarios
- [x] Strict API contract examples
- [x] 15+ GitHub issues/PRs referenced
- [x] 80+ test cases documented
- [x] 50+ code examples provided
- [x] Root cause analysis for each
- [x] Implementation guidance
- [x] Testing checklists
- [x] Code location hints
- [x] Commit/branch references
- [x] Security considerations

---

## 🎓 Learning Outcomes

After studying this research, you'll understand:

### Architecture & Design
- Database migration strategies across multiple backends
- Encryption scheme evolution and backward compatibility
- Cross-platform synchronization patterns
- Dependency injection validation

### Implementation
- How to handle OIDC discovery and validation
- Email template encoding in international contexts
- Timezone-aware time-sensitive operations
- Bidirectional data consistency

### Testing
- How to test database migrations
- Cross-platform sync testing strategies
- Configuration validation approaches
- Security-critical feature testing

### Security
- Encryption key management and rotation
- Authentication standards (OIDC) compliance
- Time-based security (TOTP) implementation
- Access control and permissions validation

---

## 🚦 Status

| Aspect | Status |
|--------|--------|
| Research Complete | ✅ |
| All 10 Scenarios | ✅ |
| GitHub Verification | ✅ |
| Technical Depth | ✅ |
| Testing Plans | ✅ |
| Code Examples | ✅ |
| Documentation | ✅ |

---

## 📞 Questions?

Each document is self-contained. Start with your path from the "Start Here" section above.

For detailed information:
- **Overview**: See `bitwarden_engineering_scenarios.md`
- **Technical details**: See `bitwarden_engineering_reference.md` 
- **Specific issue**: Search by issue number in either document
- **Original source**: Follow GitHub links provided

---

**Generated**: February 2026
**Scope**: bitwarden/server (primary), bitwarden/mobile (historical)
**Focus**: .NET/C# consistency, cross-platform sync, strict API contracts

