# Currently Working On

## Session Summary (Detailed)

### Core Direction
- Reframed the project around **harness quality** rather than model quality.
- Moved evaluation from pass/fail to **LLM-judge scoring (1–100)** with per-scenario rubrics.
- Emphasis: tooling quality, error messaging, and environment feedback loops matter more than raw model IQ.

### Final Environment Set (10)
Replaced Brave due to 250GB Chromium overhead; landed on a leaner but still elite list:
1. **DuckDuckGo** (Kotlin/Swift; privacy + VPN architecture)
2. **Signal** (Kotlin/Swift + Rust libsignal)
3. **Telegram** (custom protocol + graphics + Bazel)
4. **Nextcloud** (PHP monolith + mobile sync clients)
5. **MetaMask** (React Native + Web3/security)
6. **Bitwarden** (.NET 8 + cross-platform sync)
7. **Mattermost** (Go backend + React Native)
8. **Mastodon** (Rails + ActivityPub federation)
9. **Chatbox** (Capacitor mobile bridge + AI client)
10. **VLC** (native C + Android/iOS layers)

### Scenarios & Structure
- Defined **10 scenario categories** (arch mapping, data migration, full-stack propagation, concurrency, dependency evolution, security patching, perf optimization, UI migration, massive refactor, E2E verification).
- Split scenarios into **per-project files** under `scenarios/projects/`.
- Each scenario now includes:
  - **Tech Stack**
  - **Required Dependencies**
  - **Prompt**
  - **Goal**

### Documents Updated / Created
- **PLANNING.md**: Overall vision and references to environment docs.
- **ENVIRONMENTS.md**: Final 10 environments with justification.
- **ENVIRONMENT_SETUP.md**: Host/toolchain requirements (no Docker).
- **SCENARIO_PROPOSALS.md**: Top-30 curated list (updated for DuckDuckGo + Chatbox).
- **scenarios/projects/*.md**: Detailed specs per project.

### Operational Decisions
- **No Docker usage** going forward.
- For large projects, prefer **unit/component tests** rather than full builds.
- Storage budgeting: **256GB** per Lume image is sufficient.
- Run model comparisons in series with **1-hour timebox per scenario**, optionally pre-flight setup scripts.

### Notes for Next Session
- Decide whether to define a **"Heavy 10"** subset for faster comparisons.
- Determine **repo creation** steps (public repo, no README) once approved.
- If needed, add a lightweight **pre-flight setup script** pattern (not container-based).
