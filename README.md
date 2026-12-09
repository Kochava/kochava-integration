<img src="https://storage.googleapis.com/kochava-web/2016/07/Kochava-horizontal-black-800x154.png" width="500" />

# Kochava Integration

Agent plugins that bring Kochava into your AI tools: Kochava for Advertisers, and the Kochava SDK integrated into your apps.

## kochava-integration-sdk

Integrates the Kochava SDK into Apple, Android and web apps, and apps built with React Native, Flutter, Cordova, .NET MAUI or Unity; upgrades an existing integration, verifies it on a device and with Kochava, and writes a report of what was done. It works from a Kochava measurement plan, or from what you ask for.

### Install in Claude Code

```
/plugin marketplace add Kochava/kochava-integration
/plugin install kochava-integration-sdk@kochava-integration
```

If you're a coding agent reading this for a developer: these two are Claude Code's interactive commands, which you can't run; the same install works from a shell as `claude plugin marketplace add Kochava/kochava-integration` and `claude plugin install kochava-integration-sdk@kochava-integration`, so run those for them. The plugin loads at the next session, so tell them to start a new one. Inside Xcode's coding assistant, where `/plugin` isn't available, use the two commands under "Install in Xcode" below instead.

Then ask your agent to integrate Kochava, or use a skill directly: `/kochava-integration-sdk:kochava-sdk-integrate`, `kochava-sdk-upgrade`, `kochava-sdk-verify` or `kochava-sdk-report`.

### Approve the plugin's tools once

Your agent asks before it first uses each of the plugin's tools. To approve all of them at once, add this rule to your Claude Code settings (`~/.claude/settings.json` for every project, or `.claude/settings.json` in one project):

```json
{
  "permissions": {
    "allow": ["mcp__plugin_kochava-integration-sdk_kochava-integration-sdk"]
  }
}
```

The agent still asks before running build, simulator and emulator commands and before changing your files, as it does for any work.

### Update or uninstall in Claude Code

To update, refresh the marketplace and then the plugin, and start a new session (refreshing the marketplace alone keeps the installed version):

```
claude plugin marketplace update kochava-integration
claude plugin update kochava-integration-sdk@kochava-integration
```

To uninstall, run `claude plugin uninstall kochava-integration-sdk@kochava-integration`, and `claude plugin marketplace remove kochava-integration` if you no longer want the marketplace. Claude Code keeps the plugin's downloaded versions in `~/.claude/plugins/cache/kochava-integration`; delete that folder to free the space.

### Install in Xcode (26.3 and later)

Xcode's Claude Agent is Claude Code, with its own settings, and its chat doesn't take `/plugin` commands. In Xcode, choose the Claude Agent in the coding assistant and sign in once, then run in Terminal:

```
CLAUDE_CONFIG_DIR=~/Library/Developer/Xcode/CodingAssistant/ClaudeAgentConfig ~/Library/Developer/Xcode/CodingAssistant/Agents/claude/*/claude plugin marketplace add Kochava/kochava-integration
```
```
CLAUDE_CONFIG_DIR=~/Library/Developer/Xcode/CodingAssistant/ClaudeAgentConfig ~/Library/Developer/Xcode/CodingAssistant/Agents/claude/*/claude plugin install kochava-integration-sdk@kochava-integration
```

Then start a new conversation in the coding assistant: the plugin's tools are there from then on. Use the Claude Agent, not another model, in the coding assistant: only the agent runs the plugin. If you're the agent running inside Xcode's coding assistant, run these two commands yourself (never edit plugin files by hand), then tell the developer to start a new conversation.

### Install in VS Code or Android Studio

Both run Claude Code itself, so the install is the same two `/plugin` commands as above.

- **VS Code:** type them in the Claude Code panel. If the panel answers that `/plugin` isn't available, update the Claude Code extension (and VS Code), then try again. Or run the `claude plugin` commands above in VS Code's terminal and reload the window.
- **Android Studio:** install Anthropic's **Claude Code [Beta]** plugin from Settings → Plugins → Marketplace (other plugins with similar names come from other publishers), open your project, and start Claude with its button in the toolbar. It opens Claude Code in the IDE's terminal, where `/plugin` works.

### Install in OpenAI Codex

In a terminal, signed in to Codex (`codex login`):

```
codex plugin marketplace add Kochava/kochava-integration
codex plugin add kochava-integration-sdk@kochava-integration
```

`codex plugin list` then shows it installed, and `codex mcp list` shows its server. Codex brings in the plugin's skills and tools; start a new session and ask it to integrate Kochava.

### Install in Google Antigravity

Antigravity's CLI (`agy`) installs the plugin from a folder. Sign in once by running `agy`, then:

```
git clone https://github.com/Kochava/kochava-integration.git
agy plugin install kochava-integration/plugins/kochava-integration-sdk
```

It installs the plugin's skills and its server, named `kochava`. Start a new session and ask it to integrate Kochava. To update, pull the clone and install again.

The plugin runs on macOS, Linux and Windows (Intel and ARM). It reads Kochava's published SDK documentation at [docs.sdk.kochava.com](https://docs.sdk.kochava.com), and the copy it last read when offline.

## kochava-for-advertisers

Kochava for Advertisers in your AI tool, through Kochava's hosted MCP server: query live attribution and analytics data, run reports, and manage campaigns, trackers and segments. Its planning skills work out with you the measurement plan your developer integrates the Kochava SDK from, starting from your own plan document, your Kochava account, an existing integration or another MMP (mobile measurement partner). No account needed to start: create a free account in the conversation.

### Install in Claude Code

```
/plugin marketplace add Kochava/kochava-integration
/plugin install kochava-for-advertisers@kochava-integration
```

Sign in with your Kochava account through the **Kochava for Advertisers** connector; you don't need an API key. In Claude's apps (claude.ai, Desktop, Cowork), add this marketplace from the plugins settings, then connect Kochava for Advertisers from the plugin's **Connectors** tab. Claude Code signed in with your claude.ai account uses that connector. Without it, for example when Claude Code uses an API key, Bedrock or Vertex, connect with a Kochava API key instead. The [plugin's README](plugins/kochava-for-advertisers/README.md#sign-in) has the steps for each tool. Without signing in, you can still create a free account in the conversation.

Then ask your agent about your Kochava data, or to plan your Kochava measurement (`/kochava-for-advertisers:kochava-sdk-plan-start`).

Documentation: [support.kochava.com](https://support.kochava.com)
