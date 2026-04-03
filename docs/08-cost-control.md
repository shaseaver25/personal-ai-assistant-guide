# Chapter 8: Cost Control

## What You'll Learn

- What drives token costs and how to minimize them
- The model cost ladder from cheapest to most expensive
- How to monitor and estimate your monthly spending

---

## Before You Start

No tools needed for this chapter — just an understanding of which platform and model you're using.

---

## What Costs Money?

Every time you interact with your AI assistant, you're paying for **tokens**. A token is roughly 0.75 words. You pay for tokens in two directions:

1. **Input tokens** — everything sent to the model: your message + SOUL.md + context + tool results
2. **Output tokens** — everything the model writes back to you

The more you send and the more the model writes, the more it costs.

### The Three Cost Drivers

| Driver | What It Is | How to Control It |
|---|---|---|
| **Model choice** | Bigger models cost more per token | Use Haiku for routine tasks, Sonnet for complex reasoning |
| **Context size** | SOUL.md + tools + conversation history sent with every message | Keep SOUL.md under 1KB, clear old sessions |
| **Heartbeat frequency** | Some configs ping the model periodically to check for updates | Disable if not needed |

---

## The Model Cost Ladder

### OpenClaw (Anthropic Models)

| Model | Input Cost | Output Cost | Monthly Estimate* | Best For |
|---|---|---|---|---|
| **Haiku** (`anthropic/claude-haiku-4-5-20251001`) | $0.80/M tokens | $4/M tokens | ~$1–3/mo | Daily tasks, quick lookups, simple questions |
| **Sonnet** | $3/M tokens | $15/M tokens | ~$10–20/mo | Complex reasoning, writing, analysis |
| **Opus** | $15/M tokens | $75/M tokens | ~$30–60/mo | Difficult tasks requiring deep reasoning |

*Estimates based on ~50 messages/day with a lean SOUL.md.

> **Start with Haiku.** It handles 80% of personal assistant tasks well. Upgrade to Sonnet only for tasks where Haiku clearly struggles (complex analysis, long-form writing).

### Antigravity

| Model | Cost | Notes |
|---|---|---|
| **Gemini 3 Pro** | **Free** | Default model, no charges |
| Claude Sonnet (via API key) | Same as OpenClaw pricing | Charges to your Anthropic account |
| GPT-4 (via API key) | Varies | Charges to your OpenAI account |

> **Stick with Gemini 3 Pro** unless you have a specific reason to switch. It's free and capable enough for most personal assistant tasks.

---

## Keeping SOUL.md Lean

Your SOUL.md is sent with **every single message**. A 2,000-word SOUL.md means you pay for 2,000 extra input tokens on every interaction.

### Size Targets

| SOUL.md Size | Tokens | Monthly Cost (Haiku, 50 msgs/day) | Verdict |
|---|---|---|---|
| 200 words (~1KB) | ~270 tokens | ~$0.30/mo | Ideal |
| 500 words (~2.5KB) | ~670 tokens | ~$0.80/mo | Acceptable |
| 1,000 words (~5KB) | ~1,340 tokens | ~$1.60/mo | Too big — trim it |
| 2,000 words (~10KB) | ~2,700 tokens | ~$3.25/mo | Way too big |

Check your current size:

```bash
./scripts/trim-context-files.sh
```

### Tips to Trim

- Remove blank lines and comments
- Use short, direct sentences ("Confirm before sending emails" not "Please always make sure to ask me before you send any email messages")
- Only list tools you've actually installed
- Remove preferences that the agent handles fine without being told

---

## Disable Heartbeat (If Not Needed)

Some OpenClaw configurations include a **heartbeat** — a periodic ping that checks for new messages or events. Each heartbeat costs tokens.

> **Known issue:** The `heartbeat.enabled` key is not a valid schema key in some OpenClaw versions. The workaround is to set the heartbeat interval to a very high value:

```bash
openclaw config set heartbeat.interval_seconds 86400
```

This sets the heartbeat to once per day (86,400 seconds) instead of every few minutes.

> **When you need heartbeat:** If you want your agent to proactively check for new emails or calendar changes without you asking, keep the heartbeat on but set it to a reasonable interval (e.g., 300 seconds = 5 minutes). Just know it costs tokens each time.

---

## Monitor Your Costs

### OpenClaw Dashboard

```bash
openclaw dashboard
```

This shows:
- Total tokens used today/this week/this month
- Cost breakdown by model
- Most expensive sessions

### Anthropic Console

Log into [console.anthropic.com](https://console.anthropic.com) and check the **Usage** tab for a detailed breakdown.

### Set a Budget Alert

```bash
# Set a monthly budget cap (in USD)
openclaw config set billing.monthly_cap 10.00
```

When you approach the cap, OpenClaw will warn you. When you hit it, the agent will stop responding until the next billing cycle.

---

## Monthly Cost Estimator

Use this table to estimate your monthly cost based on usage patterns:

| Usage Pattern | Messages/Day | Model | SOUL.md Size | Heartbeat | Est. Monthly Cost |
|---|---|---|---|---|---|
| **Light** | 10–20 | Haiku | 200 words | Off | $0.50–1.50 |
| **Moderate** | 30–50 | Haiku | 200 words | Off | $1.50–3.00 |
| **Moderate + Voice** | 30–50 | Haiku | 200 words | Off | $3.00–5.00* |
| **Heavy** | 50–100 | Haiku | 500 words | 5 min | $5.00–10.00 |
| **Power User** | 50–100 | Sonnet | 500 words | 5 min | $15.00–25.00 |
| **Antigravity (free)** | Any | Gemini 3 Pro | Any | N/A | $0.00 |

*Voice costs include Whisper STT (~$0.50–1.50/mo) and ElevenLabs TTS (~$2–5/mo).

---

## Cost-Saving Strategies

1. **Use Haiku by default, Sonnet on demand.** Most personal assistant tasks (calendar checks, email summaries, quick questions) work fine with Haiku.

2. **Keep SOUL.md under 1KB.** This is the easiest win. Check with `./scripts/trim-context-files.sh`.

3. **Clear old sessions.** Long conversation histories inflate context size. Delete sessions you don't need:
   ```bash
   rm ~/.openclaw/sessions.json
   ```

4. **Disable heartbeat if you don't need proactive alerts.** Each heartbeat is a paid API call.

5. **Use Antigravity for Google tasks.** If your main needs are Gmail + Calendar + Drive, Antigravity with Gemini 3 Pro is free.

6. **Set a monthly budget cap.** Prevents surprise bills from runaway sessions or configuration errors.

---

## What Just Happened

You now understand:
- Tokens are the unit of cost, driven by model choice, context size, and heartbeat frequency
- Haiku is the cheapest Anthropic model (~$1–3/month for typical use)
- Gemini 3 Pro on Antigravity is free
- SOUL.md size directly impacts every interaction's cost
- Budget caps and dashboards help you stay in control

---

## Common Mistakes

1. **Leaving the model set to Sonnet or Opus from testing.** If you tested with a bigger model and forgot to switch back, you could be paying 10–50x more than necessary. Verify:
   ```bash
   openclaw config get agents.defaults.model.primary
   ```

2. **Not clearing sessions after changing models.** Old sessions keep using (and charging for) the old model. Delete `~/.openclaw/sessions.json` after any model change.

3. **High cost on failed or empty sessions.** This is a known anomaly with some OpenClaw versions — sessions that error out can still generate token charges. Monitor your usage dashboard and report if you see unexplained costs.

---

## What's Next

- Having issues? Go to [Chapter 09 — Troubleshooting](09-troubleshooting.md)
- Want to review security? Go back to [Chapter 07 — Security Hardening](07-security-hardening.md)
