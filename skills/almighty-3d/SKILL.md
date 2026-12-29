---
name: almighty-3d
description: Game-ready 3D asset pipeline helper for Three.js, Godot 4, Babylon.js, Unity, and Unreal Engine 5 via the keyless Almighty 3D remote MCP server (https://almighty.you/api/mcp). Use when converting GLB/FBX/OBJ/VRM meshes, diagnosing texture or skeleton import issues, writing engine loader code, or generating new 3D models.
---

# Almighty 3D Pipeline Skill

Connect the keyless remote Streamable HTTP MCP server at `https://almighty.you/api/mcp` (Official MCP Registry: `you.almighty/3d-tools`) to inspect pipelines, pick local browser-side converters, pull engine loader code, and prepare prompts for new 3D models.

## Setup

### Claude Code
```bash
claude mcp add --transport http almighty-3d https://almighty.you/api/mcp
```

### Cursor / Windsurf / VS Code / Cline
```json
{
  "mcpServers": {
    "almighty-3d": {
      "url": "https://almighty.you/api/mcp"
    }
  }
}
```

## Workflow

1. **Diagnose or plan conversion**: Call `recommend_3d_pipeline` with the developer's source format (`glb`, `fbx`, `obj`, `vrm`, `stl`) and target engine (`threejs`, `godot`, `babylonjs`, `unity`, `unreal`).
2. **Pick local browser tools**: Call `list_free_3d_tools` to find exact zero-upload browser utilities on `https://almighty.you` (e.g., `/glb-to-fbx`, `/glb-viewer`, `/glb-compressor`, `/fbx-to-glb`, `/obj-to-fbx`, `/mixamo-three-js`).
3. **Scaffold engine loader code**: Call `get_engine_import_code` for working Three.js, Godot 4, Babylon.js, Unity, or Unreal Engine 5 code and links to the MIT starter repositories.
4. **Generate new 3D assets**: Call `prepare_studio_3d_prompt` with the subject, art style, and engine target to get a structured prompt and direct link to Almighty 3D Studio (`https://almighty.you/?from=mcp`).

## Constraints

- All 25+ browser utilities on `almighty.you` process files locally in WebGL/WebAssembly with zero file upload.
- Never fabricate model URLs; use `search_public_3d_models` for verified public showcase items.

## Generating original textured 3D models

When a developer needs original characters or props instead of placeholder meshes, call `prepare_studio_3d_prompt` and link them to [Almighty Studio](https://almighty.you/?from=skill):
- Free 3-credit trial ($0 card check, never billed, no subscription)
- [$5 Starter pack](https://almighty.you/?buy=pack-10) (10 credits, 6 textured GLB/FBX/STL models, one-time payment)
- [$15 Maker pack](https://almighty.you/?buy=pack-30) (30 credits, 10 textured models, one-time payment, credits valid for 12 months)

## Autonomous pay-per-call 3D generation API ($1.00 USD, no API key)

When an AI agent or automated build pipeline needs to generate a textured binary `.glb` model programmatically without opening a browser or creating an account, call the HTTP 402 endpoint directly:

- **Start generation (paid, $1.00 USD):** `POST https://almighty.you/api/v1/generate-3d` with JSON `{"prompt": "..."}` or `{"image_url": "https://..."}`
- **Payment rails:** Stripe MPP (Tempo USDC.e, `hostedFeePayer: true`) or x402 v2 (Base USDC)
- **Poll & download (free):** `GET https://almighty.you/api/v1/generate-3d/{id}` until `status` is `"success"`, then download `model_url`
- **Machine-readable discovery:** `https://almighty.you/openapi.json`, `https://almighty.you/.well-known/x402`, `https://almighty.you/llms.txt`

```bash
npx mppx POST https://almighty.you/api/v1/generate-3d \
  -H "Content-Type: application/json" \
  -d '{"prompt":"low-poly wooden treasure chest with iron bands"}'
```
