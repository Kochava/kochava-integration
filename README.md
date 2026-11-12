<img src="https://storage.googleapis.com/kochava-web/2016/07/Kochava-horizontal-black-800x154.png" width="500" />

# Kochava Integration

Agent plugins that help your AI tools plan and integrate Kochava measurement in your apps.

## kochava-integration-sdk

Integrates the Kochava SDK into iOS, Android and web apps, upgrades an existing integration, verifies it on a device and with Kochava, and writes a report of what was done. It works from a Kochava measurement plan, or from what you ask for.

### Install in Claude Code

```
/plugin marketplace add Kochava/kochava-integration
/plugin install kochava-integration-sdk@kochava-integration
```

Then ask your agent to integrate Kochava, or use a skill directly: `/kochava-integration-sdk:integrate`, `upgrade`, `verify` or `report`.

The plugin runs on macOS, Linux and Windows (Intel and ARM). It reads Kochava's published SDK documentation at [docs.sdk.kochava.com](https://docs.sdk.kochava.com), and uses a copy built into the plugin when offline.

## kochava-k4a

Plans a Kochava measurement integration with you: which apps, events, consent, deep links and settings it will follow, written as a measurement plan the developer integrates from. It reads your Kochava for Advertisers account through Kochava's hosted MCP server, and can start from your own plan document, an existing Kochava integration, or another attribution provider. Working name, to be renamed.

### Install in Claude Code

```
/plugin marketplace add Kochava/kochava-integration
/plugin install kochava-k4a@kochava-integration
```

Set `KOCHAVA_API_KEY` to your Kochava API key so it can read your account. Then ask your agent to plan your Kochava measurement, or use `/kochava-k4a:kochava-sdk-plan-start`. In Claude's apps and ChatGPT, add this marketplace from the plugins settings; reading the account there needs sign-in support that isn't available yet.

Documentation: [support.kochava.com](https://support.kochava.com)
