local function addFilter(manager)
  local originalRows = manager.modRows
  local originalRefresh = manager.refresh
  local activeOnly = true

  function manager:modRows()
    local original = originalRows(self)
    local rows = {
      {
        label = activeOnly and "FILTER - ENABLED" or "FILTER - ALL",
        action = function()
          activeOnly = not activeOnly
          self.cursor, self.scroll = 1, 1
        end,
      },
    }

    if not activeOnly then
      for _, row in ipairs(original) do
        rows[#rows + 1] = row
      end
      return rows
    end

    -- Keep each category header only if one of its rows passes the filter.
    local header
    for _, row in ipairs(original) do
      if row.header then
        header = row
      elseif row.mod and row.mod.enabled and self:runsHere(row.mod) then
        if header then
          rows[#rows + 1] = header
          header = nil
        end
        rows[#rows + 1] = row
      end
    end
    if #rows == 1 then
      rows[2] = { header = true, label = "NO ENABLED MODS" }
    end
    return rows
  end

  function manager:refresh()
    originalRefresh(self)
    -- A staged disable can remove the selected row while returning from details.
    if activeOnly and self.screen == "list" and self.tab == 1 then
      self:snapCursor()
      self.scroll = math.min(self.scroll, self.cursor)
    end
  end

  manager.cursor, manager.scroll = 1, 1
end

return function(mod)
  mod.events:on("game.ready", function(event)
    local game = event.game
    if not game or not game.mods then return end

    local menu = require("src.ui.game3.mod_manager")
    local loaders = menu._filtreModsEmeraudeLoaders
    if not loaders then
      -- Identify running sessions without retaining them after the launcher returns.
      loaders = setmetatable({}, { __mode = "k" })
      menu._filtreModsEmeraudeLoaders = loaders
      local show = menu.show
      function menu.show(options)
        local previous = menu._mgr
        local result = show(options)
        local manager = menu._mgr
        local currentGame = options and options.game
        if manager and manager ~= previous and currentGame and loaders[currentGame.mods] then
          addFilter(manager)
        end
        return result
      end
    end
    loaders[game.mods] = true
  end)
end
