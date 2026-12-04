local M = {}

local defaultProgram = { "zsh", "--login", "-i" }
--- Config is passed from wezterm.lua
---@param config Config
function M.apply(config)
    config.default_prog = defaultProgram
    config.enable_wayland = true
    config.window_decorations = "NONE"

    require("platform.linux.execDomains").apply(config, defaultProgram)
end

return M
