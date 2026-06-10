---============================================================================
--- DRK Macro Book Configuration - Shinbou
---============================================================================
local DRKMacroConfig = {}

-- Shinbou uses Macro Book 8, Page 1 for Dark Knight.
DRKMacroConfig.default = {book = 8, page = 1}

DRKMacroConfig.solo = {
    ['SAM'] = {book = 8, page = 1},
    ['WAR'] = {book = 8, page = 1},
    ['NIN'] = {book = 8, page = 1},
    ['DNC'] = {book = 8, page = 1},
    ['DRG'] = {book = 8, page = 1},
    ['RUN'] = {book = 8, page = 1},
    ['default'] = {book = 8, page = 1}
}

DRKMacroConfig.dualbox = {
    ['RDM'] = {['SAM'] = {book = 8, page = 1}, ['WAR'] = {book = 8, page = 1}, ['default'] = {book = 8, page = 1}},
    ['COR'] = {['SAM'] = {book = 8, page = 1}, ['WAR'] = {book = 8, page = 1}, ['default'] = {book = 8, page = 1}},
    ['GEO'] = {['SAM'] = {book = 8, page = 1}, ['WAR'] = {book = 8, page = 1}, ['default'] = {book = 8, page = 1}},
    ['default'] = {['default'] = {book = 8, page = 1}}
}

function DRKMacroConfig.get_for_subjob(subjob)
    subjob = subjob or 'default'
    if DRKMacroConfig.solo[subjob] then
        return DRKMacroConfig.solo[subjob]
    end
    return DRKMacroConfig.default
end

function DRKMacroConfig.get_drk_macro_info()
    return {
        job = 'DRK',
        default_book = DRKMacroConfig.default.book,
        default_page = DRKMacroConfig.default.page,
        current = DRKMacroConfig.default
    }
end

return DRKMacroConfig
