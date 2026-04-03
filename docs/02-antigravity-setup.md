# Chapter 2: Google Antigravity Setup

## What You'll Learn

- How to install and configure Google Antigravity
- How to connect it to your Google Workspace (Gmail, Calendar, Drive)
- How to verify everything works with a test prompt

---

## Before You Start

You'll need:
- A Google account (Gmail)
- A Mac, Windows, or Linux computer
- About 15 minutes
- An internet connection

> **Security note:** Read [Chapter 07](07-security-hardening.md) before connecting your email. Consider using a dedicated Google account for agent access instead of your primary one.

---

## Step 1: Download Antigravity

Open your browser and go to:

```
https://antigravity.google/download
```

Download the installer for your operating system:

| OS | What to download |
|---|---|
| macOS | `.dmg` file |
| Windows | `.exe` installer |
| Linux | `.deb` or `.AppImage` |

---

## Step 2: Install

**macOS:**
```bash
# Open the downloaded .dmg file
open ~/Downloads/Antigravity*.dmg
```

Then drag the Antigravity icon into your Applications folder.

**Windows:**

Double-click the `.exe` file and follow the installation wizard.

**Linux (Debian/Ubuntu):**
```bash
sudo dpkg -i ~/Downloads/antigravity*.deb
```

---

## Step 3: First Launch

Open Antigravity from your Applications folder (macOS), Start Menu (Windows), or app launcher (Linux).

You'll see a welcome screen. Click **Get Started**.

---

## Step 4: Sign In with Gmail

Click **Sign in with Google** and log in with your Google account.

> **Tip:** If you created a dedicated Google account for agent access (recommended in Chapter 07), use that account here — not your primary Gmail.

---

## Step 5: Choose Agent-Assisted Mode

Antigravity will ask you to pick an execution mode. You'll see options like:

- **Always Proceed** — the agent runs commands without asking
- **Agent-assisted** — the agent shows you what it wants to do and waits for approval
- **Manual** — you control everything

**Choose "Agent-assisted."**

> **Why this matters:** "Always Proceed" lets the agent run terminal commands, send emails, and modify files without asking you first. For a beginner, this is dangerous. Agent-assisted mode means the agent will always show you what it's about to do and wait for your "OK" before executing.

---

## Step 6: Select Your AI Model

Antigravity supports multiple AI models. For your first setup, choose:

**Gemini 3 Pro** (recommended)

This is Google's model and it's **free** to use with Antigravity.

> **Cost alert:** If you switch to Claude Sonnet or GPT-4, Antigravity will use your API credits for those providers. Stick with Gemini 3 Pro until you have a reason to switch. See [Chapter 08 — Cost Control](08-cost-control.md) for pricing details.

---

## Step 7: Connect Google Workspace via MCP

MCP (Model Context Protocol) is how Antigravity connects to external services. You'll set up three connections:

### Gmail

1. In Antigravity, go to **Settings → Connections**
2. Click **Add Connection → Gmail**
3. A Google OAuth screen will appear asking for permissions
4. Select **Read-only access** for now

> **Least privilege:** Start with read-only. You can upgrade to send-access later after you've tested everything and read Chapter 07.

### Google Calendar

1. Click **Add Connection → Google Calendar**
2. Grant **Read and Write** access (so the agent can check and create events)
3. Click **Allow**

### Google Drive

1. Click **Add Connection → Google Drive**
2. Grant **Read-only** access
3. Click **Allow**

---

## What Just Happened

You've installed Antigravity, signed in with Google, and connected three services:

- **Gmail** — the agent can now read your emails (but not send them)
- **Google Calendar** — the agent can read your events and create new ones
- **Google Drive** — the agent can search and read your documents

The agent runs in Agent-assisted mode, meaning it will always ask before taking action.

---

## Verify It Worked

Type this prompt into Antigravity:

```
What's on my calendar for today?
```

If everything is connected correctly, the agent will list your calendar events for today.

Try one more:

```
Show me the subject lines of my 3 most recent emails.
```

If both work, your setup is complete.

> **Didn't work?** See [Chapter 09 — Troubleshooting](09-troubleshooting.md).

---

## Common Mistakes

1. **Choosing "Always Proceed" mode.** This lets the agent run commands without your approval. Switch to Agent-assisted mode in Settings → Execution Mode.

2. **Switching to Claude or GPT without realizing it costs money.** Gemini 3 Pro is free. Claude Sonnet and GPT-4 charge per token via your API key. Check your model selection in Settings → Model.

3. **Using your primary Google account.** If the agent misbehaves, it has access to your real email and calendar. A dedicated account limits the blast radius. See [Chapter 07](07-security-hardening.md).

---

## What's Next

- Want to add voice input? Go to [Chapter 04 — Voice Input](04-voice-input.md)
- Want to add more integrations? Go to [Chapter 05 — Integrations](05-integrations.md)
- Want to set up your agent's personality? Go to [Chapter 06 — SOUL.md and Agent Rules](06-soul-and-rules.md)
- **Haven't read the security chapter yet?** Go to [Chapter 07 — Security Hardening](07-security-hardening.md) — seriously, read it before connecting more services.
