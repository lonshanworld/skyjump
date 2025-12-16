-----------------------------------------------------------------------------------------
-- BACKGROUND - Background and cloud management module
-----------------------------------------------------------------------------------------

local config = require("src.modules.config")

local M = {}
local backgroundLayers = {}
local currentBg = nil

function M.create(backgroundGroup, centerX, centerY, screenW, screenH, weather)
    local gradient = graphics.newGradient(
        {config.colors.sky1[1], config.colors.sky1[2], config.colors.sky1[3]},
        {config.colors.sky2[1], config.colors.sky2[2], config.colors.sky2[3]},
        "down"
    )
    
    local bg = display.newRect(backgroundGroup, centerX, centerY, screenW, screenH * 3)
    bg:setFillColor(gradient)
    currentBg = bg
    
    -- Clouds
    for layer = 1, 2 do
        local clouds = display.newGroup()
        backgroundGroup:insert(clouds)
        
        for i = 1, 8 do
            local cloudGroup = display.newGroup()
            clouds:insert(cloudGroup)
            
            local x = math.random(0, screenW)
            local y = math.random(-screenH * 2, screenH * 2)
            
            for j = 1, 5 do
                local circle = display.newCircle(cloudGroup, 
                    x + (j - 3) * 20, 
                    y + math.random(-5, 5),
                    math.random(15, 25)
                )
                circle:setFillColor(config.colors.cloud[1], config.colors.cloud[2], config.colors.cloud[3], config.colors.cloud[4])
            end
        end
        
        backgroundLayers[layer] = {group = clouds, speed = layer * 0.15}
    end
    
    return backgroundLayers
end

function M.update(weather)
    if not currentBg then return end
    
    local isNight = (weather.currentWeather == "starry")
    local color1, color2
    
    if isNight then
        color1 = config.colors.skyNight1
        color2 = config.colors.skyNight2
    else
        color1 = config.colors.sky1
        color2 = config.colors.sky2
    end
    
    local gradient = graphics.newGradient(
        {color1[1], color1[2], color1[3]},
        {color2[1], color2[2], color2[3]},
        "down"
    )
    
    currentBg:setFillColor(gradient)
end

return M
