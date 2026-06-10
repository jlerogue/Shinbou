---============================================================================
--- DRK Lockstyle Configuration - Shinbou
---============================================================================
local DRKLockstyleConfig = {}

DRKLockstyleConfig.default = 1
DRKLockstyleConfig.by_subjob = {
    ['SAM'] = 1,
    ['WAR'] = 1,
    ['NIN'] = 1,
    ['DNC'] = 1,
    ['DRG'] = 1,
    ['RUN'] = 1,
    ['default'] = 1
}

function DRKLockstyleConfig.get_style(subjob)
    subjob = subjob or 'default'
    if DRKLockstyleConfig.by_subjob and DRKLockstyleConfig.by_subjob[subjob] then
        return DRKLockstyleConfig.by_subjob[subjob]
    end
    return DRKLockstyleConfig.default
end

function DRKLockstyleConfig.get_info()
    return {
        job = 'DRK',
        default_style = DRKLockstyleConfig.default
    }
end

DRKLockstyleConfig.style = DRKLockstyleConfig.default

return DRKLockstyleConfig
