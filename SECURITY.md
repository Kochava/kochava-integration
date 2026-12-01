# Security Policy

## Reporting a vulnerability

If you believe you've found a security problem in the Kochava integration plugin or this
marketplace, please report it privately to **security-notices@kochava.com**.
Don't open a public issue or discuss it publicly until we've had a chance to fix it.

Please include:

- the plugin version (`version` in `plugins/kochava-integration-sdk/.claude-plugin/plugin.json`)
  and the coding agent you use it with;
- your operating system and architecture;
- what you found, the steps to reproduce it, and what an attacker could do with it.

## What to expect

- We review every report, and respond to valid reports of issues that present a real risk to the plugin's users.
- Reports that don't present a real risk, including requests for payment before disclosure, may not receive a reply.
- For a valid report, we'll keep you informed while we investigate, and tell you when a fix is published.
- Please give us a reasonable time to fix the problem before you disclose it.

## Scope

This policy covers the `kochava-integration-sdk` plugin in this repository: its programs, skills and configuration.

## Supported versions

Only the latest published version of the plugin receives security fixes. Update with:

```
claude plugin marketplace update kochava-integration
claude plugin update kochava-integration-sdk@kochava-integration
```
