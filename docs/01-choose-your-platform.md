# Chapter 1: Choose Your Platform

## What You'll Learn

- How to decide between Google Antigravity and OpenClaw
- The key tradeoffs: cost, privacy, ease of use, and voice support
- That you can use both — they're not mutually exclusive

---

## Before You Start

No tools or installation needed for this chapter. Just read and decide.

---

## The 5-Question Decision Tree

Answer these questions in order. Your answers will point you to the right platform.

### Question 1: How important is privacy to you?

- **"I'm fine with Google handling my data"** → Leans Antigravity
- **"I want to control where my data goes"** → Leans OpenClaw

### Question 2: Do you live inside Google Workspace?

- **"Yes — Gmail, Google Calendar, and Drive are my daily tools"** → Leans Antigravity
- **"I use a mix of tools, or prefer non-Google options"** → Leans OpenClaw

### Question 3: How comfortable are you with the terminal?

- **"I know how to open it but that's about it"** → Leans Antigravity
- **"I can run commands and edit config files"** → Either works

### Question 4: Do you want mobile voice access via Telegram?

- **"Yes — I want to talk to my assistant from my phone"** → Leans OpenClaw
- **"Desktop is fine"** → Either works

### Question 5: What's your budget?

- **"Free or as cheap as possible"** → Antigravity (free with Gemini 3 Pro) or OpenClaw with Haiku ($)
- **"I'll pay for better quality"** → OpenClaw with Sonnet ($$$$) or Opus ($$$$$)

### Your Result

| Mostly Antigravity answers | Mostly OpenClaw answers | Mixed |
|---|---|---|
| Start with [Chapter 02](02-antigravity-setup.md) | Start with [Chapter 03](03-openclaw-setup.md) | Try Antigravity first (easier), then add OpenClaw later |

---

## Side-by-Side Comparison

| Feature | Google Antigravity | OpenClaw |
|---|---|---|
| **Cost** | Free (Gemini 3 Pro). Charges apply if you switch to Claude or GPT. | Free software. Model costs vary: Haiku ~$1/mo, Sonnet ~$15/mo, Opus ~$40/mo |
| **Setup time** | ~15 minutes | ~30–45 minutes |
| **Installation** | Browser-based download | Terminal-based install + daemon |
| **AI model** | Gemini 3 Pro (default, free). Can switch to Claude Sonnet or GPT (paid). | Your choice: Haiku, Sonnet, Opus, or others |
| **Google Workspace** | Native MCP integration (Gmail, Calendar, Drive) | Via skills (same features, more setup) |
| **Slack** | Via MCP server | Via skill |
| **Notion** | Via MCP server | Via skill |
| **Voice input** | Browser Web Audio API | Telegram voice notes, Whisper STT, Talk Mode |
| **Voice output** | Browser TTS | ElevenLabs TTS, system TTS |
| **Mobile access** | Browser on phone (limited) | Telegram (full featured) |
| **Privacy** | Data processed through Google servers | Self-hosted gateway; you control routing |
| **Security maturity** | Google's infrastructure + review policies | Community-audited; CVE-2026-25253 patched in 2026.1.29 |
| **Customization** | Moderate (MCP servers, review policies) | High (config files, skills, custom tools) |
| **Terminal access** | Agent can run terminal commands (with review) | Agent can run terminal commands (with review) |
| **Best for** | Beginners, Google-heavy users | Privacy-focused users, tinkerers, mobile-first users |

---

## Can I Use Both?

Yes. They solve the same problem in different ways, and they don't conflict. Some people use:

- **Antigravity** at their desk for Google Workspace tasks
- **OpenClaw** on their phone via Telegram for on-the-go voice commands

If you go this route, set up Antigravity first (it's easier), then add OpenClaw when you're ready for more control.

---

## Common Mistakes

1. **Overthinking the choice.** Both platforms work well. Pick one, try it for a week, and switch if it doesn't fit. Nothing you set up is permanent.

2. **Assuming "free" means no costs.** Antigravity is free with Gemini 3 Pro, but switching models costs money. OpenClaw is free software, but the AI models you connect to it are not (except Haiku at very low usage).

3. **Skipping security.** Whichever platform you choose, read [Chapter 07 — Security Hardening](07-security-hardening.md) before connecting your email or calendar. This is not optional.

---

## What's Next

- Chose Antigravity? Go to [Chapter 02 — Google Antigravity Setup](02-antigravity-setup.md)
- Chose OpenClaw? Go to [Chapter 03 — OpenClaw Setup](03-openclaw-setup.md)
