local wezterm = require("wezterm") ---@type Wezterm
local ssh_domains = require("ssh_domains")
local mux = wezterm.mux
local settings = require("settings")
local keys = require("keys")
local events = require("events")
local linux = require("platform.linux")
local windows = require("platform.windows")

local config = wezterm.config_builder() ---@type Config

local target = wezterm.target_triple

settings.apply(config)
keys.apply(config)
ssh_domains.apply(config)

if target:find("linux") then
    linux.apply(config)
elseif target:find("windows") then
    windows.apply(config)
end

return config
