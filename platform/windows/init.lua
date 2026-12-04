local M = {}

---Entry point for the Windows part of the configuration, sets the default_prog
---because of the differences in executable files between Windows and Linux
---Other parts of the configuration are logically seperated into files and
---required here
---@param config Config Config object used to define the whole configuration
function M.apply(config)
    config.default_prog = { "zsh.exe", "--login", "-i" }
    require("platform.windows.fullscreen").setup()
end

return M
