# Installing Almighty 3D MCP Server (`you.almighty/3d-tools`)

Almighty 3D exposes a remote Streamable HTTP MCP server with **OAuth 2.1** (RFC 9728 / RFC 8414 / RFC 7591 Dynamic Client Registration + PKCE S256) at:

`https://almighty.you/api/mcp/connect`

No local build or manual API key is required: OAuth-capable clients (Claude, Cursor, Grok, VS Code, Windsurf) sign in once via the Allow screen and receive zero-login Stripe Checkout refill links automatically on low-balance or HTTP 402 responses.

For keyless read-only planning tools (format routing, engine code generation, free browser tool discovery), `https://almighty.you/api/mcp` also stays available without authentication.

## Add to Cursor / Windsurf / Cline

Add the following entry to `.cursor/mcp.json` or `cline_mcp_settings.json`:

```json
{
  "mcpServers": {
    "almighty-3d": {
      "url": "https://almighty.you/api/mcp/connect"
    }
  }
}
```

## Add to Claude Code

```bash
claude mcp add --transport http almighty-3d https://almighty.you/api/mcp/connect
```

## Add to VS Code (`.vscode/mcp.json`)

```json
{
  "servers": {
    "almighty-3d": {
      "type": "http",
      "url": "https://almighty.you/api/mcp/connect"
    }
  }
}
```

## Verify installation

Call `list_presets` or `check_balance` (free) to confirm connection, or run `convert_3d_model` / `generate_3d_model` / `create_rigged_character` for full commercial GLB, Mixamo-ready FBX, VRM, USDZ, and STL output. Docs: https://almighty.you/mcp


## Live2D Layered PSD, VRChat & 2027 Validator CLIs
- Picture to 20-layer Live2D Cubism PSD ($5 Look-First, 4 for $15, 10 for $30): https://almighty.you/image-to-live2d (free CC0 practice PSDs: https://almighty.you/free-live2d-psd)
- Zero-dependency MIT VRM/VRChat/PMX & Live2D PSD (8BPS) validators + EN/JA/KO benchmarks: https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/live2d-vrm-vtuber-2027/
