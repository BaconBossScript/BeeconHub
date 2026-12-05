# Beecon Hub UI (`BeeconUI.lua`)

Branded Fluent-compatible Roblox UI library designed around the **Beecon Hub** visual identity (**Obsidian Charcoal** + **Honey Gold `#FAC424`** + **Bacon Amber `#F97316`**).

## Quick Load

```lua
local BeeconUI, SaveManager, InterfaceManager = loadstring(
    game:HttpGet("https://raw.githubusercontent.com/BaconBossScript/BeeconHub/main/BeeconUI.lua")
)()
```

Exports both `getgenv().BeeconUI` and `getgenv().Fluent` for 100% compatibility with existing Fluent / FluentPlus scripts and `ToggleUI`.

## Key Features

- **Official `"Beecon"` Theme (Default):** Obsidian-charcoal surfaces (`#101219`), crisp `#191C27` cards, luminous Honey Gold active states (`#FAC424`), and Crispy Bacon Amber highlights (`#F97316`), with zero heavy 3D `AcrylicBlur` GPU overhead by default.
- **O(1) Theme Engine:** Eliminates `O(N^2)` full-registry rebuilds on element creation so multi-tab hubs (200+ controls) mount smoothly.
- **Collapsible Section Cards:**
  ```lua
  Tabs.Farming:AddSection("Advanced Settings", { Collapsed = true })
  -- Supports Tab:AddSection("Title"), Tab:AddSection("Title", "icon"), and Tab:AddSection({ Title = "...", Collapsed = true })
  ```
  Elements added after `Tab:AddSection(...)` automatically group into that section card and show a live `N ON` pill badge when toggles are active.
- **Global Cross-Tab Search:** Sidebar search filters controls across every tab in real time, displays `[Tab > Section]` result badges, and clicks straight to the target tab, auto-expands collapsed sections, scrolls into view, and flashes a gold highlight.
- **Sidebar Active Badges:** Tabs automatically display compact Honey Gold counters showing how many toggles are enabled inside each tab.
- **Upgraded Dropdowns:** Lazy-built item lists, inline search (`>= 6` items by default), Multi `All` / `Clear` action bar, viewport bounds clamping, and optional `[1] [2] [3]` priority order badges (`Ordered = true`).
- **Clean Layering & ToggleUI Integration:** Mounts in `gethui()` / `CoreGui` at `DisplayOrder = 100` (above game HUDs, below `BeeconHub_BorderlessToggle` at `DisplayOrder = 999999`) with full support for `ToggleUI`.
