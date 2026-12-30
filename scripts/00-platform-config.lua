-- Load platform-specific config: ~~/mpv-{platform}.conf
-- mpv.conf has no conditional include, so dispatch on the `platform` property here.
-- Runs in the script's main chunk, which mpv finishes before playback starts.
local utils = require "mp.utils"

local platform_names = { darwin = "macos" }

local platform = mp.get_property("platform")
if not platform then
    mp.msg.warn("platform property unavailable; skipping platform config")
    return
end

local name = platform_names[platform] or platform
local path = mp.command_native({ "expand-path", "~~/mpv-" .. name .. ".conf" })

if not utils.file_info(path) then
    mp.msg.verbose("no platform config at " .. path)
    return
end

if mp.commandv("load-config-file", path) then
    mp.msg.verbose("loaded " .. path)
else
    mp.msg.error("failed to load " .. path)
end
