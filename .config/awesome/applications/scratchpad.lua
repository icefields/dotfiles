local awful = require("awful")
local gtimer = require("gears.timer")

local scratchClass  = "stscratch"
local scratchClient = nil
local spawning      = false

local termCols = 140
local termRows = 34
local SCRATCH_CMD = {
    "st", "-c", scratchClass,
    "-g", termCols .. "x" .. termRows,
    "-e", "tmux", "new", "-A", "-s", "quake",
}

local function isScratch(c)
    return c.class == scratchClass
end

client.connect_signal("request::manage", function(c) -- was "manage"
    if isScratch(c) then
        scratchClient = c
    end
end)

client.connect_signal("property::class", function(c)
    if isScratch(c) then
        scratchClient = c
    end
end)

client.connect_signal("request::unmanage", function(c) -- was "unmanage"
    if c == scratchClient then
        scratchClient = nil
    end
end)

local function toggleScratch()
    local c = scratchClient

    if not c then
        if spawning then return end
        spawning = true
        gtimer {
            timeout     = 0.5,
            autostart   = true,
            single_shot = true,
            callback    = function() spawning = false end,
        }
        awful.spawn(SCRATCH_CMD)
        -- awful.spawn("st -c " .. scratchClass .. " -g 140x34")
        return
    end

    local currentTag = awful.screen.focused().selected_tag

    -- is the scratchpad on the tag we are viewing?
    local here = false
    if currentTag then
        for _, t in pairs(c:tags()) do
            if t == currentTag then
                here = true
                break
            end
        end
    end

    -- here AND focused is the only "close it" case.
    -- anything else (other tag, backgrounded, hidden, minimized)
    -- is a "bring it forward" case.
    if here and c.active then
        c.hidden = true
    else
        if currentTag then c:move_to_tag(currentTag) end
        c.below = false -- lift out of the background layer if parked there
        c.hidden = false
        c:activate { context = "scratchpad", raise = true }
    end
end

return {
    toggleScratch = toggleScratch
}

