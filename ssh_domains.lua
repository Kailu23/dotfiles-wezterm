local wezterm = require("wezterm")
local M = {}

---This file sets up ssh connections.
---First it autoreads from ~/.ssh/config and populates the ssh_domains table
---Then the user added ssh connections are inserted into the table
---@param config Config Config object used to define the whole configuration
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
