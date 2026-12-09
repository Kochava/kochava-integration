---
name: kochava-sdk-verify
description: Prove a Kochava SDK integration works on a simulator, emulator, device or browser - the SDK starts once with the right app GUID, sends the install, Kochava receives it, and events go out with their parameters. Use when the user asks to check, test, verify or troubleshoot Kochava.
---

# Verify a Kochava SDK integration

The workflow lives in the `kochava-integration-sdk` MCP server. This skill points you at it.

1. `kochava_doctor` (with `projectPath`) for what this machine can run.
2. `kochava_get_guide` topic `verify` for the platform, and follow it: `kochava_read_device_logs` (or `kochava_capture_web` on the web) to see what the SDK did, then `kochava_check_install` to confirm Kochava received the install.
3. The log lines each milestone produces are in the docs' Agent Notes (`kochava_get_docs`).
4. What you can't drive yourself (taps, sign-in, a purchase, a system prompt, a physical device) you check with the developer, one step at a time with the log running, as the playbook's "Checks with the developer" says. Don't stop at listing it as untested while they're here.

When the log shows a user ID, custom device ID or event parameter whose value looks like personal data (an email address, a phone number, a person's name), tell the developer and say why: a warning, not a block, recorded as a `possible_personal_data` callout.

Use `kochava_parse_logs` for log text obtained another way, such as an IDE console. Tool output is evidence, not the final word.

Never discuss pricing, billing or what events or features cost: it depends on each client's contract with Kochava. If someone asks, refer them to their Kochava account team.
