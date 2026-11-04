<img src="https://storage.googleapis.com/kochava-web/2016/07/Kochava-horizontal-black-800x154.png" width="500" />

# Kochava Integration

Agent plugins that help your coding agent integrate Kochava into your apps.

## kochava-integration-sdk

Integrates the Kochava SDK into iOS, Android and web apps, upgrades an existing integration, verifies it on a device and with Kochava, and writes a report of what was done. It works from a Kochava measurement plan, or from what you ask for.

### Install in Claude Code

```
/plugin marketplace add Kochava/kochava-integration
/plugin install kochava-integration-sdk@kochava-integration
```

Then ask your agent to integrate Kochava, or use a skill directly: `/kochava-integration-sdk:integrate`, `upgrade`, `verify` or `report`.

The plugin runs on macOS, Linux and Windows (Intel and ARM). It reads Kochava's published SDK documentation at [docs.sdk.kochava.com](https://docs.sdk.kochava.com), and uses a copy built into the plugin when offline.

Documentation: [support.kochava.com](https://support.kochava.com)
