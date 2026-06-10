---============================================================================
--- DRK TP Bonus Configuration - Shinbou Inventory-Verified Revision
---============================================================================
local DRKTPConfig = {
    pieces = {
        {
            slot = "left_ear",
            name = "Moonshade Earring",
            bonus = 250
        }
    },

    -- Shinbou's exported DRK weapons do not include Anguta, so no main-weapon
    -- TP bonus is declared here.
    weapons = {}
}

function DRKTPConfig.get_weapon_bonus(weapon_name)
    if not weapon_name then
        return 0
    end

    for _, weapon in ipairs(DRKTPConfig.weapons) do
        if weapon_name == weapon.name then
            return weapon.bonus
        end
    end

    return 0
end

_G.DRKTPConfig = DRKTPConfig
return DRKTPConfig
