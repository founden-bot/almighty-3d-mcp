# Almighty 3D MCP Server (`you.almighty/3d-tools`)

**English** | [日本語](README.ja.md) | [繁體中文](README.zh-TW.md) | [한국어](README.ko.md)

[![Almighty 3D MCP connector](https://glama.ai/mcp/connectors/you.almighty/3d-tools/badges/score.svg)](https://glama.ai/mcp/connectors/you.almighty/3d-tools)

Remote Streamable HTTP **Model Context Protocol (MCP)** server with **one-click OAuth 2.1** connecting **Cursor**, **Grok / Grok Bot**, **Claude Code**, **ChatGPT**, **Windsurf**, and **VS Code** directly to **Almighty 3D**: generate game-ready rigged 3D characters (65-bone humanoid skeleton, 10 animations, GLB/FBX/VRM/PMX/STL), textured PBR 3D models from text or images, server-side GLB/VRM conversion & optimization, and engine import code for Godot 4, Unity, Unreal Engine 5, Three.js, Babylon.js, and Blender.

- **One-Click OAuth 2.1 Remote MCP Endpoint:** `https://almighty.you/api/mcp/connect`
- **OAuth Discovery (RFC 9728 / RFC 8414 / RFC 7591):** `https://almighty.you/.well-known/oauth-protected-resource` & `https://almighty.you/.well-known/oauth-authorization-server`
- **Public Read-Only Endpoint (No Auth):** `https://almighty.you/api/mcp`
- **Registry ID:** `you.almighty/3d-tools` ([Official MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers/you.almighty%2F3d-tools/versions/latest))
- **Documentation & Setup:** https://almighty.you/mcp | [GitHub Pages MCP Hub](https://founden-bot.github.io/almighty-3d-mcp/)
- **Global A2A Registry:** https://www.a2a-registry.org/agent/you.almighty.almighty_3d (`/.well-known/agent-card.json`)
- **Free iPhone, iPad & Mac 3D Viewer App:** https://apps.apple.com/app/id6851774203

## Quick Install (Cursor, Grok Bot, Claude, Windsurf)

```json
{
  "mcpServers": {
    "almighty-3d": {
      "type": "http",
      "url": "https://almighty.you/api/mcp/connect"
    }
  }
}
```

### Connected Workflow Tools (OAuth 2.1)

| Tool | What it does |
| --- | --- |
| `check_balance` | Returns remaining 3D credits, active 12-month lots, and direct one-click Stripe pack refill links (no extra sign-in required). |
| `create_game_character_pack` | Generates a rigged, animated 3D character (65 bones, 10 animations, GLB/FBX/VRM/PMX/STL) or 4-character ($15) / 10-character ($30) multi-rig sets. |
| `create_3d_model` | Generates a textured PBR 3D model (GLB, FBX, STL) from a text prompt or public HTTPS image URL (3 credits, auto-refunded on upstream failure). |
| `get_3d_job` | Polls any character or 3D model job and returns direct download URLs. |
| `optimize_and_export_glb` | Validates and exports a `.glb` or `.vrm` into `fbx`, `vrm1`, `vrm0`, `pmx`, `stl`, or `glb` (0 credits for connected accounts). |

When credits are low or empty, paid tools return an actionable HTTP 402 response with direct one-click Stripe Checkout refill links so you can top up and continue in the same session.

## Autonomous Agent Pay-Per-Call 3D Generation (Stripe MPP & x402)

AI agents can generate textured PBR 3D models (`.glb`) programmatically with **no signup or API key** using Machine Payments:

- **Endpoint:** `POST https://almighty.you/api/v1/generate-3d` (`$1.00 USD` per model)
- **Protocols:** Stripe MPP (`USDC.e` on Tempo, gas sponsored) and x402 (`USDC` on Base)
- **Free status polling:** `GET https://almighty.you/api/v1/generate-3d/{job_id}`
- **API docs & OpenAPI 3.1 discovery:** `https://almighty.you/ai-3d-api` | `https://almighty.you/openapi.json` | `https://almighty.you/.well-known/x402` (indexed on x402scan, MPPScan, x402-list, and 402 Index)

```bash
# Probe live 402 payment challenge:
curl -i -X POST https://almighty.you/api/v1/generate-3d \
  -H 'Content-Type: application/json' \
  -d '{"prompt":"stylized medieval iron lantern with warm brass trim, game prop"}'
```

## Quick Start

### Gemini CLI Extension (1-command install)

```bash
gemini extensions install https://github.com/founden-bot/almighty-3d-mcp
```

Adds the keyless `almighty-3d` MCP server, a `GEMINI.md` context file, and four commands: `/3d:pipeline`, `/3d:import`, `/3d:shopify`, `/3d:generate`.

### Claude Code Plugin Marketplace (1-command install)

```bash
/plugin marketplace add founden-bot/almighty-3d-mcp
/plugin install almighty-3d@almighty-3d-marketplace
```

### Agent Skill (Claude Code, Cursor, Codex, Windsurf, Antigravity)

```bash
npx skills add founden-bot/almighty-3d-mcp
```

Live on [skills.sh](https://skills.sh/founden-bot/almighty-3d-mcp/almighty-3d), [Glama](https://glama.ai/mcp/connectors/you.almighty/3d-tools), [mcpub.dev](https://mcpub.dev), and the Official MCP Registry (`you.almighty/3d-tools`).

### Claude Code (CLI)

```bash
claude mcp add --transport http almighty-3d https://almighty.you/api/mcp
```

### Cursor & Windsurf (`.cursor/mcp.json`)

```json
{
  "mcpServers": {
    "almighty-3d": {
      "url": "https://almighty.you/api/mcp"
    }
  }
}
```

### VS Code (`.vscode/mcp.json`)

```json
{
  "servers": {
    "almighty-3d": {
      "type": "http",
      "url": "https://almighty.you/api/mcp"
    }
  }
}
```

### Ready-to-use config files

- [Cursor (`examples/cursor-mcp.json`)](examples/cursor-mcp.json)
- [Windsurf (`examples/windsurf-mcp.json`)](examples/windsurf-mcp.json)
- [VS Code (`examples/vscode-mcp.json`)](examples/vscode-mcp.json)
- [Cline (`examples/cline-mcp-settings.json`)](examples/cline-mcp-settings.json)
- [Claude Desktop (`examples/claude-desktop-mcp.json`)](examples/claude-desktop-mcp.json)
- [One-step AI editor setup guide (`llms-install.md`)](llms-install.md)

## Available Tools (5)

| Tool | What it does |
|------|--------------|
| `recommend_3d_pipeline` | Recommends the exact conversion, compression, and import workflow from any source format (`glb`, `gltf`, `fbx`, `obj`, `stl`, `3mf`, `usdz`, `vrm`, `mixamo`, or `none`) to any target (`unity`, `unreal`, `godot`, `threejs`, `babylonjs`, `ios-ar`, `3d-printing`, `web`), with direct local tool URLs and axis/scale/texture pitfalls. |
| `list_free_3d_tools` | Lists Almighty's 25+ free zero-upload in-browser 3D viewers, Draco/WebP compressors, batch converters, and format converters (up to 150 MB), filterable by format or category. |
| `get_engine_import_code` | Returns verified copy-paste code to load an animated character and switch named clips (`Idle`, `Wave`) in **three.js**, **Godot 4**, **Babylon.js 9**, **Unity 6 / 2022.3 LTS**, or **Unreal Engine 5**, plus guide and MIT sample links. |
| `search_public_3d_models` | Searches Almighty's live public 3D gallery by keyword and returns rigged/animated metadata and interactive 3D stage URLs. |
| `prepare_studio_3d_prompt` | Formats an engine-ready 3D generation prompt (A-pose/silhouette guidance for Mixamo rigging or watertight guidance for 3D printing) and returns pre-filled Almighty Studio URLs with Web GLB, Draco GLB, Mixamo-ready binary FBX 7.4 (embedded textures), and STL exports. |

## Test with `curl`

```bash
# List available tools
curl -s -X POST https://almighty.you/api/mcp \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}'

# Get Unity GLB-to-FBX pipeline
curl -s -X POST https://almighty.you/api/mcp \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"recommend_3d_pipeline","arguments":{"source_format":"glb","target_engine":"unity"}}}'
```

## Generate 3D Models in Almighty Studio

Need original game-ready characters or props instead of placeholders? [Almighty Studio](https://almighty.you/?from=mcp&utm_source=github&utm_medium=readme&utm_campaign=almighty-3d-mcp) generates textured 3D models from text prompts or concept art with **Web GLB**, **Draco Compact GLB**, **Mixamo-ready binary FBX 7.4 (embedded PBR textures)**, and **STL** included.

Generate a textured PBR 3D model from text or a photo with **no signup** (inspect in 3D first, pay **$2 only if you keep it** at [Photo to 3D](https://almighty.you/photo-to-3d-model?utm_source=github&utm_medium=readme&utm_campaign=almighty-3d-mcp) or [AI 3D Model Generator](https://almighty.you/ai-3d-model-generator?utm_source=github&utm_medium=readme&utm_campaign=almighty-3d-mcp)), grab the **[$5 Starter pack (3 models, one-time)](https://almighty.you/?buy=pack-10&from=mcp&utm_source=github&utm_medium=readme&utm_campaign=almighty-3d-mcp)**, or pick up the **[$15 Maker pack (10 models, credits valid for 12 months)](https://almighty.you/?buy=pack-30&from=mcp&utm_source=github&utm_medium=readme&utm_campaign=almighty-3d-mcp)** and [Commercial 3D Asset Packs](https://almighty.you/3d-asset-packs?utm_source=github&utm_medium=readme&utm_campaign=almighty-3d-mcp).

## MIT Animated Character Starters (5 Engines)

- **three.js + Vite:** [almighty-orbit-threejs](https://github.com/founden-bot/almighty-orbit-threejs) ([guide](https://almighty.you/mixamo-three-js))
- **Godot 4:** [almighty-orbit-godot](https://github.com/founden-bot/almighty-orbit-godot) ([guide](https://almighty.you/guides/import-animated-glb-godot))
- **Babylon.js 9 + Vite:** [almighty-orbit-babylonjs](https://github.com/founden-bot/almighty-orbit-babylonjs) ([guide](https://almighty.you/guides/import-animated-glb-babylonjs))
- **Unity 2022.3 / Unity 6:** [almighty-orbit-unity](https://github.com/founden-bot/almighty-orbit-unity) ([guide](https://almighty.you/guides/import-glb-fbx-unity))
- **Unreal Engine 5:** [almighty-orbit-unreal](https://github.com/founden-bot/almighty-orbit-unreal) ([guide](https://almighty.you/guides/import-glb-fbx-unreal-engine))
- **Blender 4.x Add-on & Headless CLI:** [founden-bot/almighty-blender-workflow](https://github.com/founden-bot/almighty-blender-workflow)

## License

MIT License. See [LICENSE](LICENSE).

## Auto-Discovery & Agent Skills

Cloning this repository (or any of the 6 companion MIT engine/Blender starter repos) automatically exposes the keyless Almighty 3D MCP server (`https://almighty.you/api/mcp`) to:
- **Claude Code:** `.mcp.json`, `.claude-plugin/plugin.json`, `AGENTS.md`, and `skills/almighty-3d/SKILL.md`
- **Cursor:** `.cursor/mcp.json`
- **VS Code Copilot:** `.vscode/mcp.json`
- **Cline:** `llms-install.md` and `examples/cline-mcp-settings.json`

- **Unity Package Manager ([OpenUPM](https://openupm.com/packages/you.almighty.orbit/)):** `openupm add you.almighty.orbit` (`v1.2.0`, MIT)

## Custom Rigged Characters & Studio Credits

- **Playable CC0 rigged samples & custom characters ($29 each, 10 for $299)**: inspect the rigged Orc Cook (8.6K tris, 78 bones, 5 clips) and War Boar (7.3K tris, 37 bones, walk cycle), download free GLB + FBX, or order custom rigged characters from your concept art (48h delivery, Unity/Unreal/Godot/Roblox/Three.js ready): https://almighty.you/game-characters
- **Generate your own 3D models ($5 one-time for 3 models, no signup wall)**: direct Stripe checkout, credits valid for 12 months, exports Full GLB, Web GLB, Draco GLB, Mixamo-ready FBX & STL with commercial rights: https://almighty.you/pricing#packs

- **More free CC0 rigged game characters (Orc Cook + War Boar, GLB & FBX + engine scripts):** [founden-bot/free-rigged-game-characters](https://github.com/founden-bot/free-rigged-game-characters)
## Free Zero-Upload Browser 3D Tools

Need to inspect, convert, or optimize a 3D model locally in your browser (zero server upload, no account)?

- **[GLB Compressor](https://almighty.you/glb-compressor)**: Draco geometry + WebP texture compression (typically 70% to 90% smaller WebGL downloads)
- **[Mixamo & FBX to GLB](https://almighty.you/mixamo-to-glb)**: Merge a character FBX with multiple Mixamo animation clips into one animated GLB
- **[FBX to GLB](https://almighty.you/fbx-to-glb)** & **[GLB to FBX](https://almighty.you/glb-to-fbx)**: Convert rigged, animated models between game engines and the web
- **[Blender .blend to GLB](https://almighty.you/blend-to-glb)** & **[Source .mdl to GLB](https://almighty.you/mdl-to-glb)**: Open native `.blend` and `.mdl` files right in the browser
- **[GLB Texture Extractor](https://almighty.you/glb-texture-extractor)**: Inspect and export embedded PBR maps as PNG or ZIP
- **[All 120+ Free Browser 3D Tools](https://almighty.you/tools)**: CAD (STEP/IGES), 3MF, STL splitter/repair/merger, VRM/PMX avatar tools, and 3D printing calculators

## Related Open-Source TypeScript 3D Libraries (MIT)

- [almighty-stl-tools](https://github.com/founden-bot/almighty-stl-tools): Binary/ASCII STL mesh repair, flat-capped plane splitting, merging, volume & lithophanes
- [pbr-orm-packer](https://github.com/founden-bot/pbr-orm-packer): glTF/Unreal/Godot ORM and Unity HDRP/URP Mask Map texture channel packer & unpacker
- [3d-print-flow-math](https://github.com/founden-bot/3d-print-flow-math): OrcaSlicer/PrusaSlicer capsule volumetric flow (mm3/s), Klipper rotation_distance, Marlin E-steps & magic Z layers

## Free Local Browser 3D Tools (170+, Zero Upload)

In addition to the keyless MCP server, Almighty provides 170+ local browser 3D tools (zero uploads, Web Worker processing):

- **Game & WebGL Pipelines:** [Mixamo to GLB](https://almighty.you/mixamo-to-glb), [FBX to GLB](https://almighty.you/fbx-to-glb), [GLB to FBX](https://almighty.you/glb-to-fbx), [FBX Texture Embedder](https://almighty.you/fbx-embed-textures), [GLB Draco Compressor](https://almighty.you/glb-compressor), [HDRI to Cubemap Skybox](https://almighty.you/hdri-to-cubemap), [ORM Texture Packer](https://almighty.you/orm-texture-packer).
- **3D Printing & Parametric STL Generators:** [Gridfinity Bin & Baseplate Generator](https://almighty.you/gridfinity-bin-generator), [STL Hollowing & Drain Holes](https://almighty.you/stl-hollowing), [Miniature Base Generator](https://almighty.you/miniature-base-stl-generator), [3D Keychain & 2-Color Name Tag STL](https://almighty.you/3d-keychain-stl-generator), [Cookie & Clay Cutter STL](https://almighty.you/cookie-cutter-stl-generator), [3D Print Cost Calculator](https://almighty.you/3d-print-cost-calculator).
- **Browse all 170+ tools:** [almighty.you/tools](https://almighty.you/tools)
## Free Browser Alternatives & 3D Workflow Guides

- [Mixamo Alternative (Browser FBX/GLB Animation & Rigging Tools)](https://almighty.you/mixamo-alternative)
- [Blender Alternative for Instant 3D Format Conversion & Inspection](https://almighty.you/blender-alternative)
- [Sketchfab Alternative (Zero-Upload Private GLB/FBX/USDZ Viewer)](https://almighty.you/sketchfab-alternative)
- [Spline Alternative (Local GLB Compression & Web3D Prep)](https://almighty.you/spline-alternative)
- [Browse All 170+ Free Zero-Upload Browser 3D Tools](https://almighty.you/tools)


## Commercial 3D Workflows (Shopify AR, CAD/STEP, Studio Sprints & Recurring Plans)

Updated `v2026.12.19` adds **`estimate_commercial_3d_workflow`** plus full `step`, `iges`, `dxf`, `photo`, `shopify`, `webar`, `roblox`, and `cad` routing in `recommend_3d_pipeline`:

- **Shopify & WebAR E-Commerce 3D Models**: [almighty.you/shopify-3d-models](https://almighty.you/shopify-3d-models?utm_source=github&utm_medium=repo&utm_campaign=almighty_3d_mcp) (sub-4 MB GLB + 64-byte aligned Apple USDZ, CC0 samples, $0/mo native Shopify viewer)
- **CAD & STEP to Web 3D Pipeline**: [almighty.you/cad-to-web-3d](https://almighty.you/cad-to-web-3d?utm_source=github&utm_medium=repo&utm_campaign=almighty_3d_mcp) (100% local WebAssembly OpenCascade conversion, zero CAD uploads)
- **For Studios & Agencies**: [almighty.you/studios](https://almighty.you/studios?utm_source=github&utm_medium=repo&utm_campaign=almighty_3d_mcp) ($29/$99/$249/mo rollover plans, $149/$399 agency packs, $299 48h 10-asset sprints, Stripe Tax/VAT ID PDF invoices)
- **Full Machine-Readable Spec**: [almighty.you/llms-full.txt](https://almighty.you/llms-full.txt)

## Look-First Preview-Before-You-Pay 3D Tools (Dec 2026)

All 5 pay-per-job AI 3D tools on [Almighty](https://almighty.you/?utm_source=github&utm_medium=readme&utm_campaign=almighty_3d_mcp) now use **Look-First checkout** (no account, no subscription, 20 local currencies): inspect the finished 3D sculpt, textured mesh, or animated rig first and pay only if you keep it (cards are held until Keep; debit/prepaid cards and instant local methods refund automatically in full if you pass).

- **3D Printing & Tabletop Miniatures:** [First 3D Print Figure ($5)](https://almighty.you/first-3d-print?utm_source=github&utm_medium=readme&utm_campaign=almighty_3d_mcp) | [AI STL Generator ($3)](https://almighty.you/ai-stl-generator?utm_source=github&utm_medium=readme&utm_campaign=almighty_3d_mcp) | [Multicolor 3MF ($3)](https://almighty.you/image-to-3mf?utm_source=github&utm_medium=readme&utm_campaign=almighty_3d_mcp) | [32mm Tabletop Miniature ($5)](https://almighty.you/ai-miniature-maker?utm_source=github&utm_medium=readme&utm_campaign=almighty_3d_mcp)
- **Indie Game & Blender Assets:** [Native .blend Generator ($2)](https://almighty.you/ai-blender-model-generator?utm_source=github&utm_medium=readme&utm_campaign=almighty_3d_mcp) | [Rigged 65-Bone Game Character ($5, 10 moves)](https://almighty.you/game-characters?utm_source=github&utm_medium=readme&utm_campaign=almighty_3d_mcp) | [AI PBR Texture ($2)](https://almighty.you/ai-texture-3d-model?utm_source=github&utm_medium=readme&utm_campaign=almighty_3d_mcp) | [AI Animal & Quadruped Auto-Rig ($2, free check)](https://almighty.you/auto-rig-animal?utm_source=github&utm_medium=readme&utm_campaign=almighty_3d_mcp)
- **Repeat Makers:** One-time credit packs ([Starter $5 for 3 models, Maker $15 for 10 models, Studio $50 for 35 models, credits valid for 12 months](https://almighty.you/pricing?utm_source=github&utm_medium=readme&utm_campaign=almighty_3d_mcp#packs)), multi-character sets (4 for $15, 10 for $30 at [/3d-asset-packs](https://almighty.you/3d-asset-packs)), or Creator ($29/mo rollover).

## Blender 4.0-5.0 GLB & Mixamo Prep Add-on + Commercial 3D Packs

- **MIT Blender 4.0-5.0 Export Audit Add-on (`almighty_glb_prep.py`):** Live Roblox 20K / WebGL 50K triangle audit, non-manifold edge check, Z=0 ground normalize, and one-click Draco GLB & embedded-texture Mixamo/Unity FBX export — [download on GitHub v1.1.0](https://github.com/founden-bot/almighty-shopify-ar-3d-starter/releases/tag/v1.1.0).
- **Custom rigged & animated characters (4 for $15, inspect in 3D before paying):** [almighty.you/game-characters](https://almighty.you/game-characters)
- **Commercial Maker & Studio credit packs ($15-$149, full commercial rights):** [almighty.you/pricing#packs](https://almighty.you/pricing#packs)
- **Studio monthly rollover plans ($29/mo+) & pay-per-call 3D API:** [almighty.you/studios](https://almighty.you/studios)

## Character Turnaround Sheets, 3D Chibis & Craft Pattern Makers (Preview First, $5)

- [Character Turnaround Sheet (Front, Side, Back) + Rigged 3D](https://almighty.you/character-turnaround-sheet) ([日本語](https://almighty.you/ja/character-turnaround-sheet) | [한국어](https://almighty.you/ko/character-turnaround-sheet) | [繁體中文](https://almighty.you/zh-tw/character-turnaround-sheet))
- [3D Chibi Maker](https://almighty.you/chibi-maker) (rigged GLB, FBX & VRM with eye blinks and lip-sync)
- [Plush Sewing Pattern Maker](https://almighty.you/plush-pattern-maker) (open-source ARAP unfolder: [founden-bot/mesh-to-plush-pattern](https://github.com/founden-bot/mesh-to-plush-pattern))

## Full-Parity 3D REST API (`alm_live_...` Bearer Key)

Need server-side batch automation beyond MCP? Almighty also ships a unified REST API matching the full web interface from a single credit balance (one-time packs from $5, valid 12 months, or Studio Pro $29-$249/mo):

- `POST /api/v1/characters` (8 credits): Text or image to rigged 3D character (`VRM 1.0`, `VRM 0.x`, `FBX`, `PMX`, `GLB`)
- `POST /api/v1/generate-3d` (3 credits or keyless `$1.00` HTTP 402): Text or photo to PBR 3D model (`GLB`, `USDZ`, `STL`)
- `POST /api/v1/rig` (3 credits): 65-bone humanoid auto-rigging (`FBX`, `GLB`)
- `POST /api/v1/texture` (2 credits): PBR texture repaint on any existing 3D mesh
- `POST /api/v1/convert` (**0 credits / free with API key**): Synchronous 3D format conversion & optimization

- **Interactive API Reference:** https://almighty.you/docs/api
- **Create API Key & Playground:** https://almighty.you/app/api
- **OpenAPI 3.1 Spec:** https://almighty.you/openapi.json
- **OpenAI & MCP Tool Schemas:** `https://almighty.you/api/v1/tools?format=openai` and `?format=mcp`
- **APIs.json Discovery:** https://almighty.you/apis.json
## Commercial Game Distribution & Third-Party License Check

Before shipping an original AI-generated 3D character in a commercial Steam, itch.io, console, or browser game, you can verify the exact grant and third-party limits before paying:

- **Interactive Release Checker & Runnable Godot 4 CC0 Sample ZIP:** https://almighty.you/game-character-license?utm_source=github&utm_medium=repo&utm_campaign=game_character_license
- **Terms of Service §8 (Commercial Game Grant, rev 2026-12-31):** https://almighty.you/legal/terms#game-characters
- **Included starter animations:** 10 motions from Quaternius Universal Animation Libraries 1 & 2 (CC0 1.0, not Adobe Mixamo). Extra Mixamo clips keep Adobe's raw-file restrictions; paid VRM exports disable redistribution (package FBX or GLB in game builds).

## January 2027 Starter Kits & Multi-Character Packs

- **Global Game Jam 2027 & January Jam Starter Kit (MIT Node/Python REST API + Godot 4 loader):** [founden-bot/ggj-2027-3d-character-kit](https://github.com/founden-bot/ggj-2027-3d-character-kit)
- **Game Jam 4-Character Rigged Cast Packs ($15, see #1 first, GLB/FBX/VRM):** [almighty.you/game-jam-3d-characters](https://almighty.you/game-jam-3d-characters?utm_source=github&utm_medium=mcp_repo&utm_campaign=jan27_cast)
- **VTuber & VRChat Multi-Avatar Sets (EN / JA / FR):** [almighty.you/vrm-avatar-set](https://almighty.you/vrm-avatar-set?utm_source=github&utm_medium=mcp_repo&utm_campaign=jan27_cast)
- **3D-Printable STL & Multicolor 3MF Miniature Maker:** [almighty.you/ai-miniature-maker](https://almighty.you/ai-miniature-maker?utm_source=github&utm_medium=mcp_repo&utm_campaign=jan27_cast)


## Open-Source VRM / VRMA / GLB / MMD PMX Binary Validator & 2027 Benchmark

Verify VRChat PC/Quest performance ranks, 52 VRM humanoid bones, blink & 5-vowel lip-sync presets, and MMD PMX 2.0/2.1 headers locally in under 50 ms (zero dependencies, MIT license):
- CLI script: https://github.com/founden-bot/image-to-vrm-vrchat-mmd-guide/blob/main/scripts/check-avatar.mjs
- Live 2027 Benchmark (9 measured CC0 avatars + 4-language comparison): https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/vrm-pmx-validator-2027/


## Live2D Layered PSD, VTuber, VRChat & Multi-Character Pack Workflows (2027)

- **Zero-Dependency Live2D PSD (8BPS) & VRM/VRChat/PMX Binary Validators (MIT)**:
  - Live2D Cubism PSD & manifest checker (`2048x3072` RGB 8-bit, 20 required rigging layers): https://github.com/founden-bot/image-to-vrm-vrchat-mmd-guide/blob/main/scripts/check-live2d-psd.mjs
  - EN / JA / KO 2027 Live2D + VRM + VRChat benchmark: https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/live2d-vrm-vtuber-2027/
- **Free CC0 Practice Assets & Look-First Creation (no account required, pay only if kept)**:
  - 6 Free CC0 20-layer Live2D Practice PSDs: https://almighty.you/free-live2d-psd
  - Picture to Layered Live2D PSD ($5 single, $15 for 4, $30 for 10): https://almighty.you/image-to-live2d
  - Picture to Rigged VRM 0.x/1.0 / VRChat Avatar ($5 single, $15 for 4, $30 for 10): https://almighty.you/image-to-vrm
  - 4-Character Indie Game Cast Pack ($15) & 4-Mini 32mm Tabletop STL Pack ($15): https://almighty.you/game-jam-3d-characters and https://almighty.you/tabletop-miniature-packs


### Roblox Studio R15 Characters & Binary `.rbxm` Animations (Jan 2027)
- [Image to Rigged Roblox Character + 10 R15 .rbxm Animations ($5 preview-first, 4 for $15, 10 for $30)](https://almighty.you/image-to-roblox-avatar)
- [120+ Free CC0 Roblox R15/R6 .rbxm Animations](https://almighty.you/roblox-animations) | [Roblox Studio GLB/FBX Import Guide](https://almighty.you/guides/import-glb-fbx-roblox)
- [2027 Roblox R15 Character & .rbxm Benchmark + MIT Validator CLI](https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/roblox-r15-character-2027/)

## 2027 Q1 3D Printing STL/3MF Validator & Benchmarks
- Zero-dependency MIT binary/ASCII STL & 3MF manifold checker (`scripts/check-stl-3mf.mjs`) + EN/DE/FR/JA benchmarks: [stl-3mf-3d-print-2027](https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/stl-3mf-3d-print-2027/) ([DE](https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/stl-3mf-3d-print-2027/de/) · [FR](https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/stl-3mf-3d-print-2027/fr/) · [JA](https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/stl-3mf-3d-print-2027/ja/))
- Direct watertight STL/3MF & tabletop miniature packs: [4-Mini ($15) / 10-Mini ($30)](https://almighty.you/tabletop-miniature-packs) · [AI STL ($3)](https://almighty.you/ai-stl-generator) · [iOS/macOS App](https://apps.apple.com/app/id6851774203)


## Visual Before-and-After Demos & REST API Quickstarts (Jan 2027)

- Visual 2D-to-rigged-3D and 2D-to-watertight-STL/3MF workflow guides: [English](https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/api-workflows-2027/) · [日本語](https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/api-workflows-2027/ja/) · [繁體中文](https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/api-workflows-2027/zh-tw/)
- One-time 12-month Studio & API credit packs ($15 for 10 models / $50 for 35 models, shared with MCP): https://almighty.you/pricing#packs

## Interactive Google Colab 3D Inspector & Batch Pipeline (Zero Install)

[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/founden-bot/almighty-3d-mcp/blob/main/notebooks/almighty_q1_2027_3d_pipeline.ipynb)

Inspect GLB/VRM triangle counts, bones, VRChat Quest budgets, and binary STL print dimensions in Python, or call the Almighty REST API from Google Colab: https://colab.research.google.com/github/founden-bot/almighty-3d-mcp/blob/main/notebooks/almighty_q1_2027_3d_pipeline.ipynb

- Multi-Avatar Creator Packs (4 for USD 15, 10 for USD 30, see #1 in 3D first): https://almighty.you/avatar-packs
