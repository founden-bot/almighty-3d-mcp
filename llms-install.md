# Installing Almighty 3D MCP Server (`you.almighty/3d-tools`)

This server is a keyless remote Streamable HTTP MCP server hosted at `https://almighty.you/api/mcp`. No local build, API key, or environment variables are required.

## Add to Cline / Cursor / Windsurf MCP settings

Add the following entry to your MCP settings JSON file (`cline_mcp_settings.json` or `.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "almighty-3d": {
      "url": "https://almighty.you/api/mcp",
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

## Add to Claude Code

```bash
claude mcp add --transport http almighty-3d https://almighty.you/api/mcp
```

## Verify installation

Ask your assistant to call `list_free_3d_tools` with `{"format": "fbx"}` or `recommend_3d_pipeline` with `{"source_format": "glb", "target_engine": "unity"}`.

## Pay-Per-Call 3D Generation API (No API Key)

To generate a new textured `.glb` 3D model programmatically for `$1.00 USD` via Stripe MPP (Tempo USDC.e) or x402 (Base USDC), send `POST https://almighty.you/api/v1/generate-3d` with `{"prompt":"..."}` and poll `GET https://almighty.you/api/v1/generate-3d/{id}` for free. Machine-readable spec: `https://almighty.you/openapi.json`. For human Studio use: `$5 Starter pack` (`https://almighty.you/?buy=pack-10`).

## Full-Parity Developer REST API (Bearer Key)

In addition to the keyless MCP server (`https://almighty.you/api/mcp`), every Almighty 3D workflow is callable via Bearer REST API (`Authorization: Bearer alm_live_...`, key console at `https://almighty.you/app/api`, docs at `https://almighty.you/docs/api`, OpenAPI at `https://almighty.you/openapi.json`):

- `POST /api/v1/characters` (8 credits): image or text to rigged VRM 1.0/0.x, PMX (ZIP), FBX, GLB, STL
- `POST /api/v1/generate-3d` (3 credits): text or photo to textured PBR 3D model
- `POST /api/v1/rig` (3 credits): 65-bone humanoid auto-rigging with animations
- `POST /api/v1/texture` (2 credits): AI PBR retexturing
- `POST /api/v1/convert` (0 credits, free): synchronous 3D format conversion
