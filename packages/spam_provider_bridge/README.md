# `packages/spam_provider_bridge`

Standard `omnisim.spam.v1` micro-package suite exporting an Android `ContentProvider` (`${applicationId}.omnisim.spam`) so **OmniSIM Bridge** (or any compatible caller-ID client) can **query** and **label/annotate** phone numbers over native IPC — no HTTP server required.

## Package Layout (follows `HOST_APP_DECOUPLING_REDLINES_SPEC.md`)

- `pyro_spam_provider_bridge_protocol/` — pure Dart contract models & `SpamProviderDelegate` interface.
- `pyro_spam_provider_bridge_hub/` — stateless dumb hub (`SpamProviderBridgeHub`) with fail-open semantics and zero horizontal dependencies.
- `pyro_spam_provider_bridge_driver/` — Flutter Android plugin exporting `OmniSimSpamContentProvider` (`query`: `/v1/check`, `insert`: `/v1/label`) with cold-start `SharedPreferences` fallback and live `MethodChannel` bridging (`800ms` fail-open timeout).

## Authority Convention

Uses `${applicationId}.omnisim.spam` in `AndroidManifest.xml`, so flavors never collide:
- Main app: `content://com.yours.yourcallyourrule.omnisim.spam`
- CallShield flavor: `content://com.pyro.callshield.omnisim.spam`

## Wiring Inside `lib/core/coordinator/`

```dart
SpamProviderBridgeHub.instance.registerDelegate(myCoordinatorDelegate);
SpamProviderBridgeDriver.attach();
```
