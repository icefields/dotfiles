local buttonTooltip = require("common.button_tooltip")
-- local notif = require("common.notification")
local config = require("config")
local apiBase = "https://wttr.in/" .. config.env.LOCATION_COORDINATES
local fetchWeatherScript = "curl -s '" .. apiBase .. "?Tm'"
local fetchWeatherIconScript = "curl -s '" .. apiBase .. "?m&format=%c+%t+%h'" -- "?format=%c'"
local fallbackLoadingText = "Loading weather ..."
local errorIconText = "󰼷"
-- local fallbackErrorText = "Error fetching weather"

local function getButton(args)
    -- local naughty = args.naughty
    -- local beautiful = args.beautiful
    local button = buttonTooltip(args, {
        tooltipScript = fetchWeatherScript,
        btnDefaultText =  "⸸",
        tooltipDefaultText = fallbackLoadingText,
        buttonIconScript = fetchWeatherIconScript,
        buttonClickScript = fetchWeatherIconScript,
        buttonWidth = 88,
        buttonIconCallback = function (_, icon, iconText)
            -- if the text is too long, that's probably an error message.
            -- if the text contains "not available", that's an error message.
            if #iconText > 20 or string.find(iconText, "not available", 1, true) then
                icon.text = errorIconText
            end
        end
    })
    return button
end

return getButton

