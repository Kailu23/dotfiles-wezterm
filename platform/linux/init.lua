local M = {}

local defaultProgram = { "zsh", "--login", "-i" }
---Entry point for the Linux part of the configuration, sets the default_prog
---because of the differences in executable files between Windows and Linux
---Other parts of the configuration are logically seperated into files and
---required here
---@param config Config Config object used to define the whole configuration
function M.apply(config)
    config.default_prog = defaultProgram
    config.enable_wayland = true
    config.window_decorations = "NONE"

    require("platform.linux.execDomains").apply(config, defaultProgram)
end

return M
