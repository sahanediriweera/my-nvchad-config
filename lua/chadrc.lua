-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "material-deep-ocean",
  -- hl_override = {
  --   Comment = { italic = true },
  --   ["@comment"] = { italic = true },
  -- },
}

M.ui = {
  statusline = {
    theme = "default",
    separator_style = "round",
    overriden_modules = function(modules)
      -- Custom clock function
      local function clock()
        return "🕒 " .. os.date("%H:%M")
      end

      -- Add clock to the right section
      table.insert(modules.right, clock)
    end,
  },
  -- You can also enable this if needed:
  -- tabufline = { lazyload = false },
}

-- M.nvdash = { load_on_startup = true }

return M
