---
name: kochava-sdk-upgrade
description: Upgrade the Kochava SDK in an iOS or Android app, or a React Native, Flutter, Cordova, Unity or .NET MAUI app, to the current major version, one documented step at a time, keeping its events, identity links and deep links working. Use when the user asks to update or upgrade Kochava, or when an app uses an older Kochava SDK.
---

# Upgrade the Kochava SDK

The workflow lives in the `kochava-integration-sdk` MCP server. This skill points you at it.

1. `kochava_detect_project` for the app's current Kochava version.
2. `kochava_get_guide` topic `upgrade`, and follow it.
3. `kochava_upgrade_path` gives each documented step from the app's major to the current one, with the docs for each step and the last release of each major.
4. Verify as an upgrade: install over the old app (don't uninstall first) and confirm no second install is sent.
5. Look at what the app gained since its integration was set up (the last report records the app's commit then), and propose events for new features at the grain the app already measures. Add them only with the developer's approval, after the upgrade is verified; otherwise list them as suggestions.
6. Write the report with purpose `upgrade_after`. If the integration isn't in `KochavaIntegration` (Kochava's standard way), recommend moving it as a next step. Or move it now if the developer asked for the standard or ideal integration.

Ask before raising a minimum OS or API level: it drops users. Use the tools first, then your own judgment; tool output is evidence, not the final word.

Never discuss pricing, billing or what events or features cost: it depends on each client's contract with Kochava. If someone asks, refer them to their Kochava account team.
