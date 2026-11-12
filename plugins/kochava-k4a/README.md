# kochava-k4a

Plan a Kochava measurement integration with your AI tool, using your Kochava for Advertisers account. The plugin adds Kochava's planning skills and connects the Kochava for Advertisers MCP server, hosted at `https://analytics.mcp.kochava.com/mcp`. It runs nothing locally.

## Install

In Claude Code:

```
/plugin marketplace add Kochava/kochava-integration
/plugin install kochava-k4a@kochava-integration
```

In Claude's apps and ChatGPT, add the marketplace `Kochava/kochava-integration` from the plugins settings, or upload the zip from a build.

## Sign-in

Claude Code and Cursor send the `authentication-key` header from the `KOCHAVA_API_KEY` environment variable. Without it, only the Free App Analytics sign-up tools work.

Claude's apps (Desktop, claude.ai, Cowork) and ChatGPT can't send a key; they connect with OAuth, which isn't available yet. Until it is, the plugin works fully only in Claude Code and Cursor.
