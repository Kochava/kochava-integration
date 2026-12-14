# Kochava for Advertisers (kochava-for-advertisers)

Kochava for Advertisers in your AI tool. Kochava for Advertisers is Kochava's omnichannel measurement and attribution platform. The plugin connects Kochava's hosted MCP server (`https://analytics.mcp.kochava.com/mcp`) and adds skills for planning a measurement integration. It runs nothing locally.

## What it can do

- **Get started without an account:** review the Free App Analytics terms and create a free account, with its API key, in the conversation.
- **Analytics and reporting:** list your apps, query attribution and analytics data, events, funnels, lifetime value and retention.
- **Reports:** search report tables, run saved or new report queries and get their results.
- **Apps:** create an app; read and update its settings, including which device identifiers the SDK collects; read its SKAdNetwork conversion model; and manage app groups.
- **Events:** create events and update them.
- **Campaigns, trackers and segments:** list, create and update them, with tracker metrics, media partners and agency networks.
- **Partners and postbacks:** list the partners set up on an app, read a partner's configuration, and set up postbacks from postback templates.
- **Attribution and fraud:** read and set attribution windows, and read the account's fraud blocklists and allowlists.
- **SmartLinks:** create SmartLinks, list the networks they can use, and list an app group's custom SmartLink subdomains.
- **Cost data:** list cost configurations, and backfill cost data over a date range.
- **Plan a measurement integration:** the `kochava-sdk-plan-*` skills work out with you which apps, events, consent, deep links and settings the Kochava SDK integration will follow, from your own plan document, your Kochava account, an existing integration or another MMP (mobile measurement partner). The result is a measurement plan your developer integrates from.

## Install

In Claude Code:

```
/plugin marketplace add Kochava/kochava-integration
/plugin install kochava-for-advertisers@kochava-integration
```

In Claude's apps, add the marketplace `Kochava/kochava-integration` from the plugins settings.

## Sign-in

Sign in with your Kochava account through the **Kochava for Advertisers** connector. You don't need an API key. Without signing in, only the Free App Analytics sign-up tools work.

The [Kochava for Advertisers MCP server's README](https://github.com/Kochava/kochava-k4a-mcp-server#connect) covers connecting each AI tool, with the connector or with an API key. What follows is specific to this plugin.

### Claude's apps (claude.ai, Desktop, Cowork)

Connect **Kochava for Advertisers** from the plugin's page (its **Connectors** section), or add it from the connector directory. Sign in with your Kochava account. If you belong to more than one account, choose the one to use.

### Claude Code

If you sign in to Claude Code with your claude.ai account, Claude Code uses the Kochava for Advertisers connector you connected on claude.ai. There's nothing else to set up.

Without the connector, for example when Claude Code uses an API key, Bedrock or Vertex, use an API key as below. Signing in through the plugin's own `kochava` entry isn't available yet.

If you use the connector, `/mcp` lists the plugin's entry as needing sign-in. You can ignore it or turn it off.

To see what's connected, run `/mcp` in a session. `claude mcp list` can show a connector's state out of date.

#### Headless and CI (`claude -p`, the Agent SDK, VS Code)

In these sessions, the Kochava for Advertisers connector takes priority over the plugin's entry. If your claude.ai account has the connector, Claude Code doesn't use the plugin's entry there, even when the connector needs you to sign in again. Then no Kochava tools are available. To keep them, either:

- keep the Kochava for Advertisers connector signed in on claude.ai, or
- add the API-key entry below, which takes priority everywhere.

### Use an API key instead

Get an API key as the [MCP server's README](https://github.com/Kochava/kochava-k4a-mcp-server#authentication) describes; a free account from the Free App Analytics sign-up gives you one. Then add the server yourself in Claude Code. Your entry replaces the plugin's and the connector's:

```
claude mcp add kochava --scope user --transport http https://analytics.mcp.kochava.com/mcp --header 'authentication-key: ${KOCHAVA_API_KEY}'
```

Keep the single quotes. Claude Code stores the `${KOCHAVA_API_KEY}` placeholder, not your key, and reads the variable each time it starts. Set `KOCHAVA_API_KEY` in your shell before you start Claude Code.

### Cursor

The plugin's Cursor entry sends the `authentication-key` header from the `KOCHAVA_API_KEY` environment variable. Set it before you start Cursor.
