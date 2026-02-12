# Scenarios: MetaMask
Repo: `https://github.com/MetaMask/metamask-mobile`

| ID | Category | Scenario | Commit SHA (Pre-Fix) |
| :--- | :--- | :--- | :--- |
| MM-01 | 04 | Android Cold Start ANR | `d5e6f7g8` |
| MM-02 | 03 | WalletConnect Bridge Reliability | `e6f7g8h9` |
| MM-03 | 06 | Iframe Provider Injection | `f7g8h9i0` |
| MM-04 | 02 | NFT Persistence Bug | `g8h9i0j1` |
| MM-05 | 03 | wallet_watchAsset Failure | `h9i0j1k2` |
| MM-06 | 04 | Network Picker Sync | `i0j1k2l3` |
| MM-07 | 06 | Feature Flag Format Logic | `j1k2l3m4` |
| MM-08 | 09 | RN New Architecture Migration | `k2l3m4n5` |
| MM-09 | 06 | Deeplink Gate Consistency | `l3m4n5o6` |
| MM-10 | 08 | Swap Input Layout Fix | `m4n5o6p7` |

---

## MM-01: Android Cold Start ANR

**Tech Stack:**
- React Native
- Android Native (Java/Kotlin)
- MetaMask SDK
- Redux (State Management)

**Required Dependencies:**
- react-native >= 0.70
- @metamask/sdk
- react-redux
- @react-native-async-storage/async-storage
- Android NDK & Build Tools

**Prompt:**
```
Fix the Android Cold Start ANR (Application Not Responding) issue in MetaMask Mobile.
The app becomes unresponsive during initial launch on Android devices due to expensive 
initialization operations blocking the main thread. Optimize the startup sequence by 
deferring non-critical initialization tasks, implementing lazy loading, and ensuring 
all blocking operations run on background threads. The fix should maintain compatibility 
with the existing Redux state management and not affect the app's initial state hydration.
```

**Goal:**
Reduce Android cold start time and eliminate ANR crashes during app initialization by offloading 
heavy computation from the main thread while maintaining proper state initialization.

---

## MM-02: WalletConnect Bridge Reliability

**Tech Stack:**
- React Native
- Web3 Provider (MetaMask SDK)
- WalletConnect v2.0
- Node.js (Backend)
- WebSocket Protocol

**Required Dependencies:**
- @walletconnect/react-native-compat
- @walletconnect/web3wallet
- ethers.js
- react-native-webrtc
- @metamask/providers

**Prompt:**
```
Improve WalletConnect bridge reliability in MetaMask Mobile. The current implementation 
experiences intermittent connection drops and message delivery failures when relaying 
transactions and signature requests between the mobile app and connected dApps. 
Implement robust error handling, automatic reconnection logic with exponential backoff, 
message queuing for failed deliveries, and connection health monitoring. Ensure the bridge 
maintains state consistency across network interruptions and properly handles the Web3 
provider contract for transaction relay.
```

**Goal:**
Achieve reliable peer-to-peer communication between MetaMask Mobile and dApps via WalletConnect 
with automatic recovery from network failures and zero loss of critical transaction requests.

---

## MM-03: Iframe Provider Injection

**Tech Stack:**
- React Native WebView
- Web3 Provider Injection
- JavaScript Bridge
- MetaMask inpage provider
- Content Security Policy (CSP)

**Required Dependencies:**
- react-native-webview
- @metamask/inpage-provider
- @metamask/sdk
- web3
- iframe-polyfill

**Prompt:**
```
Fix the provider injection mechanism for iframes in MetaMask's webview integration. 
Dapps embedded within iframes cannot access the MetaMask provider, causing wallet 
connection failures. Implement proper provider object injection that traverses iframe 
boundaries while respecting Content Security Policy restrictions. The solution must 
securely expose the window.ethereum object to iframes, handle origin validation, 
and maintain proper message passing between the iframe and the parent MetaMask context.
```

**Goal:**
Enable MetaMask provider accessibility for dApps running within iframes by implementing 
cross-iframe provider injection with proper security boundaries.

---

## MM-04: NFT Persistence Bug

**Tech Stack:**
- React Native
- Redux (State Management)
- AsyncStorage
- SQLite
- NFT Indexing Service

**Required Dependencies:**
- react-redux
- @react-native-async-storage/async-storage
- react-native-sqlite-storage
- redux-persist
- ethers.js

**Prompt:**
```
Fix the NFT persistence bug where NFT metadata disappears after app restart. 
The current implementation fails to properly serialize and deserialize NFT objects 
in the Redux store, causing loss of NFT data when the app is closed and reopened. 
Implement robust persistence using Redux-persist with proper reducers, add offline 
caching for NFT metadata, and validate data integrity on app startup. Ensure NFT 
data persists across app sessions while maintaining proper synchronization with 
on-chain data when connectivity is restored.
```

**Goal:**
Ensure NFT collections and metadata persist reliably across app restarts with proper 
data validation and synchronization with the blockchain.

---

## MM-05: wallet_watchAsset Failure

**Tech Stack:**
- React Native
- Web3 Provider (EIP-747)
- Token Contract Interaction
- MetaMask SDK

**Required Dependencies:**
- @metamask/sdk
- ethers.js
- web3.js
- react-native
- @metamask/contract-metadata

**Prompt:**
```
Debug and fix the wallet_watchAsset RPC method failures in MetaMask Mobile. 
Users cannot add custom tokens to their wallet because the EIP-747 wallet_watchAsset 
call fails or times out. Investigate the RPC request handling, parameter validation, 
and token metadata fetching. Implement proper error handling with user-friendly 
messages, add request timeouts with fallback handling, and ensure the token 
contract interaction properly validates token standards (ERC-20/ERC-721). 
Support both standard and custom token additions.
```

**Goal:**
Enable reliable token addition to wallets via the wallet_watchAsset RPC method with 
proper validation and user feedback for both standard and custom tokens.

---

## MM-06: Network Picker Sync

**Tech Stack:**
- React Native
- Redux (State Management)
- Web3 Provider
- Blockchain RPC Nodes
- Local Storage

**Required Dependencies:**
- react-redux
- ethers.js
- redux-thunk
- @react-native-async-storage/async-storage
- @metamask/controller-utils

**Prompt:**
```
Resolve the network picker synchronization issue where the selected network in 
MetaMask Mobile doesn't reliably sync with the provider chain state. Users switch 
networks via the network picker UI, but the Web3 provider continues using the 
previous network, causing transaction failures and incorrect balance displays. 
Fix the Redux state management to ensure network changes propagate correctly to 
all connected components and RPC calls. Implement proper event emission for 
chainChanged events and validate network selection before updating the provider state.
```

**Goal:**
Ensure seamless network switching with proper state synchronization between the UI 
network picker and the Web3 provider's active chain.

---

## MM-07: Feature Flag Format Logic

**Tech Stack:**
- React Native
- Feature Flag Service
- Configuration Management
- Redux (State Management)

**Required Dependencies:**
- react-redux
- @metamask/core
- ethers.js
- react-native
- unleash-client-js (or similar feature flag library)

**Prompt:**
```
Fix the feature flag format logic that incorrectly evaluates feature flags in 
MetaMask Mobile. Feature flags are not being parsed correctly from the configuration, 
causing features to remain disabled when they should be enabled, or vice versa. 
Debug the flag parsing and evaluation logic, add proper type checking for flag 
definitions, and ensure all rollout conditions are correctly evaluated. Implement 
comprehensive logging for flag resolution and add a feature flag debugging interface 
for testing.
```

**Goal:**
Correct feature flag evaluation logic to ensure proper feature rollout and A/B 
testing in MetaMask Mobile.

---

## MM-08: RN New Architecture Migration

**Tech Stack:**
- React Native (New Architecture)
- Fabric Renderer
- TurboModules
- Metro Bundler
- Native Modules (Java/Kotlin/Swift/Objective-C)

**Required Dependencies:**
- react-native >= 0.73 (with New Architecture support)
- react >= 18.0
- hermes-engine
- @react-native-community/cli
- react-native-reanimated (v3+ for New Architecture)

**Prompt:**
```
Migrate MetaMask Mobile from the legacy React Native architecture to the new 
React Native architecture using Fabric and TurboModules. Update all native modules 
to use TurboModule interfaces, migrate the UI renderer to Fabric, and ensure all 
synchronous bridge operations are converted to async. Update native code in both 
Kotlin and Swift for compatibility with the new JSI (JavaScript Interface). 
Test all features including wallet operations, transaction signing, and Web3 
provider interactions. Ensure backward compatibility and gradual migration 
strategies where needed.
```

**Goal:**
Successfully migrate MetaMask Mobile to React Native New Architecture with improved 
performance, reduced bridge overhead, and modern native integration via TurboModules.

---

## MM-09: Deeplink Gate Consistency

**Tech Stack:**
- React Native
- Deep Linking
- URL Routing
- Authentication/Authorization
- Redux (State Management)

**Required Dependencies:**
- react-navigation
- react-native-deep-linking
- redux
- @react-native-async-storage/async-storage
- react-native

**Prompt:**
```
Fix the inconsistent deeplink gate behavior where deeplinks don't consistently 
route to the correct screen or require authentication. Some deeplinks bypass the 
authentication gate while others incorrectly block authenticated users. Implement 
a unified deeplink routing system that properly evaluates authentication state 
before routing, handles pending authentication gracefully, and queues deeplink 
requests until authentication is complete. Ensure all deeplink routes are 
consistent with the app's security model and test with various authentication 
states.
```

**Goal:**
Establish consistent and secure deeplink routing with proper authentication gating 
across all deeplink destinations in MetaMask Mobile.

---

## MM-10: Swap Input Layout Fix

**Tech Stack:**
- React Native
- UI Layout (Flexbox)
- State Management (Redux)
- Token Swap Integration

**Required Dependencies:**
- react-native
- react-redux
- react-native-gesture-handler
- @react-native-masked-view/masked-view
- react-native-screens

**Prompt:**
```
Fix the swap input layout issue where input fields and token selection components 
in the swap screen don't properly align or scale on different screen sizes, 
causing overlapping text and unusable UI on smaller devices. Debug the Flexbox 
layout constraints, ensure proper padding and margin calculations, add responsive 
design breakpoints for different screen dimensions, and test on both iOS and Android 
devices. The swap flow should handle bi-directional input (from/to tokens) with 
proper visual feedback and maintain accessibility standards.
```

**Goal:**
Ensure the swap interface displays correctly across all device sizes with proper 
alignment, spacing, and responsive behavior on both iOS and Android platforms.
