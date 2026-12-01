# Security Policy

## Reporting a vulnerability

Kochava takes the security of our software seriously. If you believe you have found a security
vulnerability in this plugin—or in any other Kochava product—please report it to us at
**security-notices@kochava.com**.

We review all submissions and will respond to valid reports of issues that pose a demonstrable
security risk to users. Please note that submissions that do not adequately describe an issue that
presents a valid security impact, as well as any requests for compensation or payment prior to
disclosure, will not receive a response.

Please include:

- the plugin version (`version` in `plugins/kochava-integration-sdk/.claude-plugin/plugin.json`)
  and the coding agent you use it with;
- your operating system and architecture;
- what you found, the steps to reproduce it, and what an attacker could do with it.

Don't open a public issue or discuss it publicly until we've had a chance to fix it.

## Supported versions

Only the latest published version of the plugin receives security fixes. Update with:

```
claude plugin marketplace update kochava-integration
claude plugin update kochava-integration-sdk@kochava-integration
```
