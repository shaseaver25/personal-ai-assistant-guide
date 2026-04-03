# Chapter 3: OpenClaw Setup

## What You'll Learn

- How to install OpenClaw and run the onboarding process
- How to set up Telegram as your interface
- How to configure the AI model and verify your setup

---

## Before You Start

You'll need:
- A Mac, Windows, or Linux computer
- A terminal app (Terminal on macOS, PowerShell on Windows)
- A Telegram account (free — download from [telegram.org](https://telegram.org))
- About 30–45 minutes
- An Anthropic API key (for the AI model) — get one at [console.anthropic.com](https://console.anthropic.com)

> **Security note:** Read [Chapter 07](07-security-hardening.md) before connecting any personal accounts. Store your API key using environment variables — never paste it into config files directly.

---

## Step 1: Install OpenClaw

**macOS (Homebrew):**
```bash
brew install openclaw
```

**macOS / Linux (direct):**
```bash
curl -fsSL https://get.openclaw.dev | bash
```

**Windows (PowerShell):**
```powershell
winget install OpenClaw.OpenClaw
```

---

## Step 2: Run Onboarding

The onboarding wizard sets up OpenClaw's background service (the **daemon**) and creates your configuration files.

```bash
openclaw onboard --install-daemon
```

This command does three things:
1. Creates the config directory at `~/.openclaw/`
2. Installs the **gateway** — a background process that keeps your agent running
3. Walks you through initial model and channel setup

Follow the prompts on screen. When asked for your Anthropic API key, paste it in.

> **What's a daemon?** A daemon is a program that runs in the background. The OpenClaw daemon keeps your agent connected to Telegram even when you close the terminal.

---

## Step 3: Set Up Telegram

You'll create a Telegram bot that serves as your agent's "face" on Telegram.

### Create a bot with BotFather

1. Open Telegram and search for **@BotFather**
2. Send this message:

```
/newbot
```

3. BotFather will ask for a name. Type something like:

```
My AI Assistant
```

4. BotFather will ask for a username. It must end in `bot`:

```
myname_ai_bot
```

5. BotFather will give you a **bot token** — a long string like `7234567890:AAH1234abcd5678efgh`. **Copy this token.**

> **Do not share this token with anyone.** It's the password to your bot. See [Chapter 07](07-security-hardening.md) for secure storage.

### Connect the bot to OpenClaw

```bash
openclaw config set channels.telegram.bot_token "YOUR_BOT_TOKEN_HERE"
```

Replace `YOUR_BOT_TOKEN_HERE` with the token BotFather gave you.

### Start a conversation

Open Telegram and search for your bot's username (the one ending in `_bot`). Send it any message — this establishes the connection.

---

## Step 4: Set the AI Model

For cost control, start with **Haiku** — Anthropic's fastest and cheapest model.

```bash
openclaw config set agents.defaults.model.primary "anthropic/claude-haiku-4-5-20251001"
```

> **Cost ladder:** Haiku costs ~$1/month for typical personal use. Sonnet costs ~$15/month. Opus costs ~$40/month. Start cheap and upgrade if you need better reasoning. See [Chapter 08](08-cost-control.md) for details.

---

## Step 5: Verify Your Version

OpenClaw version **2026.1.29** patched a critical security vulnerability (CVE-2026-25253, CVSS 8.8). Make sure you're running this version or later.

```bash
openclaw --version
```

You should see `2026.1.29` or a higher number. If not:

```bash
openclaw update
```

> **Why this matters:** Versions before 2026.1.29 had a vulnerability that could let attackers execute commands through your agent. See [Chapter 07](07-security-hardening.md) for the full explanation.

You can also use the script included in this guide:

```bash
./scripts/check-openclaw-version.sh
```

---

## Step 6: Delete Old Sessions

If you changed the model after creating sessions, old sessions may still use the previous model. Clear them:

First, see what sessions exist:

```bash
cat ~/.openclaw/sessions.json | jq 'keys'
```

> **What's `jq`?** It's a tool for reading JSON files in the terminal. If you don't have it, install it:
> - macOS: `brew install jq`
> - Linux: `sudo apt install jq`
> - Windows: `winget install jqlang.jq`

If you see old sessions, delete the sessions file to start fresh:

```bash
rm ~/.openclaw/sessions.json
```

> This only deletes conversation history — your configuration and bot token are safe.

---

## Step 7: Start the Gateway

The gateway is the background process that connects your agent to Telegram.

```bash
openclaw gateway start
```

You should see output confirming the gateway is running and connected to your Telegram bot.

---

## What Just Happened

You've installed OpenClaw with:
- A **Telegram bot** as your interface (you can message it from your phone)
- **Claude Haiku** as the AI model (fast and cheap)
- A **gateway** running in the background to keep everything connected
- A verified secure version (2026.1.29+)

---

## Verify It Worked

Open Telegram and send your bot this message:

```
Hello! What can you do?
```

The bot should respond within a few seconds. If it does, your setup is complete.

Try one more:

```
What model are you using?
```

It should confirm it's running Haiku (or whichever model you configured).

> **No response?** See [Chapter 09 — Troubleshooting](09-troubleshooting.md).

---

## Common Mistakes

1. **Not updating to version 2026.1.29.** Older versions have a critical security vulnerability. Always run `openclaw --version` after installation.

2. **Forgetting to delete old sessions after changing models.** If you switch from Sonnet to Haiku but don't clear sessions, existing conversations keep using (and charging for) Sonnet.

3. **Pasting the bot token directly into a config file you'll commit to Git.** Use the `openclaw config set` command (which stores it in `~/.openclaw/`), and make sure `openclaw.json` is in your `.gitignore`.

---

## What's Next

- Want voice input via Telegram? Go to [Chapter 04 — Voice Input](04-voice-input.md)
- Want to connect Gmail, Calendar, Slack? Go to [Chapter 05 — Integrations](05-integrations.md)
- Want to define your agent's personality? Go to [Chapter 06 — SOUL.md and Agent Rules](06-soul-and-rules.md)
- **Read [Chapter 07 — Security Hardening](07-security-hardening.md) before connecting any personal accounts.** This is not optional.
