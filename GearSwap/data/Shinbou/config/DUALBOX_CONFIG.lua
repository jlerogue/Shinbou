---============================================================================
--- Dual-Boxing Configuration - Shinbou
---============================================================================
--- Role: MAIN - Reçoit les mises à jour des personnages ALT
---
--- @file config/DUALBOX_CONFIG.lua
--- @version 2.0
---============================================================================

local DualBoxConfig = {}

DualBoxConfig.role = "main"
DualBoxConfig.character_name = "Shinbou"
DualBoxConfig.alt_character = "Unknown"

DualBoxConfig.enabled = false
DualBoxConfig.timeout = 30
DualBoxConfig.debug = false

-- Legacy aliases
DualBoxConfig.main_name = DualBoxConfig.character_name
DualBoxConfig.alt_name = DualBoxConfig.alt_character

return DualBoxConfig
