local wezterm = require("wezterm")
local M = {}

function M.apply(config)
    config.ssh_domains = wezterm.default_ssh_domains()
    table.insert(config.ssh_domains, {
        username = "root",
        name = "openwrt",
        remote_address = "192.168.1.3",
        multiplexing = "None",
        ssh_option = {
            passwordauthentication = "no",
            identityfile = "~/.ssh/routerSSHKey",
            identitiesonly = "yes",
        },
    })
end

return M
