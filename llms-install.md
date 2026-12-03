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
