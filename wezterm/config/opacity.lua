local wezterm = require('wezterm')

-- The active opacity toggle is centralized in config.bindings.
--[[
wezterm.on('toggle-opacity', function(window, pane)
   local overrides = window:get_config_overrides() or {}
   if not overrides.window_background_opacity then
      overrides.window_background_opacity = 0.75
   else
      overrides.window_background_opacity = 1
   end
   window:set_config_overrides(overrides)
end)
]]

return {
   window_decorations = 'RESIZE',
   hide_tab_bar_if_only_one_tab = true,
   -- The opacity key is defined in config.bindings.
   --[[
   keys = {
      {
         key = 'B',
         mods = 'CTRL',
         action = wezterm.action.EmitEvent('toggle-opacity'),
      },
   },
   ]]
}
