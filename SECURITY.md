# Security Policy

## Reporting a Vulnerability

If you discover a security issue in the recommendations, scripts, or configurations in this guide, please report it responsibly.

**Do NOT open a public GitHub issue for security vulnerabilities.**

Instead, email: **[your-email@example.com]** (replace this with your actual contact)

Please include:
- A description of the vulnerability
- Which chapter or script is affected
- Steps to reproduce the issue
- Any potential impact

We will acknowledge your report within 48 hours and aim to publish a fix within 7 days.

## Scope

This security policy covers:
- Configuration recommendations in this guide
- Shell scripts in the `scripts/` directory
- SOUL.md templates in the `prompts/` directory
- Any commands or code blocks in the documentation

This policy does **not** cover vulnerabilities in third-party software (OpenClaw, Google Antigravity, ElevenLabs, etc.). Please report those to their respective maintainers.

## Known Security Considerations

- **CVE-2026-25253** (OpenClaw, CVSS 8.8): Fixed in version 2026.1.29. Chapter 07 documents this and the required upgrade path.
- **Prompt injection via email**: Documented in Chapter 07. Attackers can embed hidden instructions in emails that the agent may follow. The guide covers mitigations.
- **API key exposure**: Chapter 07 covers safe storage practices and includes `scripts/verify-security.sh` to scan for accidentally committed secrets.

## Best Practices Reminder

Before connecting your AI assistant to personal accounts:
1. Read [Chapter 07 — Security Hardening](docs/07-security-hardening.md) in full
2. Run `scripts/verify-security.sh` before every git commit
3. Use a dedicated Google account for agent integrations
4. Start with read-only permissions and upgrade only as needed
