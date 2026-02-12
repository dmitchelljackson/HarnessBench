# Bitwarden Engineering Scenarios - Complete Research Package

This directory contains comprehensive research on 10 significant engineering scenarios from the Bitwarden password manager project (`bitwarden/server` and `bitwarden/mobile` repositories).

## 📋 Files Included

### 1. **bitwarden_engineering_scenarios.md** (14 KB)
High-level overview of all 10 scenarios with:
- Category classification
- Summary/prompt ideas for coding challenges
- Target branch/commit information
- Summary table with severity assessment

**Best for**: Getting a quick overview, understanding scope, identifying patterns

---

### 2. **bitwarden_engineering_reference.md** (45 KB)
Deep technical reference with implementation guides for each scenario:
- Detailed problem statements
- Root cause analysis
- Technical implementation challenges
- Code location hints
- Testing checklists
- Code examples in C#/.NET
- References to specific GitHub issues and PRs

**Best for**: Implementation, understanding technical depth, building test plans

---

## 🎯 The 10 Scenarios

| # | Category | Issue | Severity | Key Technologies |
|---|----------|-------|----------|-------------------|
| 1 | DB Migrations | #6928 | HIGH | EF Core, SQLite/MySQL/MSSQL |
| 2 | API Contracts | #5461 | MEDIUM | OIDC, Identity Service |
| 3 | Cross-Platform Sync | #457, #478 | HIGH | MAUI, Xamarin, Encryption |
| 4 | .NET DI & Framework | #6292 | MEDIUM | ASP.NET Core, Feature Flags |
| 5 | Deployment Config | #4078 | MEDIUM | Docker, docker-compose |
| 6 | .NET Versions | #5260 | HIGH | .NET 6/8 Runtime |
| 7 | Email Encoding | #4845 | LOW | SMTP, Internationalization |
| 8 | Timezone State | #6190 | HIGH | TOTP, Time Handling |
| 9 | Permissions Sync | #5815 | HIGH | Authorization, Sync |
| 10 | Encryption Migration | #6777, #6950 | HIGH | KDF, Master Keys |

---

## 🔍 Key Engineering Patterns Identified

### 1. **Silent Failures**
- Database migrations fail without blocking startup
- Permissions sync shows success UI but doesn't persist
- Encryption migrations don't validate success

**Solution**: Fail-fast validation, atomic operations, clear error messages

### 2. **Cross-Platform Complexity**
- Mobile (MAUI/Xamarin) and web vault must stay synchronized
- Different encryption libraries on iOS vs Android
- Offline-first sync creates race conditions

**Solution**: Deterministic merge strategies, version vectors, conflict detection

### 3. **Configuration Brittleness**
- Docker, .NET versions, timezones
- Environment variables don't always propagate
- Release notes don't specify requirements

**Solution**: Startup validation, migration guidance, dependency checking

### 4. **Data Consistency**
- Encryption schemes evolve (v1 → v2)
- Master keys rotate
- Backward compatibility critical for self-hosted

**Solution**: Dual-path support, transparent fallbacks, schema migrations

### 5. **API Standards**
- OIDC is complex with many optional fields
- Response validation is security-critical
- Interoperability requires strict validation

**Solution**: Standards-compliant parsing, discovery validation, clear error messages

---

## 🛠️ Technology Stack

**Languages**:
- C# (.NET 6/8)
- TypeScript/JavaScript
- Bash

**Frameworks & Libraries**:
- ASP.NET Core (API, Identity)
- Entity Framework Core (Data)
- MAUI/Xamarin (Mobile)
- IdentityServer4 (Auth)

**Databases**:
- SQLite (Lite deployment)
- MySQL/MariaDB (Standard)
- MSSQL (Enterprise)

**Infrastructure**:
- Docker
- docker-compose
- Kubernetes (mentioned)

---

## 📊 Research Methodology

### Data Collection
✓ GitHub Issues: Searched 20+ recent issues in bitwarden/server
✓ Pull Requests: Analyzed merged and open PRs with commit history
✓ Community: Forums, Reddit, community discussions about failures
✓ Documentation: Bitwarden contributing docs and architecture decisions
✓ Commit History: Tracked specific commits for version identification

### Validation
✓ All issues verified in official Bitwarden repositories
✓ Commits linked to GitHub merge history
✓ Cross-referenced with community reports
✓ Verified with documentation

---

## 💡 How to Use This Research

### For Coding Interview Prep
Use the summary document to understand problems quickly. Reference the detailed guide for technical depth when discussing solutions.

### For Implementation Planning
Use the testing checklists and code locations to plan work. Reference the related GitHub issues for additional context.

### For Learning .NET Patterns
Study the C# code examples to learn:
- Dependency injection best practices
- Database migration strategies
- Encryption handling
- Async/await patterns
- Configuration management

### For Security Education
Understand real-world challenges in:
- Encryption scheme migration
- OIDC standards compliance
- Time-sensitive security (TOTP)
- Data integrity validation

---

## 🔗 GitHub Links

**Main Repositories**:
- Bitwarden Server: https://github.com/bitwarden/server
- Bitwarden Mobile: https://github.com/bitwarden/mobile (retired)
- Bitwarden Clients: https://github.com/bitwarden/clients

**Key Issues**:
1. #6928: SQLite migration
2. #5461: OIDC validation
3. #457, #478: Mobile sync
4. #6292: DI missing service
5. #4078: Docker-compose
6. #5260: .NET version
7. #4845: Email encoding
8. #6190: Timezone TOTP
9. #5815: Permissions sync
10. #6777, #6950: Encryption migration

---

## 📚 Additional Resources

### Official Documentation
- [Bitwarden Contributing Guide](https://contributing.bitwarden.com)
- [Architecture Decision Records](https://contributing.bitwarden.com/architecture/adr/)
- [Bitwarden Security Whitepaper](https://bitwarden.com/help/bitwarden-security-white-paper/)

### Standards Referenced
- [OpenID Connect Core 1.0](https://openid.net/specs/openid-connect-core-1_0.html)
- [RFC 6238 - TOTP](https://tools.ietf.org/html/rfc6238)
- [OWASP Best Practices](https://owasp.org/)

### .NET References
- [Entity Framework Core Migrations](https://learn.microsoft.com/en-us/ef/core/managing-schemas/migrations/)
- [ASP.NET Core Dependency Injection](https://learn.microsoft.com/en-us/aspnet/core/fundamentals/dependency-injection)
- [Cryptography in .NET](https://learn.microsoft.com/en-us/dotnet/standard/security/cryptography-model)

---

## ✅ Quick Start

1. **Start here**: Read `bitwarden_engineering_scenarios.md` (5-10 min)
2. **Go deeper**: Pick a scenario from `bitwarden_engineering_reference.md` (20-30 min per scenario)
3. **Implement**: Use testing checklist to plan implementation
4. **Validate**: Check GitHub issues for related discussions/PRs

---

## 📝 Document Statistics

| Document | Size | Scenarios | Issues Covered |
|----------|------|-----------|----------------|
| engineering_scenarios.md | 14 KB | 10 | 15 GitHub issues |
| engineering_reference.md | 45 KB | 10 | 15 GitHub issues + PRs |
| **Total** | **59 KB** | **10** | **20+ sources** |

---

## 🎓 Learning Outcomes

After reviewing this research, you should understand:

- [x] How database migrations work across multiple backends
- [x] OIDC authentication standards and common pitfalls
- [x] Cross-platform sync challenges in mobile apps
- [x] .NET Core dependency injection patterns
- [x] Docker container configuration management
- [x] Encryption scheme migration strategies
- [x] Timezone handling in security-sensitive code
- [x] Email encoding and internationalization
- [x] Authorization and access control patterns
- [x] How to identify and fix silent failures in systems

---

## 🤝 Contributing

Found an error or have additional context? The research is based on:
- Official GitHub repositories (bitwarden/server, bitwarden/mobile)
- Public issue discussions
- Merged and open pull requests
- Community forum discussions

Updates welcome via:
- GitHub issues on Bitwarden repositories
- Community forum discussions
- Bitwarden Contributing documentation

---

Generated: February 2026
Research scope: bitwarden/server (primary) and bitwarden/mobile (historical reference)
Focus: .NET/C# consistency, cross-platform sync, strict API contracts

