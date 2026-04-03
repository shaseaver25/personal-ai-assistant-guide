# Chapter 0: Introduction

## What You'll Learn

- The difference between a chatbot and an AI agent
- What you'll build by the end of this guide
- Key terms you'll see throughout every chapter

---

## Chatbot vs. AI Agent

You've probably used a chatbot before — you type a question, it types back an answer. That's it. The conversation starts and ends in a text box.

An **AI agent** is different. It can:

- **Read your email** and summarize what's important
- **Check your calendar** and warn you about conflicts
- **Search your files** for a document you vaguely remember
- **Take actions** like drafting a reply, creating a calendar event, or sending a Slack message
- **Use voice** so you can talk to it instead of typing

Think of a chatbot as a reference desk librarian. An AI agent is more like a personal assistant who has access to your desk, your filing cabinet, and your phone — and who asks before touching anything important.

## What You'll Build

By the end of this guide, you'll have a personal AI assistant that:

1. Runs on your computer or phone (via Telegram)
2. Connects to your Gmail, Calendar, and Drive
3. Accepts voice commands
4. Follows rules you define (like "always ask before sending")
5. Is locked down against common security threats

You'll set this up using one (or both) of two platforms:

- **Google Antigravity** — a free, browser-based option that connects naturally to Google Workspace
- **OpenClaw** — an open-source, privacy-focused option with more customization and Telegram integration

## Antigravity vs. OpenClaw at a Glance

| | Google Antigravity | OpenClaw |
|---|---|---|
| **Cost** | Free (with Gemini 3 Pro) | Free software; pay for AI model usage |
| **Setup difficulty** | Easy (browser-based) | Moderate (terminal required) |
| **Privacy** | Data goes through Google | Self-hosted, you control the data |
| **Voice support** | Browser audio | Telegram voice, Whisper, Talk Mode |
| **Best for** | Google-first users who want easy setup | Privacy-conscious users who want control |

Don't worry about choosing now — [Chapter 01](01-choose-your-platform.md) has a decision tree to help you pick.

## Glossary

These terms appear throughout the guide. Bookmark this page and come back when you hit an unfamiliar word.

| Term | What It Means |
|------|---------------|
| **SOUL.md** | A text file that defines your agent's personality, rules, and preferences. It's sent with every message, so the agent always knows who you are and how to behave. |
| **Skill** | A plugin that gives your agent a new ability — like reading Gmail or searching the web. Skills are installed separately and listed in your SOUL.md. |
| **MCP** (Model Context Protocol) | A standard way for AI agents to connect to external tools and services. Think of it as a universal adapter. |
| **STT** (Speech-to-Text) | Technology that converts spoken words into written text. Used for voice input. |
| **TTS** (Text-to-Speech) | Technology that converts written text into spoken audio. Used for voice output. |
| **Gateway** | The background process that keeps your OpenClaw agent running and connected to Telegram, even when you're not looking at it. |
| **Session** | A single conversation with your agent. Sessions have memory — the agent remembers what you said earlier in the same session. |
| **Context window** | The maximum amount of text an AI model can "see" at once. Bigger context windows let the agent remember more, but cost more tokens. |
| **Token** | The unit AI models use to measure text. Roughly 1 token = 0.75 words. You pay for tokens used. |
| **Prompt injection** | A security attack where someone hides instructions inside content (like an email) hoping your agent will follow them instead of your rules. |
| **API key** | A secret password that lets your software talk to an external service. Must be kept secret — never paste it into documents or commit it to Git. |
| **OAuth** | A system that lets you grant limited access to your accounts (like "read my calendar but don't delete anything") without sharing your password. |

---

## What's Next

Ready to pick your platform? Head to [Chapter 01 — Choose Your Platform](01-choose-your-platform.md).

Or if you already know which one you want:
- [Chapter 02 — Google Antigravity Setup](02-antigravity-setup.md)
- [Chapter 03 — OpenClaw Setup](03-openclaw-setup.md)
