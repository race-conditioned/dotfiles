# Server Configurations

## Deno

- **Server:** `deno`
- **Configured in:** `lua/plugins.lua`
- **Root Directory:** Detected by `deno.json`, `deno.jsonc`, or `.git`
- **Settings:** Formatting disabled to avoid conflicts with `tsserver` when both are active.

## TSServer (TypeScript/JavaScript)

- **Server:** `tsserver`
- **Configured in:** `lua/plugins.lua`
- **Root Directory:** Detected by `package.json`, `tsconfig.json`, `jsconfig.json`, or `.git`
- **Settings:** Formatting disabled (optional).
- **Notes:** If using with `deno`, ensure that `deno` doesn't interfere with `tsserver` by selectively enabling/disabling based on project type.
