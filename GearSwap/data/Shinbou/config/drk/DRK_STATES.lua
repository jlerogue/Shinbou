---============================================================================
--- DRK State Configuration - Shinbou Inventory-Verified Revision
---============================================================================
local DRKStates = {}

function DRKStates.configure()
    -- Normal: stronger TP set; PDT: full Sakpata/DT safety; Accu: accuracy swaps.
    state.HybridMode:options('PDT', 'Normal', 'Accu')
    state.HybridMode:set('PDT')

    -- Only cycle weapons found in Shinbou's export.
    state.MainWeapon = M{
        ['description'] = 'Main Weapon',
        'Caladbolg',
        'Apocalypse',
        'CrepuscularScythe',
        'DeaconScythe',
        'Montante',
        'KajaClaymore',
        'Naegling',
        'SakpataSword',
        'Loxotic'
    }
    state.MainWeapon:set('Caladbolg')

    state.FastCast = M{
        ['description'] = 'Fast Cast %',
        0, 10, 20, 30, 40, 50, 60, 70, 80
    }
    state.FastCast:set(0)
end

function DRKStates.validate()
    if not state.HybridMode then
        return false, 'HybridMode state not configured'
    end
    if not state.MainWeapon then
        return false, 'MainWeapon state not configured'
    end
    return true, 'All DRK states configured successfully'
end

return DRKStates
