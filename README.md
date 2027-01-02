<h1 align="center">Klaket MCP Server — AI video, face swap & video swap for Claude, ChatGPT, Cursor and VS Code</h1>

<p align="center">
  The official remote <a href="https://modelcontextprotocol.io">Model Context Protocol</a> server of
  <a href="https://klaket.io/?utm_source=github&utm_medium=readme&utm_campaign=klaket-mcp"><b>Klaket</b></a>, the
  all-in-one AI video platform and the home of <b>Klaket Swap Pro</b>.<br>
  <code>https://klaket.io/mcp</code> · Streamable HTTP · OAuth 2.1 (no API key) · price shown before anything is charged
</p>

<p align="center">
  <a href="https://klaket.io/en/ai/klaket-swap-pro?utm_source=github&utm_medium=readme&utm_campaign=klaket-mcp"><img src="assets/swap-pro-before-after.gif" width="300" alt="Klaket Swap Pro before and after: one snap swaps the person and the car in a real video"></a><br>
  <sub>Real example made with Klaket Swap Pro, the tool behind <code>swap_pro_preview</code> and <code>swap_pro_render</code>.</sub>
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-blue.svg"></a>
  <img alt="Transport" src="https://img.shields.io/badge/transport-streamable--http-ff5b35.svg">
  <img alt="Auth" src="https://img.shields.io/badge/auth-OAuth%202.1-ff5b35.svg">
  <img alt="Remote" src="https://img.shields.io/badge/remote-%E2%98%81%EF%B8%8F-black.svg">
  <a href="https://github.com/klaket-io/klaket-skills"><img alt="Claude skills" src="https://img.shields.io/badge/skills-klaket--skills-d97757.svg"></a>
</p>

---

Ask your assistant things like *"put my product into this video"*, *"change her jacket to the one in this photo"*,
*"make a 15-second UGC ad for these sneakers"* or *"write a jingle for my bakery"*. Klaket then:
- shows the price;
- makes it after you say yes, with Kling, Seedance, Meta Muse, Wan, Grok Imagine, Nano Banana and more;
- saves the result in your Klaket account.

## Quick start

| Client | Setup |
|---|---|
| **Claude** (claude.ai, desktop, mobile) | *Settings → Connectors → Add custom connector* → `https://klaket.io/mcp` → Connect → sign in to Klaket → **Authorize** |
| **Claude Code** | `claude mcp add --transport http klaket https://klaket.io/mcp`, then `/mcp` → Authenticate. Or install the plugin with the skills: [klaket-skills](https://github.com/klaket-io/klaket-skills) |
| **ChatGPT** | [See below](#chatgpt) |
| **Cursor** | [`configs/cursor.mcp.json`](configs/cursor.mcp.json) → `~/.cursor/mcp.json` |
| **VS Code** (Copilot agent mode) | [`configs/vscode.mcp.json`](configs/vscode.mcp.json) → `.vscode/mcp.json` |
| **Windsurf** | [`configs/windsurf.mcp_config.json`](configs/windsurf.mcp_config.json) → `~/.codeium/windsurf/mcp_config.json` |
| **Codex CLI** | [`configs/codex.config.toml`](configs/codex.config.toml) → `~/.codex/config.toml` |
| **Claude Desktop (JSON config), stdio-only clients** | [`configs/claude_desktop_config.json`](configs/claude_desktop_config.json) (uses `mcp-remote`) |

You need a Klaket account, which is free ([sign up](https://klaket.io/signup?utm_source=github&utm_medium=readme&utm_campaign=klaket-mcp)).
Generating uses credits: one-time packs from $7 / 7 €, with no subscription and credits that never expire, or a plan.

### ChatGPT

ChatGPT connects to remote MCP servers in **developer mode**:
1. Go to *Settings → Apps & Connectors → Advanced settings → Developer mode*.
2. Choose *Create*. Name it `Klaket`, with the MCP server URL `https://klaket.io/mcp` and authentication **OAuth**.
3. Sign in to Klaket and click **Authorize**.
4. In a chat, pick *Developer mode* and then Klaket.

The menu names and which plans have developer mode can change; check OpenAI's help pages.

## Tools

Every tool that generates media works in two steps:
1. **Without** `confirm: true`, it returns the price in credits and charges nothing.
2. The assistant shows you the price and only confirms after you say yes.

**Live**

| Tool | What it does |
|---|---|
| `get_account` | Account, plan, credits and what each creation costs |
| `swap_object_in_video` | Change an object, logo, outfit or the setting in your video (720p/1080p, up to 30 s) |
| `swap_person_in_video` | Replace the person in your video with an AI person, copying every move |
| `create_ai_video` | Text-to-video or image-to-video with `grok`, `seedance`, `seedance15`, `seedance25`, `kling`, `wan3`, `pixverse`, `muse` |
| `create_image` | AI images (Nano Banana 2.1, Muse Image 2, GPT Image 2.5, FLUX 3, Seedream 5.0 Pro, …) |
| `game_studio` | A photo of a person in the style of a popular video game |
| `create_video` → `get_video` → `update_video_scene` / `redo_scene_image` → `render_video` | UGC-style video ads: script and scene images to approve, then the final video |
| `create_song`, `get_song` | Songs and jingles with AI vocals (Klaket Music, 6 languages) |
| `list_products`, `create_product`, `list_people` | Products (photo reference) and AI presenters |
| `create_posts`, `get_posts` | 4 social posts with caption, hashtags and ad copy |
| `create_landing_page`, `get_landing_page`, `publish_landing_page` | A landing page hosted at klaket.io |
| `get_creation`, `list_recent_work` | Status and links of what you made |

**Klaket Swap Pro, step by step** (live since 1 January 2027)

| Tool | What it does |
|---|---|
| `get_pricing`, `estimate_cost` | Live price list; the exact cost of a job compared with your balance |
| `upload_media` | Bring your video or photo from a public link (free) |
| `swap_pro_preview` | **Swap Pro step 1**: a preview image of your video with the change made (people, outfits, objects, logos, the setting); fix it in words |
| `swap_pro_render` | **Swap Pro step 2**: the video (up to 1080p), only after you approve the preview |
| `generate_video` | AI video with a chosen engine (Meta Muse Video 2, Kling 3, Seedance, Wan, Grok Imagine, PixVerse), price in credits per second |
| `get_job`, `list_jobs` | Status of any job |

Every paid tool first returns the exact price and the balance, and only runs when called again with `confirm: true`
after the user agrees. `swap_pro_render` only accepts a `preview_id` from `swap_pro_preview` (less than 24 hours old),
so no full video is made from a result nobody has seen. Swap Pro also runs in the web app:
[klaket.io/en/ai/klaket-swap-pro](https://klaket.io/en/ai/klaket-swap-pro?utm_source=github&utm_medium=readme&utm_campaign=klaket-mcp).
Guides: [MCP server](https://klaket.io/en/mcp?utm_source=github&utm_medium=readme&utm_campaign=klaket-mcp) ·
[Claude AI video generator](https://klaket.io/en/claude-ai-video-generator?utm_source=github&utm_medium=readme&utm_campaign=klaket-mcp) ·
[ChatGPT video generator](https://klaket.io/en/chatgpt-video-generator?utm_source=github&utm_medium=readme&utm_campaign=klaket-mcp) ·
[Face swap with Claude and ChatGPT](https://klaket.io/en/face-swap-with-claude-and-chatgpt?utm_source=github&utm_medium=readme&utm_campaign=klaket-mcp).

> A posts-and-landing-pages-only version runs at `https://klaket.io/mcp/claude`. It is the "Klaket" plugin in the
> Claude directory. Use `https://klaket.io/mcp` for video, swaps, images and music.

## Example prompts

See [`examples/prompts.md`](examples/prompts.md). A few to try:

- *"Here is my TikTok (link) and 2 photos of my bottle. Put my bottle in her hand with Klaket Swap Pro. Show me the
  preview first."*
- *"Change the background of this clip to a beach at sunset. How much will it cost?"*
- *"Make a 15-second UGC video ad in Spanish for the product in this photo, with a woman talking to camera."*
- *"Animate this product photo: slow orbit, soft light, 6 seconds, 9:16, the cheapest engine."*
- *"Write and make a 60-second pop jingle in Brazilian Portuguese for 'Padaria Sol'."*

## Prices (1 January 2027, from Klaket's pricing code; the tools always return the live price)

| Job | Credits |
|---|---|
| Klaket Swap Pro preview | 35 |
| Klaket Swap Pro video, up to 1080p | 85/s + 200 in total, with the preview included (10 s = 1,050) |
| Swap object, 720p / 1080p | 70/s / 90/s + 23 (10 s = 723 / 923) |
| AI video per second, with sound, 720p | Grok Imagine 11 · Muse Video 2 25 · Seedance 2.0 56 · Kling 3 65 (+2 per video) |
| Scene image for a video ad | 107 |
| 4 social posts / landing page | 40 / 130 |

Packs: 550 credits for $7 · 1,100 for $12 · 1,750 for $19 · 2,500 for $27 · 3,400 for $35 · 5,000 for $49 · 7,400 for
$69 · 10,000 for $89 · 25,000 for $199. Prices are the same in EUR. Live prices:
[klaket.io/en/pricing](https://klaket.io/en/pricing?utm_source=github&utm_medium=readme&utm_campaign=klaket-mcp).

## Security and privacy

- **OAuth 2.1 with PKCE** and dynamic client registration:
  - authorization server metadata at `https://klaket.io/.well-known/oauth-authorization-server`;
  - protected resource metadata at `https://klaket.io/.well-known/oauth-protected-resource`.
- The assistant never sees your password. You can revoke access at any time.
- Nothing is charged without `confirm: true`, which the assistant sends only after you agree.

### Content rules

Klaket never makes:
- nudity or sexual content;
- anything with minors;
- real public figures or famous people;
- fake events.

Reference photos are checked automatically.

To report a vulnerability, see [SECURITY.md](SECURITY.md).

## Registry metadata

- [`server.json`](server.json): the official MCP Registry (`io.klaket/mcp`).
- Also listed, or to be listed, on Smithery, Glama, PulseMCP and awesome-remote-mcp-servers.

## FAQ

**Is there a local (stdio) version?** No. Klaket runs in the cloud, because the video models need GPUs. Clients
without remote support can use `npx -y mcp-remote https://klaket.io/mcp`.

**Can I use it in my app through an API?** Not yet. The server is meant for assistants; contact hello@klaket.io.

**Which languages?** The tools accept any language. The spoken text and captions in ads cover many languages. The Klaket
site is in English, Portuguese, Brazilian Portuguese, Spanish, French, German, Japanese and Korean.

**Who is behind Klaket?** [Vexify Studio](https://vexifystudio.com), an AI company based in Europe. See
[klaket.io/en/facts](https://klaket.io/en/facts?utm_source=github&utm_medium=readme&utm_campaign=klaket-mcp).

## License

This repository's documentation and configuration files are under [MIT](LICENSE) © 2027 Vexify Studio. The Klaket
service is covered by the [Klaket Terms](https://klaket.io/en/legal/terms).

<sub>Keywords: MCP server, remote MCP, AI video MCP, face swap video, swap person in video, video swap, change clothes
in video, change video background, AI video ads, UGC ads, text to video, image to video, Kling, Seedance, Meta Muse,
Claude connector, ChatGPT connector, Cursor MCP, VS Code MCP, Windsurf MCP.</sub>
