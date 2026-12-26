# YourCallYourRule: Your Calls, Your Rules

**[中文版本](READMECN.md)** · **[Companion: OmniSIM Bridge](https://github.com/choicenew/omni-sim-bridge)**

**YourCallYourRule** is a customizable, local-first **caller ID, spam call blocker & SMS filter** for **Android, iOS, macOS, Linux, and Windows** — built with Flutter 3.50 + Material 3 (`material_ui`), regex rules, dual-SIM policies, STIR/SHAKEN verification, QuickJS plugins, WebDAV/Drive/OneDrive sync, and the open **`omnisim.spam.v1`** IPC contract.

<p align="center">
  <img src="docs/screenshots/ycyr_elite_home_dark.png" width="180" alt="YourCallYourRule Home (Dark)" />
  <img src="docs/screenshots/ycyr_elite_home_light.png" width="180" alt="YourCallYourRule Home (Light)" />
  <img src="docs/screenshots/ycyr_elite_home_zh.png" width="180" alt="YourCallYourRule Home (Chinese)" />
</p>
<p align="center">
  <img src="docs/screenshots/callshield_shield_dark.png" width="140" alt="Call Shield (Dark)" />
  <img src="docs/screenshots/callshield_shield_light.png" width="140" alt="Call Shield (Light)" />
  <img src="docs/screenshots/callshield_history_dark.png" width="140" alt="Blocked Call History" />
  <img src="docs/screenshots/callshield_settings_dark.png" width="140" alt="Overlay & Sync Settings" />
</p>
<p align="center"><sub>Main <code>EliteHomePage</code> (top) & <code>CallShieldApp</code> flavor (bottom), rendered from source (Flutter 3.50 + <code>material_ui</code>)</sub></p>

- **Telegram Channel:** https://t.me/yourcallyourrule
- **Telegram Group:** https://t.me/+GHoPy6xwQEU1ZThh
- **Google Play (Beta):** https://play.google.com/apps/testing/com.yours.yourcallyourrule
- **Google Play (Stable):** https://play.google.com/store/apps/details?id=com.yours.yourcallyourrule
- **Cross-Device SIM Bridge Companion:** [OmniSIM Bridge](https://github.com/choicenew/omni-sim-bridge) (queries & labels numbers via `packages/spam_provider_bridge/` — Android `ContentProvider` + Desktop `127.0.0.1` loopback + QuickJS `PluginResultChannel`)

> **Note**: You can also download the appropriate version from this repository's [Releases](https://github.com/choicenew/yourcallrule/releases) page. 

> **Plugin & Rulesets Repo**: Official and community-maintained plugins are hosted at [choicenew/yourcallrule/plugins_standard](https://github.com/choicenew/yourcallrule/tree/main/plugins_standard).
## Core Features

*   **Blacklist & Whitelist Management**: Easily create lists of allowed and blocked numbers.
*   **Rule Import/Export**: Conveniently back up and share your rule sets.
*   **Online Rule Subscription**: Subscribe to curated blocklists using a subscription URL.
*   **Regular Expression Support**: Define complex and powerful blocking rules.
*   **STIR/SHAKEN Integration**: Leverage STIR/SHAKEN technology for enhanced caller ID verification (supported in select regions, including North America).
*   **SIM Card Recognition**: Apply different rules based on which SIM card is receiving the call.
*   **Flexible Blocking Actions**: Choose to hang up, mute, or answer-and-hang-up blocked calls.
*   **Privacy & Data Control**: All data is managed locally on your device. The app does not include a built-in online database, ensuring your privacy.
*   **Cloud Backup & Restore**: Supports WebDAV, Google Drive, and OneDrive for seamless backup and restoration of your settings.

## Plugin System

One of the core strengths of `YourCallYourRule` is its powerful plugin system, which allows you to identify unknown numbers by scraping data from websites.

*   **Plugin Repository**: All official and community-maintained plugins live in [choicenew/yourcallrule/plugins_standard](https://github.com/choicenew/yourcallrule/tree/main/plugins_standard) (indexed by [`plugins_index.json`](https://github.com/choicenew/yourcallrule/blob/main/plugins_standard/plugins_index.json)).
*   **Manifest Spec**: Plugin structure and conventions are documented in [`MANIFEST_SPEC.md`](https://github.com/choicenew/yourcallrule/blob/main/plugins_standard/MANIFEST_SPEC.md).
*   **Update Status**: The legacy `/plugins` folder is deprecated; use `/plugins_standard` for the latest maintained plugins.

### How to Create & Test Your Own Plugin (AI Automation Workflow)

You can develop and test plugins seamlessly without installing an Android emulator:

1. **Open the Plugin Repository**: Reference [choicenew/yourcallrule](https://github.com/choicenew/yourcallrule) for existing plugins and examples.
2. **AI Automation Skill (`SKILL.md`)**: Provide your AI (ChatGPT, Gemini, Claude, Cursor, etc.) with the target website HTML (or API docs) and [`SKILL.md`](https://github.com/choicenew/yourcallrule/blob/main/SKILL.md).
3. **Automated Generation & Testing**: The AI will follow the official SOP in `SKILL.md` to generate the plugin JS using the standard templates and run headless QuickJS unit tests locally.

## Contributing & Support

We welcome and encourage community contributions to the project.

*   **Submit/Update/Fix Plugins**: If you create/fix/update a plugin, please share it with the community by submitting a Pull Request.
*   **Report Issues**: Use the [Issues](https://github.com/choicenew/yourcallrule/issues) tab to report bugs or suggest new features.
*   **Internationalization (i18n)**: The app's interface translations are primarily done by AI and may contain inaccuracies. We welcome contributions to improve them.
    *   **Translation Workflow**: The project uses an `l10n.yaml` file with Firebase Studio for translating ARB files. You can set this up in any new Flutter project by placing the `tool/translate.dart` file in the appropriate directory and configuring the API.

## Disclaimer

*   **Development Status**: This application is maintained by a single developer in their spare time, so updates may be irregular.
*   **Data Sources**: The app does not come with a built-in number database. All data must be provided by the user through subscription links or custom plugins.
