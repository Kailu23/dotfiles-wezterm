local M = {}

local wezterm = require("wezterm")
---@param config Config Config object used to define the whole configuration
---@param defaultProgram table defaultProgram is passed from linux/init.lua
---This function sets up exec_domains to protect the whole process from OOM
---killer by setting up a systemd-run per pane
function M.apply(config, defaultProgram)
    config.exec_domains = {
        wezterm.exec_domain("scoped", function(cmd)
            if not cmd.args or #cmd.args ~= #defaultProgram then
                return cmd
            end
            local is_default = true
            for i, arg in ipairs(defaultProgram) do
                if cmd.args[i] ~= arg then
                    is_default = false
                    break
                end
            end
            if not is_default then
                return cmd
            end

            local env = cmd.set_environment_variables
            local ident = "wezterm-pane-" .. env.WEZTERM_PANE
            local wrapped = {
                "/usr/bin/systemd-run",
                "--user",
                "--scope",
                "--description=Shell started by wezterm",
                "--same-dir",
                "--collect",
                "--unit=" .. ident,
                "--property=MemoryHigh=8G",
            }
            for _, arg in ipairs(cmd.args or { os.getenv("SHELL") }) do
                table.insert(wrapped, arg)
            end
            cmd.args = wrapped
            return cmd
        end),
    }
    config.default_domain = "scoped"
end

return M
