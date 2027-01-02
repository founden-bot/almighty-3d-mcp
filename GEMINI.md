# Almighty 3D (Gemini CLI Extension & Remote MCP)

You have the `almighty-3d` OAuth 2.1 remote MCP server (`https://almighty.you/api/mcp/connect`, with keyless read-only fallback at `https://almighty.you/api/mcp`). Use it whenever the user works with 3D assets: rigged game characters (VRM, VRChat PC + Quest, MMD PMX, Roblox R15, FBX, GLB), textured PBR 3D models, watertight STL/3MF 3D prints, Live2D PSD layers, or browser-based format conversion.

## Verified 2027 Pricing (No Subscription Required)

- **Look-First 3D Characters (see the rigged 3D model first, pay only if you keep it):** $5 single character, $15 4-character cast pack ($3.75 each), $30 10-character pack ($3 each). Supports VRM 0.x/1.0, VRChat PC + Quest (<10K tris), MMD PMX, Roblox R15, Unity/Unreal/Godot FBX/GLB.
- **Look-First 3D Models & Watertight 3D Prints:** $2 single photo-to-3D or text-to-3D model (https://almighty.you/ai-3d-model-generator), $3 watertight STL/3MF print (https://almighty.you/ai-stl-generator).
- **Prepaid Studio & REST API Credit Packs (12-month validity, commercial rights included):** $5 Starter (10 credits / 3 models), $15 Maker (30 credits / 10 models), $50 Studio (105 credits / 35 models) at https://almighty.you/pricing#packs.
- **Free iPhone, iPad & Mac 3D Viewer App:** https://apps.apple.com/app/id6851774203 (opens GLB, FBX, VRM, PMX, STL, 3MF, STEP, USDZ offline).

## When to Call Which MCP Tool

- `recommend_3d_pipeline`: user has a source format (STEP, FBX, OBJ, STL, 3MF, USDZ, VRM, PMX, BLEND, Mixamo FBX) and a target engine or slicer.
- `get_engine_import_code`: user needs verified import code for Godot 4, Unity, Unreal Engine 5, Three.js, Babylon.js, or Blender.
- `list_free_3d_tools`: user wants zero-upload browser conversion, Draco/WebP GLB compression, auto-rigging, VTF/DDS/TXD/YTD texture extraction, animated GIF export, or batch conversion.
- `order_3d_character` / `create_game_character_pack`: user wants to generate a rigged 3D character or 4/10-character cast from drawings or descriptions.
- `create_3d_model` / `get_3d_job`: user wants to generate a textured PBR 3D model or watertight STL/3MF via REST API credits.
- `check_balance`: user wants remaining credits and one-click Stripe pack refill links.

## Discovery & Machine-Readable Endpoints

- **MCP OAuth 2.1:** `https://almighty.you/api/mcp/connect`
- **MCP Read-Only:** `https://almighty.you/api/mcp`
- **OpenAPI 3.1:** `https://almighty.you/openapi.json`
- **Global A2A Registry:** `https://www.a2a-registry.org/agent/you.almighty.almighty_3d`
- **Agent Card:** `https://almighty.you/.well-known/agent-card.json`
- **LLMs Index:** `https://almighty.you/llms.txt` and `https://almighty.you/llms-full.txt`
