# Chapter 4: Voice Input

## What You'll Learn

- Three ways to add voice input to your AI assistant
- How to configure each option, from easiest to highest quality
- Estimated costs for each approach

---

## Before You Start

You'll need one of the following, depending on which approach you choose:

| Approach | Platform | What You Need | Cost |
|---|---|---|---|
| **A. Telegram Voice Notes** | OpenClaw | A working OpenClaw + Telegram setup (Chapter 03) | Free (included) |
| **B. Whisper + ElevenLabs** | OpenClaw | ElevenLabs account (free tier available) | ~$2–5/month |
| **C. Talk Mode** | OpenClaw | Mac with OpenClaw desktop node | Free (included) |
| **D. Browser Audio** | Antigravity | Antigravity running in a Chromium browser | Free (included) |

> **Recommendation:** Start with Approach A (Telegram voice notes). It works out of the box with zero extra setup. Upgrade to B or C later if you want better quality.

---

## Approach A: Telegram Voice Notes (Easiest)

This is the simplest way to talk to your AI assistant. No extra setup required — if you completed [Chapter 03](03-openclaw-setup.md), voice input already works.

### How It Works

1. Open Telegram and go to your bot's chat
2. Hold the microphone button and speak
3. Release to send the voice note
4. OpenClaw auto-detects the audio, transcribes it using the configured STT (speech-to-text) provider, and treats the transcript as a typed message
5. The agent responds with text

Slash commands work with voice too — if you say "/search latest news", the agent will run the search command.

### Enable Transcript Echo

By default, the agent processes your voice note silently. To see what it heard (useful for catching transcription errors), enable echo mode.

Edit your OpenClaw config file at `~/.openclaw/config.json` and add:

```json
{
  "tools": {
    "media": {
      "audio": {
        "echoTranscript": true,
        "echoFormat": "I heard: {transcript}"
      }
    }
  }
}
```

Now when you send a voice note, the bot will first reply with something like:

> I heard: What's on my calendar today?

...and then answer the question.

### Verify It Worked

Send a voice note to your bot saying: "What time is it?"

You should get a text response within a few seconds. If echo is enabled, you'll also see the transcript.

---

## Approach B: Whisper STT + ElevenLabs TTS (Best Quality)

This approach gives you:
- **Better transcription** using OpenAI's Whisper model
- **Voice responses** using ElevenLabs' natural-sounding text-to-speech

### Step 1: Sign Up for ElevenLabs

Go to [elevenlabs.io](https://elevenlabs.io) and create a free account.

The free tier gives you **10,000 characters per month** of text-to-speech — enough for light personal use.

### Step 2: Get Your API Key

1. Log into ElevenLabs
2. Click your profile icon → **Profile + API key**
3. Copy the API key

> **Do not paste this key into any file you'll commit to Git.** Store it as an environment variable. See [Chapter 07](07-security-hardening.md) for details.

### Step 3: Choose a Voice

1. In ElevenLabs, go to **Voices**
2. Browse or search for a voice you like
3. Click on the voice and copy its **Voice ID** from the URL or settings panel

### Step 4: Configure OpenClaw

```bash
# Set the Whisper model for speech-to-text
openclaw config set sag.whisper_model "base"
```

```bash
# Set your ElevenLabs API key
openclaw config set sag.elevenlabs_api_key "YOUR_KEY_HERE"
```

```bash
# Set your preferred voice
openclaw config set sag.elevenlabs_voice_id "YOUR_VOICE_ID"
```

Replace `YOUR_KEY_HERE` and `YOUR_VOICE_ID` with your actual values.

> **Whisper model sizes:** `base` is a good default. Options range from `tiny` (fastest, least accurate) to `large` (slowest, most accurate). For personal use, `base` or `small` is usually enough.

### Step 5: Restart the Gateway

```bash
openclaw gateway start
```

### What Just Happened

- **Whisper** now handles speech-to-text (your voice → text the agent can read)
- **ElevenLabs** now handles text-to-speech (agent's text response → audio you hear)

### Cost Estimate

| Usage Level | Whisper (STT) | ElevenLabs (TTS) | Total |
|---|---|---|---|
| Light (5 min/day) | ~$0.50/mo | Free tier | ~$0.50/mo |
| Moderate (15 min/day) | ~$1.50/mo | ~$2/mo | ~$3.50/mo |
| Heavy (30+ min/day) | ~$3/mo | ~$5/mo | ~$8/mo |

### Verify It Worked

Send a voice note to your Telegram bot. You should:
1. See a text transcript of what you said (if echo is enabled)
2. Get a text response from the agent
3. Get an audio response you can play

If you only get text (no audio), double-check your ElevenLabs API key and voice ID.

---

## Approach C: Talk Mode (Desktop, Full Duplex)

Talk Mode turns your Mac into a full voice conversation interface — you speak, the agent listens and responds with audio, like a phone call.

### Requirements

- macOS (Talk Mode uses macOS audio APIs)
- OpenClaw desktop node installed
- Gateway running

### Step 1: Enable Talk Mode

```bash
openclaw config set talkmode.enabled true
```

### Step 2: (Optional) Set Up Voice Wake

Voice Wake lets you activate the assistant by saying a wake word, like "Hey assistant."

```bash
openclaw config set talkmode.wake_word "hey assistant"
```

> **Privacy note:** When Voice Wake is enabled, your Mac's microphone is always listening for the wake word. The audio is processed locally — it's not sent to any server until the wake word is detected. If this makes you uncomfortable, skip this step and activate Talk Mode manually.

### Step 3: Start Talk Mode

```bash
openclaw talkmode start
```

Or, if using the desktop node, click the microphone icon.

### Verify It Worked

Say "Hey assistant, what time is it?" (or click the microphone and speak).

You should hear a spoken response.

---

## Approach D: Browser Audio (Antigravity)

If you're using Google Antigravity, voice input uses the browser's built-in Web Audio API.

### How to Enable

1. Open Antigravity in Chrome (or any Chromium-based browser)
2. Open the **Control UI**
3. Click the **microphone icon** in the input area
4. Your browser will ask for microphone permission — click **Allow**
5. Speak your prompt and click **Stop** or wait for auto-detection

### What Just Happened

The browser captures your audio, sends it to Google's speech recognition service, converts it to text, and passes it to the agent as a regular text prompt.

### Verify It Worked

Click the microphone, say "What's on my calendar today?", and wait for the transcription to appear in the input field. The agent should respond normally.

> **Note:** This only works in the browser. There's no mobile voice option for Antigravity — for mobile voice, use OpenClaw with Telegram (Approach A).

---

## Common Mistakes

1. **Voice notes not transcribing in Telegram.** Check that:
   - The gateway is running (`openclaw gateway start`)
   - Your OpenClaw version is 2026.1.29+ (`openclaw --version`)
   - The audio file isn't too large (Telegram limits voice notes to ~60 seconds by default)

2. **ElevenLabs responses not playing.** Verify your API key and voice ID:
   ```bash
   openclaw config get sag.elevenlabs_api_key
   openclaw config get sag.elevenlabs_voice_id
   ```
   If either is blank or wrong, re-set them with `openclaw config set`.

3. **Browser microphone not working in Antigravity.** Make sure you're using Chrome or a Chromium-based browser. Safari has limited Web Audio API support. Also check that you granted microphone permission — look for the camera/mic icon in the address bar.

---

## What's Next

- Ready to connect more tools? Go to [Chapter 05 — Integrations](05-integrations.md)
- Want to define your agent's personality? Go to [Chapter 06 — SOUL.md and Agent Rules](06-soul-and-rules.md)
