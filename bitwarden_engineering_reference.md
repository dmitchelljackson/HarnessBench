# Bitwarden Engineering Scenarios - Technical Reference
## Detailed Implementation Guides for 10 Significant Issues

---

## SCENARIO 1: Database Migration State Consistency
**Issue #6928** | **Status:** OPEN | **Severity:** HIGH

### Problem Statement
SQLite migration fails when upgrading Bitwarden Lite from pre-v2026.1.0 to v2026.1.0. The upgrade introduces three new columns to the Organization table, but they're not added during the database migration process. The ValidateOrganizationsJob then fails repeatedly, blocking all vault operations.

```
Microsoft.Data.Sqlite.SqliteException: SQLite Error 1: 'no such column: o.UseDisableSmAdsForUsers'
```

### Root Cause Analysis
- **EF Core migrations**: Each database provider (SQLite, MySQL, MSSQL) handles schema changes differently
- **Constraint handling**: SQLite has limited ALTER TABLE support; migrations must work within those constraints
- **Silent failures**: Job failures don't prevent container startup, only discovered when users access vault
- **Related history**: Issue #2744 had similar migration failure previously

### Technical Implementation Challenge
1. **Detection**: How to detect migration failures without executing every job?
   - Option A: Query information_schema at startup
   - Option B: Run migration validation before dependent jobs
   - Option C: Wrap schema-dependent operations in try-catch with fallback

2. **Recovery**: Partially-migrated databases need recovery path
   - Rollback migration state
   - Provide user-facing error with migration status
   - Allow manual column addition (for self-hosted users)

3. **Prevention**: Multi-database consistency
   - Unit tests must run against all three database backends
   - Migration scripts must be tested on real schemas
   - Pre-release validation of column presence

### Code Locations
- **Migration definition**: `src/Infrastructure/EntityFramework/Migrations/*.cs`
- **Database context**: `src/Infrastructure/EntityFramework/Repositories/DatabaseContext.cs`
- **Job affected**: `src/Core/Jobs/ValidateOrganizationsJob.cs`
- **Schema validation**: Add to `src/Infrastructure/Startup/ServiceCollectionExtensions.cs`

### Testing Checklist
- [ ] Test migration: v2024.12.x → v2026.1.0 on SQLite
- [ ] Test migration: v2024.12.x → v2026.1.0 on MySQL/MariaDB
- [ ] Test migration: v2024.12.x → v2026.1.0 on MSSQL
- [ ] Test with pre-existing data in Organization table
- [ ] Test rollback scenario (v2026.1.0 → v2024.12.x)
- [ ] Verify ValidateOrganizationsJob succeeds post-migration
- [ ] Verify vault operations work (create/read/update items)

---

## SCENARIO 2: API Contract & OpenID Connect Validation
**Issue #5461** | **Status:** OPEN | **Severity:** MEDIUM

### Problem Statement
Two critical OIDC implementation bugs prevent login with strict IdPs:

1. **Discovery ignorance**: Bitwarden doesn't read `response_modes_supported` from IdP discovery document, defaulting to `form_post` which the IdP explicitly rejects
2. **No response validation**: No check that the actual response matches the requested response_mode

### OIDC Specification Details
Per [OpenID Connect Discovery](https://openid.net/specs/openid-connect-discovery-1_0.html):
```
response_modes_supported: OPTIONAL
  Default: ["query", "fragment"]
  If omitted, supports default modes
  If specified, MUST validate server supports requested mode
```

### Technical Implementation Challenge
1. **Discovery parsing**: Read and validate response_modes_supported
   ```csharp
   var discoveryDocument = await _httpClient.GetDiscoveryDocument(issuerUrl);
   var supportedModes = discoveryDocument.AdditionalParameters
       .GetValueOrDefault("response_modes_supported") as JArray;
   ```

2. **Response mode selection**: Choose mode based on discovery
   ```csharp
   var requestedMode = supportedModes?.Contains("form_post") ?? false 
       ? "form_post" 
       : "query";  // Default per spec
   ```

3. **Response validation**: Verify mode matches
   ```csharp
   if (actualResponseMode != requestedResponseMode)
       throw new InvalidOperationException(
           $"IdP returned {actualResponseMode} but we requested {requestedResponseMode}");
   ```

### Code Locations
- **OIDC client**: `src/Identity/IdentityServer/Quickstart/Account/LoginController.cs`
- **Discovery handler**: `src/Identity/IdentityServer/Configuration/*.cs`
- **Response processing**: `src/Identity/IdentityServer/Quickstart/Account/ExternalController.cs`
- **Configuration**: `src/Identity/IdentityServer/Startup.cs` or `Program.cs`

### Testing Checklist
- [ ] Test with IdP that supports form_post
- [ ] Test with IdP that only supports query
- [ ] Test discovery document parsing (verify response_modes_supported read)
- [ ] Test response mode selection logic
- [ ] Test response validation (mismatch detection)
- [ ] Test with missing response_modes_supported (use defaults)
- [ ] Test with Kanidm (the failing IdP mentioned in issue)
- [ ] Security: Prevent response_mode swapping in proxy

---

## SCENARIO 3: Cross-Platform Encryption & Sync State Desynchronization
**Issues #457, #478** | **Status:** OPEN | **Severity:** HIGH

### Problem Statement
Mobile clients (iOS and Android via MAUI/Xamarin) experience sync inconsistencies:
- Vault items appear synced on one platform but not another
- Server acknowledges sync but clients show stale data
- Encryption keys may diverge between platforms
- Offline-first mode creates race conditions

### Root Causes
1. **Timestamp-based conflict resolution**: Last-write-wins is not deterministic across platforms with time skew
2. **Encryption divergence**: iOS and Android use different crypto libraries (possibly different padding/encoding)
3. **Cache invalidation**: Key rotation updates don't propagate atomically across platforms
4. **Offline sync**: Local changes may not merge correctly when client comes back online

### Technical Implementation Challenge
1. **Deterministic merge strategy**: Need version vectors or logical clocks
   ```
   Item V1: timestamp=1000, version=1, data={...}
   Item V2: timestamp=1001, version=2, data={...}
   
   Conflict: Both have local changes
   Solution: Use (version, timestamp, clientId) tuple for tie-breaking
   ```

2. **Encryption consistency**: Ensure all platforms produce same ciphertext
   ```csharp
   // Both platforms must use:
   // - Same cipher (AES-256-CBC)
   // - Same IV generation (or pre-shared)
   // - Same MAC verification
   // - Same key derivation (PBKDF2)
   ```

3. **Atomic key rotation**: Update master encryption key without mid-sync errors
   ```
   1. Request new key from server
   2. Re-encrypt local items with new key
   3. Mark all items for re-sync
   4. Confirm with server
   5. Discard old key
   ```

### Code Locations
- **Mobile sync**: `src/App/Services/SyncService.cs` (mobile codebase)
- **Conflict detection**: Would be in sync service's merge logic
- **Encryption**: Likely in `CryptoService.cs` (mobile)
- **State management**: Cross-platform state machine needed

### Testing Checklist
- [ ] Test sync: iOS ↔ Server ↔ Android
- [ ] Test offline: Make change on iOS, go offline, sync Android, come back online
- [ ] Test encryption: Same item encrypted on iOS and Android produces same bytes
- [ ] Test key rotation: Rotate master key while device is offline
- [ ] Test conflict: Same item modified on two devices simultaneously
- [ ] Test cache invalidation: Key rotation clears old encrypted items
- [ ] Test time skew: Devices with different system clocks
- [ ] Test merge strategy: Verify deterministic winner selection

---

## SCENARIO 4: .NET Dependency Injection & Missing Service Registration
**Issue #6292** | **Status:** OPEN | **Severity:** MEDIUM

### Problem Statement
When compiling with `OSS=true` flag, billing-related services aren't registered in the DI container. At runtime, when a request hits `OrganizationBillingController`, ASP.NET Core can't resolve `IBusinessUnitConverter` dependency, causing a 500 error.

```
Unable to resolve service for type 'Bit.Core.Billing.Providers.Services.IBusinessUnitConverter'
while attempting to activate 'Bit.Api.Billing.Controllers.OrganizationBillingController'.
```

### Root Cause
Feature flags conditionally register services, but they don't register all dependent services:
```csharp
if (useCommercialServices)
{
    services.AddScoped<IBusinessUnitConverter, BusinessUnitConverter>();
    // But where is IBusinessUnitService registered?
    // Where are other billing dependencies?
}
```

### Technical Implementation Challenge
1. **Startup validation**: Fail fast if DI graph is incomplete
   ```csharp
   // In Program.cs
   var provider = services.BuildServiceProvider();
   
   // Validate all controllers can be constructed
   foreach (var controller in GetAllControllers())
   {
       try
       {
           provider.GetRequiredService(controller);
       }
       catch (InvalidOperationException ex)
       {
           throw new Exception($"DI failure for {controller.Name}: {ex.Message}");
       }
   }
   ```

2. **Feature flag dependency mapping**: Document what each flag enables
   ```csharp
   // Billing feature requires:
   // - IBusinessUnitConverter
   // - IBusinessUnitService
   // - IBillingRepository
   // All must be registered or flag must disable controller
   ```

3. **Conditional controller registration**: Only expose controllers if dependencies exist
   ```csharp
   services.AddControllers(options =>
   {
       if (!settings.Premium)
       {
           options.ConventionalControllers.Remove(typeof(BillingController));
       }
   });
   ```

### Code Locations
- **DI configuration**: `src/Infrastructure/DependencyInjection.cs`
- **Billing services**: `src/Core/Billing/Providers/Services/*.cs`
- **API startup**: `src/Api/Program.cs` or `Startup.cs`
- **Feature flags**: `src/Core/Settings/*.cs`

### Testing Checklist
- [ ] Build with `OSS=true`
- [ ] Verify DI container validates at startup (fails fast, not runtime)
- [ ] Test that all controllers have resolvable dependencies
- [ ] Test with Premium flag ON (all services registered)
- [ ] Test with Premium flag OFF (billing controller disabled or services present)
- [ ] Verify controller routing (billing endpoints should 404 if disabled, not 500)
- [ ] Load test: Ensure startup validation doesn't slow container startup
- [ ] Document OSS vs Premium feature differences

---

## SCENARIO 5: Docker Compose Schema Evolution & Breaking Changes
**Issue #4078** | **Status:** CLOSED | **Severity:** MEDIUM

### Problem Statement
Update from v2024.4.1 to v2024.4.2 breaks existing `docker-compose.yml` files with "Unsupported config option" errors. The error is non-deterministic (different services fail on each run), indicating YAML parsing fragility.

```
ERROR: Unsupported config option for services: 'notifications'
ERROR: Unsupported config option for networks: 'public'
```

### Root Cause
- **Schema version mismatch**: docker-compose v1.24.1 doesn't support newer Compose spec features
- **Generated files**: Bitwarden generates compose files that may exceed v1.24's capabilities
- **YAML ordering**: Randomized service ordering in generated file causes unpredictable parse errors
- **Documentation**: Minimum docker-compose version not specified in release notes

### Technical Implementation Challenge
1. **Backward compatibility**: Generate Compose files compatible with v1.24+
   ```yaml
   # What works in 1.24
   version: '3.3'
   services: ...
   networks: ...
   
   # What breaks in 1.24
   version: '3.8'  # Too new
   services:
     api:
       networks:  # Inline network definition too new
         public:
           ipv4_address: ...
   ```

2. **Version validation**: Check installed docker-compose before update
   ```bash
   #!/bin/bash
   INSTALLED_VERSION=$(docker-compose --version | grep -oP '\d+\.\d+\.\d+')
   MIN_REQUIRED="1.25.0"
   
   if ! version_ge "$INSTALLED_VERSION" "$MIN_REQUIRED"; then
       echo "ERROR: docker-compose $MIN_REQUIRED+ required, found $INSTALLED_VERSION"
       exit 1
   fi
   ```

3. **Migration path**: Provide guidance when format breaks
   ```bash
   # Pre-update check
   docker-compose config > /tmp/old-compose.yml
   
   # Update
   ./bitwarden.sh update
   
   # Post-update validation
   if ! docker-compose config > /dev/null 2>&1; then
       echo "Compose file is incompatible with your docker-compose version"
       echo "Please upgrade docker-compose or review changes"
   fi
   ```

### Code Locations
- **Compose generator**: `src/Setup/BwSetup.ts` (TypeScript) or C# equivalent
- **Update script**: `bitwarden.sh` shell script
- **Docker files**: `docker-compose.yml` template in setup
- **Installation docs**: `README.md` or setup guide

### Testing Checklist
- [ ] Test with docker-compose v1.24.1 (mentioned failing version)
- [ ] Test with docker-compose v2.0+ (newer version)
- [ ] Test with docker compose (v2 CLI) vs docker-compose (v1 CLI)
- [ ] Generate compose file and validate with `docker-compose config`
- [ ] Test upgrade path: v2024.4.1 → v2024.4.2 compose schema change
- [ ] Verify all services defined (no missing services in generated file)
- [ ] Test with override compose files
- [ ] Document minimum docker-compose version requirement

---

## SCENARIO 6: .NET Framework Version Mismatch & Runtime Environment
**Issue #5260** | **Status:** OPEN | **Severity:** HIGH

### Problem Statement
Upgrade to v2024.12.1 fails because the Docker image's web vault component (`hbs` - HTML builder) requires .NET 6.0.0, but the image only contains .NET 8.0.1 runtime. Container fails with 502 Bad Gateway.

```
You must install or update .NET to run this application.
Framework: 'Microsoft.NETCore.App', version '6.0.0' (x64)
.NET location: /usr/share/dotnet
The following frameworks were found:
  8.0.1 at [/usr/share/dotnet/shared/Microsoft.NETCore.App]
```

### Root Cause
- **Version mismatch**: Image built with .NET 8, but contains executable compiled for .NET 6
- **Build process**: Release pipeline didn't validate all contained binaries match runtime version
- **STS (Side-by-side)**: .NET 6 and 8 can't coexist safely in same image
- **Release notes**: Version requirements not documented

### Technical Implementation Challenge
1. **Runtime selection**: Choose consistent .NET version for entire release
   ```dockerfile
   # Base image must match all compiled binaries
   FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
   
   # All binaries must be built for .NET 8
   # - bitwarden/admin (must be .NET 8)
   # - bitwarden/api (must be .NET 8)
   # - hbs (must be .NET 8)
   # - All libraries (must target .NET 8)
   ```

2. **Build validation**: Verify all binaries target same .NET version
   ```bash
   #!/bin/bash
   for dll in /app/**/*.dll; do
       TARGET_FRAMEWORK=$(dotnet --info | grep -i framework)
       if [[ ! "$TARGET_FRAMEWORK" =~ "8.0" ]]; then
           echo "ERROR: $dll not built for .NET 8"
           exit 1
       fi
   done
   ```

3. **Startup validation**: Fail fast if .NET version missing
   ```csharp
   // In Program.cs
   var runtimeVersion = System.Runtime.InteropServices.RuntimeInformation
       .FrameworkDescription;
   
   if (!runtimeVersion.Contains("8.0"))
   {
       Console.Error.WriteLine(
           $"ERROR: .NET 8.0+ required, found {runtimeVersion}");
       Environment.Exit(1);
   }
   ```

### Code Locations
- **Docker images**: Build configs for api, admin, identity, sso, web containers
- **Base image**: Dockerfile: `FROM mcr.microsoft.com/dotnet/aspnet:X.Y`
- **Build scripts**: CI/CD configuration (GitHub Actions, etc.)
- **Startup**: `Program.cs` or `Startup.cs` in each service

### Testing Checklist
- [ ] Build Docker image and verify base OS/.NET version
- [ ] Run startup validation: Check runtime version matches image
- [ ] Test with .NET 6 image (verify error message)
- [ ] Test with .NET 8 image (verify successful startup)
- [ ] Test all services in docker-compose: admin, api, identity, sso, web
- [ ] Load test: Verify no runtime issues under load
- [ ] Security: Verify .NET patches included in released image
- [ ] Document: List required .NET versions in release notes

---

## SCENARIO 7: Email Character Encoding & Internationalization
**Issue #4845** | **Status:** OPEN | **Severity:** LOW

### Problem Statement
Emergency access invitation emails display international characters incorrectly. User "Stephan Windmüller" appears as "Stephan Windm&#252;ller" (HTML entities) in plaintext emails instead of actual UTF-8 characters.

```
HTML email: "Stephan Windmüller" ✓
Plain text: "Stephan Windm&#252;ller" ✗ (should be "Stephan Windmüller")
```

### Root Cause
- **Template encoding**: Email template system escapes for HTML in both variants
- **MIME encoding**: Plaintext part should use UTF-8, not HTML entities
- **Localization**: User locale (de_DE) not respected in email generation

### Technical Implementation Challenge
1. **Template system**: Separate HTML and plaintext encoding
   ```csharp
   public class EmailTemplate
   {
       // HTML: Escape for HTML context
       public string ToHtmlEmail(string userName)
       {
           return HttpUtility.HtmlEncode(userName);
           // Result: "Stephan Windm&#252;ller" (correct for HTML)
       }
       
       // Plain text: No escaping, use UTF-8 directly
       public string ToPlainTextEmail(string userName)
       {
           return userName;  // Result: "Stephan Windmüller" (correct for plain text)
       }
   }
   ```

2. **MIME multipart**: Generate both variants correctly
   ```csharp
   var plainTextPart = new TextPart("plain")
   {
       Text = template.ToPlainTextEmail(userName),
       ContentTransferEncoding = ContentEncoding.QuotedPrintable
   };
   
   var htmlPart = new TextPart("html")
   {
       Text = template.ToHtmlEmail(userName),
       ContentTransferEncoding = ContentEncoding.QuotedPrintable
   };
   ```

3. **Character encoding**: Ensure UTF-8 throughout
   ```csharp
   var message = new MimeMessage();
   // ... headers and parts ...
   using (var stream = new MemoryStream())
   {
       message.WriteTo(FormatOptions.Default, stream);
       var bytes = stream.ToArray();
       // Ensure UTF-8 encoding
   }
   ```

### Code Locations
- **Email service**: `src/Core/Mail/` or `src/Infrastructure/Mail/`
- **Templates**: `src/Core/Mail/Templates/*.html` or template strings in code
- **Emergency access**: Code that sends invitation (search for "emergency" in services)
- **Mail sender**: SMTP configuration and message building

### Testing Checklist
- [ ] Test with user name: "Müller"
- [ ] Test with user name: "José"
- [ ] Test with user name: "北京" (Chinese)
- [ ] Test with organization name: "Société Générale"
- [ ] Verify plain text email: Special characters visible as UTF-8
- [ ] Verify HTML email: Special characters rendered correctly
- [ ] Verify both MIME parts generated correctly
- [ ] Test different locales: de_DE, es_ES, zh_CN, etc.
- [ ] Check email client rendering: Gmail, Outlook, Apple Mail

---

## SCENARIO 8: Timezone-Sensitive TOTP/2FA State Management
**Issue #6190** | **Status:** OPEN | **Severity:** HIGH

### Problem Statement
Setting `TZ=Europe/Amsterdam` in container environment doesn't propagate to .NET application. System time remains UTC. TOTP generators (Time-based One-Time Password) fail because server and client time diverge, breaking 2FA.

```
Server time: 2026-02-11 22:30:00 UTC
Client TOTP: Generated for 2026-02-11 23:30:00 CET (UTC+1)
Result: Invalid OTP (time mismatch > 30 seconds)
```

### Root Cause
- **Timezone inheritance**: Docker ENV variables don't automatically propagate to .NET timezone
- **TimeZoneInfo**: .NET uses system timezone info, which may be UTC in container
- **TOTP window**: ±30-second validation window is narrow; even 1-minute drift breaks
- **No validation**: No startup check that server and container timezones match

### Technical Implementation Challenge
1. **Read timezone configuration**: Support multiple sources
   ```csharp
   // Option 1: Environment variable
   string tzEnv = Environment.GetEnvironmentVariable("TZ");
   
   // Option 2: Configuration file
   string tzConfig = configuration["Timezone"];
   
   // Option 3: System default (fallback)
   var defaultTz = TimeZoneInfo.Local;
   
   // Validate timezone exists
   TimeZoneInfo tz;
   try
   {
       tz = TimeZoneInfo.FindSystemTimeZoneById(tzEnv ?? tzConfig ?? defaultTz.Id);
   }
   catch (TimeZoneNotFoundException)
   {
       throw new Exception($"Invalid timezone: {tzEnv ?? tzConfig}");
   }
   ```

2. **Startup validation**: Detect timezone mismatch
   ```csharp
   // In Program.cs or startup
   var configuredTz = GetConfiguredTimezone();
   var systemTz = TimeZoneInfo.Local;
   
   if (configuredTz.Id != systemTz.Id)
   {
       Console.WriteLine($"WARNING: Configured TZ={configuredTz.Id} but system is {systemTz.Id}");
       // Possible solutions:
       // 1. Use UTC only
       // 2. Sync container timezone with host
       // 3. Accept and use configured timezone
   }
   ```

3. **TOTP validation**: Use consistent timezone
   ```csharp
   // Two-factor TOTP verification
   public bool VerifyTotpCode(string code, string secret)
   {
       // Get current time in server timezone
       var tz = GetServerTimezone();
       var now = DateTime.Now; // System local time
       var serverTime = TimeZoneInfo.ConvertTime(now, tz);
       
       // TOTP allows ±30 seconds
       var totpGenerator = new TotpGenerator(secret);
       return totpGenerator.VerifyCode(code, serverTime, window: 1);
   }
   ```

### Code Locations
- **Timezone configuration**: `src/Core/Configuration/AppSettings.cs` or appsettings.json
- **TOTP service**: `src/Core/Services/TwoFactorService.cs` or `TotpService.cs`
- **Startup validation**: `Program.cs` or `Startup.cs`
- **Docker entrypoint**: `docker/entrypoint.sh` or similar

### Testing Checklist
- [ ] Test without TZ env var (system default)
- [ ] Test with TZ=Europe/Amsterdam
- [ ] Test with TZ=America/New_York
- [ ] Test with TZ=Asia/Tokyo
- [ ] Verify system reports correct timezone at startup
- [ ] Verify TOTP validation works in different timezones
- [ ] Test with system time ahead/behind configured timezone
- [ ] Security: Verify no timezone bypass of 30-second window
- [ ] Document: Timezone configuration instructions for self-hosted

---

## SCENARIO 9: Collection Permissions & Organization Access Control Sync
**Issue #5815** | **Status:** OPEN | **Severity:** HIGH

### Problem Statement
Feature regression in v2023.5.0: Attempting to add users to collection access control in the web UI shows success (green popup), but database doesn't persist the changes. Groups can be assigned, but individual users cannot.

### Root Cause
- **Silent failure**: API accepts request, returns success, but database operation fails
- **UI feedback bug**: Success toast shows despite failed operation
- **Sync inconsistency**: Web UI doesn't re-sync after failure, leaving inconsistent state
- **Access control**: Users believe they've been granted access when they haven't

### Technical Implementation Challenge
1. **Bidirectional validation**: Web AND database must agree
   ```csharp
   // API endpoint
   [HttpPost("collections/{collectionId}/users")]
   public async Task AddUserToCollection(string collectionId, UserCollectionRequest request)
   {
       // Step 1: Validate request
       if (request.UserId == null)
           throw new BadRequestException("UserId required");
       
       // Step 2: Insert into database (atomic)
       var userCollection = new CollectionUser
       {
           CollectionId = collectionId,
           UserId = request.UserId,
           Type = request.Type
       };
       
       try
       {
           await _collectionRepository.CreateUserAsync(userCollection);
           await _collectionRepository.SaveAsync();
       }
       catch (Exception ex)
       {
           // Return error, don't return 200 OK
           throw new InternalServerException($"Failed to add user: {ex.Message}");
       }
       
       // Step 3: Verify read-back
       var verification = await _collectionRepository.GetUserAsync(collectionId, request.UserId);
       if (verification == null)
           throw new InternalServerException("Verification failed: user not found after insert");
       
       return Ok(verification);
   }
   ```

2. **Concurrent update handling**: Multiple clients may modify simultaneously
   ```csharp
   // Use optimistic concurrency
   [Concurrency(ConcurrencyMode = ConcurrencyMode.Fixed)]
   public class CollectionUser
   {
       public string Id { get; set; }
       public string CollectionId { get; set; }
       public string UserId { get; set; }
       [Timestamp]
       public byte[] RowVersion { get; set; }  // EF Core detects conflicts
   }
   
   // In service
   try
   {
       await _db.SaveChangesAsync();
   }
   catch (DbUpdateConcurrencyException ex)
   {
       // Another client modified this entity
       // Retry or return conflict error
       return Conflict("Permission was modified by another user");
   }
   ```

3. **Audit trail**: Track all permission changes
   ```csharp
   public class CollectionUserAudit
   {
       public string Id { get; set; }
       public string CollectionId { get; set; }
       public string UserId { get; set; }
       public string Action { get; set; }  // "Added", "Removed", "Modified"
       public DateTime Timestamp { get; set; }
       public string ChangedBy { get; set; }
       public string FailureReason { get; set; }  // If failed
   }
   
   // Log after every change
   await _auditService.LogAsync(new CollectionUserAudit
   {
       CollectionId = collectionId,
       UserId = request.UserId,
       Action = "Added",
       Timestamp = DateTime.UtcNow,
       ChangedBy = currentUser.Id
   });
   ```

### Code Locations
- **Collection service**: `src/Core/Services/CollectionService.cs`
- **Collection repository**: `src/Infrastructure/EntityFramework/Repositories/CollectionRepository.cs`
- **Collection model**: `src/Core/Models/Table/Collection.cs` and `CollectionUser.cs`
- **API endpoint**: `src/Api/Controllers/CollectionsController.cs`
- **Database context**: `src/Infrastructure/EntityFramework/Repositories/DatabaseContext.cs`

### Testing Checklist
- [ ] Add user to collection via UI
- [ ] Verify database contains the addition
- [ ] Verify re-sync shows the addition
- [ ] Add group to collection via UI
- [ ] Verify both users and groups work
- [ ] Concurrent test: Two users modify same collection simultaneously
- [ ] Failure test: Simulate database constraint violation
- [ ] Audit test: Verify all changes logged
- [ ] Version test: Test across v2023.5.0 versions (when regression was introduced)
- [ ] Mobile sync: Verify mobile client sees permission changes

---

## SCENARIO 10: Account Encryption Migration (v1 → v2) with Master Password Salt
**PR #6777 (merged)** | **Related PR #6950 (open)** | **Severity:** HIGH

### Problem Statement
Bitwarden is migrating from encryption scheme v1 (KDF + master password) to v2 (master key derivation + salt). JIT SSO users need special handling because they bypass normal registration. The new flow must:
1. Add `MasterPasswordSalt` column to `User` table
2. Support both v1 and v2 encryption paths
3. Handle users with TDE (Token Derivation Encryption) already initialized
4. Provide transparent fallback if v2 decryption fails

### Encryption Scheme Comparison
```
V1 Encryption:
  1. User enters master password
  2. PBKDF2(password, salt, 600000 iterations) → key
  3. Encrypt vault with key

V2 Encryption:
  1. User enters master password
  2. PBKDF2(password, salt, 600000 iterations) → master key
  3. Generate account key (random)
  4. Encrypt account key with master key
  5. Encrypt vault with account key
  6. Server stores: encrypted_account_key, master_password_salt
```

### Technical Implementation Challenge
1. **Schema migration**: Add column without downtime
   ```csharp
   // In EntityFramework migration
   protected override void Up(MigrationBuilder migrationBuilder)
   {
       // 1. Add new column with default
       migrationBuilder.AddColumn<byte[]>(
           name: "MasterPasswordSalt",
           table: "User",
           type: "VARBINARY(MAX)",
           nullable: true);  // Initially nullable
       
       // 2. Generate salt for existing users (backward compatibility)
       migrationBuilder.Sql(
           @"UPDATE [User] SET MasterPasswordSalt = CONVERT(VARBINARY, NEWID())
             WHERE MasterPasswordSalt IS NULL");
       
       // 3. Make column non-null
       migrationBuilder.AlterColumn<byte[]>(
           name: "MasterPasswordSalt",
           table: "User",
           type: "VARBINARY(MAX)",
           nullable: false);
   }
   ```

2. **Dual-path initialization**: v1 vs v2
   ```csharp
   // Base command (v1 logic)
   public class SetInitialMasterPasswordCommandV1
   {
       public async Task ExecuteAsync(SetPasswordRequest request, User user)
       {
           // Old logic: hash password directly
           user.MasterPassword = HashMasterPassword(request.MasterPassword, user.Salt);
           await _userRepository.ReplaceAsync(user);
       }
   }
   
   // New command (v2 logic)
   public class SetInitialMasterPasswordCommandV2
   {
       public async Task ExecuteAsync(SetPasswordRequest request, User user)
       {
           // New logic: derive master key, wrap account key
           var masterKey = DeriveMasterKey(
               request.MasterPassword, 
               user.MasterPasswordSalt);
           
           var accountKey = GenerateAccountKey();
           var encryptedAccountKey = EncryptAccountKey(accountKey, masterKey);
           
           user.MasterPassword = HashMasterPassword(request.MasterPassword, user.Salt);
           user.EncryptedAccountKey = encryptedAccountKey;
           user.EncryptionType = 2;
           
           await _userRepository.ReplaceAsync(user);
       }
   }
   
   // Route to correct command
   public class SetInitialMasterPasswordCommand
   {
       public async Task ExecuteAsync(SetPasswordRequest request, User user)
       {
           if (user.EncryptionType >= 2)
               return await _v2Command.ExecuteAsync(request, user);
           else
               return await _v1Command.ExecuteAsync(request, user);
       }
   }
   ```

3. **TDE user handling**: Already initialized, just set password
   ```csharp
   // For users with TDE (Token Derivation Encryption):
   // - Account keys already exist (initialized during registration)
   // - Only need to set master password
   // - Don't re-generate account keys
   
   public class SetMasterPasswordForTdeUserCommand
   {
       public async Task ExecuteAsync(SetPasswordRequest request, User user)
       {
           if (user.EncryptedAccountKey == null)
               throw new Exception("User must have account keys initialized for TDE");
           
           // Only update master password hash
           user.MasterPassword = HashMasterPassword(request.MasterPassword, user.Salt);
           await _userRepository.UpdateUserDataAsync(user);
       }
   }
   ```

4. **Graceful fallback**: If v2 fails, try v1
   ```csharp
   // During login
   public async Task<LoginResponse> LoginAsync(string email, string masterPassword)
   {
       var user = await _userRepository.GetByEmailAsync(email);
       
       // Try v2 decryption first
       if (user.EncryptionType >= 2 && user.EncryptedAccountKey != null)
       {
           try
           {
               var masterKey = DeriveMasterKey(masterPassword, user.MasterPasswordSalt);
               var accountKey = DecryptAccountKey(user.EncryptedAccountKey, masterKey);
               // Success: use account key
               return new LoginResponse { AccountKey = accountKey };
           }
           catch (CryptographicException)
           {
               // v2 decryption failed, log error
               _logger.LogWarning($"v2 decryption failed for user {email}");
               // Fall through to v1
           }
       }
       
       // Fallback to v1
       if (VerifyMasterPassword(masterPassword, user.MasterPassword, user.Salt))
       {
           return new LoginResponse { /* v1 login */ };
       }
       
       throw new UnauthorizedException("Invalid credentials");
   }
   ```

### Code Locations
- **Merged PR #6777**: https://github.com/bitwarden/server/pull/6777
  - Commit: `2e92a53f1129679c80d889b886f55914a0234555`
  - Changes: Add V2 command, update set-password endpoint
- **Open PR #6950**: Add MasterPasswordSalt column
  - Location: `src/Infrastructure/EntityFramework/Migrations/*.cs`
- **User model**: `src/Core/Models/Table/User.cs`
- **User encryption**: `src/Core/Models/Data/UserEncryptionKeys.cs`
- **Commands**: `src/Core/Services/Implementations/*.cs`
- **Repository**: `src/Infrastructure/EntityFramework/Repositories/UserRepository.cs`

### Testing Checklist
- [ ] Create new SSO user with v2 encryption → verify account key generated
- [ ] Create legacy user with v1 encryption → verify still works
- [ ] Migrate v1 user to v2 → verify backward compatibility
- [ ] TDE user sets master password → verify doesn't reinitialize account keys
- [ ] Login v1 user → verify succeeds
- [ ] Login v2 user → verify uses account key
- [ ] v2 decryption failure → verify fallback to v1
- [ ] Database migration: Add MasterPasswordSalt column
- [ ] Concurrent registrations: Multiple SSO users simultaneously
- [ ] Encryption key rotation: Verify salt consistency

---

## Cross-Cutting Concerns

### Testing Strategy for All Scenarios
1. **Unit tests**: Isolated component testing
2. **Integration tests**: Database + component interaction
3. **End-to-end tests**: Full workflow testing
4. **Performance tests**: Ensure optimizations don't hurt
5. **Regression tests**: Prevent recurring failures
6. **Security tests**: Encryption/auth validation

### Release Checklist
- [ ] All scenarios tested across platforms (Windows, macOS, Linux)
- [ ] Database migrations tested on all backends (SQLite, MySQL, MSSQL)
- [ ] Breaking changes documented in release notes
- [ ] Migration guides provided for self-hosted users
- [ ] Backward compatibility verified (N-1 version upgrade)
- [ ] Performance baseline established
- [ ] Security audit completed for encryption/auth changes

---

## References

- **Bitwarden Contributing**: https://contributing.bitwarden.com
- **Architecture Decisions**: https://contributing.bitwarden.com/architecture/adr/
- **.NET Best Practices**: https://learn.microsoft.com/en-us/dotnet/core/
- **OpenID Connect**: https://openid.net/specs/openid-connect-core-1_0.html
- **TOTP/RFC 6238**: https://tools.ietf.org/html/rfc6238
- **OWASP**: https://owasp.org/

