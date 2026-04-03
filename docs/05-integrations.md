# Chapter 5: Integrations

## What You'll Learn

- How to connect your AI assistant to Gmail, Calendar, Drive, Slack, Notion, and more
- The right permission levels for each service (least privilege)
- Test prompts to verify each integration works

---

## Before You Start

- You should have completed [Chapter 02](02-antigravity-setup.md) (Antigravity) or [Chapter 03](03-openclaw-setup.md) (OpenClaw)
- Read [Chapter 07 — Security Hardening](07-security-hardening.md) before connecting email or messaging services
- Use a dedicated Google account where possible

> **Least privilege principle:** Only request the permissions you actually need. Start with read-only access and upgrade later. If your agent only reads email, don't give it permission to send.

---

## Gmail

### What It Does

Your agent can read emails, search your inbox, and (optionally) draft or send messages.

### Setup — Antigravity

If you followed Chapter 02, Gmail is already connected via MCP. To verify:

1. Go to **Settings → Connections**
2. Confirm Gmail shows as "Connected"
3. Check the permission scope shows `gmail.readonly`

### Setup — OpenClaw

```bash
# Install the Gmail skill
openclaw skills install gmail
```

During installation, you'll be prompted to authenticate with Google OAuth. When asked for permissions:

- **Start with:** `gmail.readonly` (read-only)
- **Upgrade later to:** `gmail.send` (if you want the agent to draft/send emails)

### Test Prompts

```
Show me the subject lines of my 5 most recent emails.
```

```
Search my inbox for emails from [someone@example.com] in the last week.
```

### Permission Notes

| Permission | What It Allows | Recommendation |
|---|---|---|
| `gmail.readonly` | Read and search emails | Start here |
| `gmail.send` | Send emails on your behalf | Add only after testing |
| `gmail.modify` | Read, send, delete, and modify labels | Avoid for beginners |

> **Warning:** With `gmail.send`, a prompt injection attack (hidden instructions in an email) could cause your agent to send emails. See [Chapter 07](07-security-hardening.md) for defenses.

---

## Google Calendar

### What It Does

Your agent can check your schedule, find free time, create events, and reschedule meetings.

### Setup — Antigravity

Already connected if you followed Chapter 02.

### Setup — OpenClaw

```bash
openclaw skills install google-calendar
```

Grant **read and write** access during OAuth.

### Test Prompts

**Read test:**
```
What's on my calendar for tomorrow?
```

**Write test:**
```
Create a test event called "AI Test" tomorrow at 3pm for 30 minutes. Ask me to confirm first.
```

> After verifying, delete the test event manually.

### Permission Notes

| Permission | What It Allows | Recommendation |
|---|---|---|
| Read-only | View events | Minimum useful |
| Read + Write | View, create, modify events | Recommended |
| Full | Delete events, manage calendars | Not needed for most users |

---

## Google Drive

### What It Does

Your agent can search for documents, read their contents, and (optionally) create or edit files.

### Setup — Antigravity

Already connected if you followed Chapter 02.

### Setup — OpenClaw

```bash
openclaw skills install google-drive
```

Grant **read-only** access during OAuth.

### Test Prompts

```
Search my Google Drive for files with "budget" in the name.
```

```
What are the 5 most recently modified documents in my Drive?
```

### Permission Notes

Start with read-only. Write access lets the agent create and modify documents — only add this if you have a specific need.

---

## Slack

### What It Does

Your agent can read channel messages, search conversations, and draft messages. It should **never auto-send** without your confirmation.

### Setup — Antigravity

1. Go to **Settings → Connections → Add Connection**
2. Select **Slack**
3. Authorize with your Slack workspace
4. Select the channels the agent should have access to

### Setup — OpenClaw

```bash
openclaw skills install slack
```

When prompted, grant access to specific channels (not "all channels").

### Test Prompts

```
What are the most recent messages in #general?
```

```
Search Slack for messages about "quarterly review" from this week.
```

```
Draft a message to #general saying "Testing my AI assistant — please ignore!" but do NOT send it. Show me the draft first.
```

### Permission Notes

| Permission | What It Allows | Recommendation |
|---|---|---|
| Read channels | View messages in selected channels | Start here |
| Search | Search across conversations | Recommended |
| Post messages | Send messages to channels | Add later, with confirmation rules in SOUL.md |

> **Important:** Your SOUL.md should include the rule "Always confirm before sending any message." This prevents the agent from posting to Slack without your approval.

---

## Notion

### What It Does

Your agent can search your Notion workspace, read pages, and (optionally) create or update content.

### Setup — Antigravity

1. Go to **Settings → Connections → Add Connection**
2. Select **Notion**
3. Authorize with your Notion account
4. Select which pages/databases the agent can access

### Setup — OpenClaw

```bash
openclaw skills install notion
```

During OAuth, grant access to specific pages — not your entire workspace.

### Test Prompts

```
List my Notion pages updated in the last 7 days.
```

```
Search my Notion workspace for pages containing "project plan".
```

### Permission Notes

Grant access only to the specific pages or databases your agent needs. Notion's integration system lets you choose individual pages during setup.

---

## Apple Reminders (macOS Only)

### What It Does

Your agent can create and manage reminders in Apple's built-in Reminders app.

### Setup — OpenClaw

```bash
openclaw skills install apple-reminders
```

macOS will prompt you to grant access to Reminders. Click **Allow**.

> **Note:** This only works on macOS. For cross-platform task management, use Notion or a dedicated task app.

### Test Prompt

```
Create a reminder for tomorrow at 9am: "Review AI assistant setup."
```

---

## Things 3 (macOS Only)

### What It Does

Things 3 is a popular macOS/iOS task manager. Your agent can create tasks and manage your to-do list.

### Setup — OpenClaw

```bash
openclaw skills install things3
```

### Test Prompt

```
Add a task to Things 3: "Finish reading the security chapter" with a due date of tomorrow.
```

> **Note:** Things 3 is a paid app ($49.99 for macOS). Only install this integration if you already use Things 3.

---

## Web Search

### What It Does

Your agent can search the web and summarize results — useful for questions about current events, lookups, and research.

### Option A: Brave Search

```bash
openclaw skills install brave-search
```

You'll need a Brave Search API key (free tier available at [brave.com/search/api](https://brave.com/search/api)).

```bash
openclaw config set skills.brave_search.api_key "YOUR_BRAVE_API_KEY"
```

### Option B: SearXNG (Self-Hosted, Maximum Privacy)

SearXNG is a free, open-source meta-search engine you can run yourself. No API key needed, but requires Docker.

```bash
# Pull and run SearXNG
docker run -d --name searxng -p 8080:8080 searxng/searxng
```

```bash
# Point OpenClaw to your local instance
openclaw config set skills.web_search.provider "searxng"
openclaw config set skills.web_search.searxng_url "http://localhost:8080"
```

### Test Prompt

```
Search the web for "best practices for personal AI assistants 2026" and summarize the top 3 results.
```

---

## Integration Summary

| Integration | Antigravity | OpenClaw | Recommended Start Permission |
|---|---|---|---|
| Gmail | MCP (built-in) | Skill | Read-only |
| Google Calendar | MCP (built-in) | Skill | Read + Write |
| Google Drive | MCP (built-in) | Skill | Read-only |
| Slack | MCP | Skill | Read + Search |
| Notion | MCP | Skill | Selected pages only |
| Apple Reminders | Not available | Skill (macOS) | Full |
| Things 3 | Not available | Skill (macOS) | Full |
| Web Search | Built-in | Skill | N/A |

---

## Common Mistakes

1. **Granting too many permissions upfront.** Start with the minimum and upgrade as needed. It's easy to add permissions later — it's much harder to undo damage from over-permissioned agents.

2. **Forgetting to update SOUL.md after adding integrations.** Your SOUL.md should list only the tools you've actually installed. If you add Slack but don't list it in SOUL.md, the agent may not know it has access.

3. **Connecting your primary Google account.** Use a dedicated account for agent integrations. If something goes wrong, the blast radius is limited to the dedicated account.

---

## What's Next

- Want to customize your agent's personality and rules? Go to [Chapter 06 — SOUL.md and Agent Rules](06-soul-and-rules.md)
- **Haven't read security yet?** Go to [Chapter 07 — Security Hardening](07-security-hardening.md) — especially critical now that you've connected personal services.
