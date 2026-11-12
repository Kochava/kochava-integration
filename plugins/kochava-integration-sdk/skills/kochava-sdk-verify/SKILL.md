---
name: kochava-sdk-verify
description: Prove a Kochava SDK integration works on a simulator, emulator, device or browser - the SDK starts once with the right app GUID, sends the install, Kochava receives it, and events go out with their parameters. Use when the user asks to check, test, verify or troubleshoot Kochava.
---

# Verify a Kochava SDK integration

The workflow lives in the `kochava-integration-sdk` MCP server. This skill points you at it.

1. `kochava_doctor` (with `projectPath`) for what this machine can run.
2. `kochava_get_guide` topic `verify` for the platform, and follow it: `kochava_read_device_logs` (or `kochava_capture_web` on the web) to see what the SDK did, then `kochava_check_install` to confirm Kochava received the install.
3. The log lines each milestone produces are in the docs' Agent Notes (`kochava_get_docs`).

Use `kochava_parse_logs` for log text obtained another way, such as an IDE console. Tool output is evidence, not the final word.
