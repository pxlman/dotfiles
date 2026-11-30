-- ========================================
-- LAYOUT CONFIGURATION
-- Window layout and tiling settings
-- ========================================

local vars = require("config.variables")

hl.config({
    -- ========================================
    -- DWINDLE LAYOUT
    -- ========================================
    dwindle = {
        preserve_split = true,
        smart_split = false,
        smart_resizing = false,
    },

    -- ========================================
    -- MASTER LAYOUT
    -- ========================================
    master = {
        new_status = "master",
        mfact = vars.masterRatio,
    },
})
