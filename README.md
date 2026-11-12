<img src="https://storage.googleapis.com/kochava-web/2016/07/Kochava-horizontal-black-800x154.png" width="500" />

# Kochava Integration

Agent plugins that bring Kochava into your AI tools: Kochava for Advertisers, and the Kochava SDK integrated into your apps.

## kochava-integration-sdk

Integrates the Kochava SDK into iOS, Android and web apps, upgrades an existing integration, verifies it on a device and with Kochava, and writes a report of what was done. It works from a Kochava measurement plan, or from what you ask for.

### Install in Claude Code

```
/plugin marketplace add Kochava/kochava-integration
/plugin install kochava-integration-sdk@kochava-integration
```

Then ask your agent to integrate Kochava, or use a skill directly: `/kochava-integration-sdk:kochava-sdk-integrate`, `kochava-sdk-upgrade`, `kochava-sdk-verify` or `kochava-sdk-report`.

The plugin runs on macOS, Linux and Windows (Intel and ARM). It reads Kochava's published SDK documentation at [docs.sdk.kochava.com](https://docs.sdk.kochava.com), and uses a copy built into the plugin when offline.

## kochava-for-advertisers

Kochava for Advertisers in your AI tool, through Kochava's hosted MCP server: query live attribution and analytics data, run reports, and manage campaigns, trackers and segments. Its planning skills work out with you the measurement plan your developer integrates the Kochava SDK from, starting from your own plan document, your Kochava account, an existing integration or another attribution provider. No account needed to start: create a free account in the conversation.

### Install in Claude Code

```
/plugin marketplace add Kochava/kochava-integration
/plugin install kochava-for-advertisers@kochava-integration
```

Set `KOCHAVA_API_KEY` to your Kochava API key to reach your account; without one, it can create a free account and key for you. Then ask your agent about your Kochava data, or to plan your Kochava measurement (`/kochava-for-advertisers:kochava-sdk-plan-start`). In Claude's apps and ChatGPT, add this marketplace from the plugins settings; reading your account there needs sign-in support that isn't available yet.

Documentation: [support.kochava.com](https://support.kochava.com)
