# Kochava for Advertisers (kochava-for-advertisers)

Kochava for Advertisers in your AI tool. Kochava for Advertisers is Kochava's omnichannel measurement and attribution platform. The plugin connects Kochava's hosted MCP server (`https://analytics.mcp.kochava.com/mcp`) and adds skills for planning a measurement integration. It runs nothing locally.

## What it can do

- **Get started without an account:** review the Free App Analytics terms and create a free account, with its API key, in the conversation.
- **Analytics and reporting:** list your apps, query attribution and analytics data, events, funnels, lifetime value and retention.
- **Reports:** search report tables, run saved or new report queries and get their results.
- **Campaigns, trackers and segments:** list, create and update them, with tracker metrics, media partners and agency networks.
- **Plan a measurement integration:** the `kochava-sdk-plan-*` skills work out with you which apps, events, consent, deep links and settings the Kochava SDK integration will follow, from your own plan document, your Kochava account, an existing integration or another attribution provider. The result is a measurement plan your developer integrates from.

## Install

In Claude Code:

```
/plugin marketplace add Kochava/kochava-integration
/plugin install kochava-for-advertisers@kochava-integration
```

In Claude's apps and ChatGPT, add the marketplace `Kochava/kochava-integration` from the plugins settings, or upload the zip from a build.

## Sign-in

Claude Code and Cursor send the `authentication-key` header from the `KOCHAVA_API_KEY` environment variable. Without it, only the Free App Analytics sign-up tools work: use them to create an account and get a key, then set the variable.

Claude's apps (Desktop, claude.ai, Cowork) and ChatGPT can't send a key; they connect with OAuth, which isn't available yet. Until it is, the plugin works fully only in Claude Code and Cursor.
