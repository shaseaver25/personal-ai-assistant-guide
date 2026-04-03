# Personal AI Assistant Guide

A step-by-step, beginner-friendly textbook for setting up your own personal AI assistant using **Google Antigravity** or **OpenClaw** (or both). Covers voice input, key integrations, security hardening, and cost control.

---

## Who This Is For

You've heard about AI assistants that can read your email, manage your calendar, and answer questions about your files — but you've never set one up yourself. This guide walks you through every step, from installation to security hardening, assuming only that you know how to open a terminal.

## Prerequisites

Before you start, make sure you have:

- A Mac, Windows, or Linux computer
- A Google account (Gmail)
- A terminal app (Terminal on macOS, PowerShell on Windows, or any Linux terminal)
- About 1–2 hours for initial setup
- (Optional) A Telegram account for mobile voice access

## Quick Start

Already comfortable with the command line? Here's the fastest path:

1. **Pick your platform** — Read [Chapter 01](docs/01-choose-your-platform.md) or just decide:
   - Want free + easy? Go with [Google Antigravity](docs/02-antigravity-setup.md)
   - Want privacy + control? Go with [OpenClaw](docs/03-openclaw-setup.md)
2. **Follow the setup chapter** for your platform (Chapters 02 or 03)
3. **Read Chapter 07 (Security)** before connecting email or calendar — this is not optional
4. **Add integrations** from [Chapter 05](docs/05-integrations.md)
5. **Set up your SOUL.md** from [Chapter 06](docs/06-soul-and-rules.md)

## Table of Contents

| Chapter | Title | What It Covers |
|---------|-------|----------------|
| [00](docs/00-introduction.md) | Introduction | What AI agents are, glossary of terms |
| [01](docs/01-choose-your-platform.md) | Choose Your Platform | Decision tree and comparison table |
| [02](docs/02-antigravity-setup.md) | Google Antigravity Setup | Install, sign in, connect Google Workspace |
| [03](docs/03-openclaw-setup.md) | OpenClaw Setup | Install, configure, connect Telegram |
| [04](docs/04-voice-input.md) | Voice Input | Telegram voice, Whisper + ElevenLabs, Talk Mode |
| [05](docs/05-integrations.md) | Integrations | Gmail, Calendar, Drive, Slack, Notion, and more |
| [06](docs/06-soul-and-rules.md) | SOUL.md and Agent Rules | Personality, rules, and templates |
| [07](docs/07-security-hardening.md) | Security Hardening | API keys, permissions, prompt injection defense |
| [08](docs/08-cost-control.md) | Cost Control | Model costs, token budgets, monitoring |
| [09](docs/09-troubleshooting.md) | Troubleshooting | Common errors and fixes |

## Additional Resources

- [Soul Templates](prompts/soul-templates/) — ready-to-use SOUL.md files
- [Starter Prompts](prompts/starter-prompts.md) — test prompts for each integration
- [Utility Scripts](scripts/) — version checks, security scans, context trimming

## Contributing

Contributions are welcome! If you find an error, have a better explanation, or want to add a new integration:

1. Fork this repository
2. Create a branch (`git checkout -b fix/your-fix-name`)
3. Make your changes
4. Submit a pull request

Please keep the same tone and structure as the existing chapters. All commands must be tested and copy-pasteable.

## Security

This guide takes security seriously. Before connecting your AI assistant to any personal accounts, **read [Chapter 07 — Security Hardening](docs/07-security-hardening.md)**.

If you discover a security issue with this guide's recommendations, please see [SECURITY.md](SECURITY.md) for responsible disclosure instructions.

## License

This project is licensed under the MIT License.

```
MIT License

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
