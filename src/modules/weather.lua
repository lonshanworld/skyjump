-----------------------------------------------------------------------------------------
-- WEATHER - Weather system module
-----------------------------------------------------------------------------------------

local config = require("src.modules.config")

local M = {}
local raindrops = {}

M.currentWeather = "sunny"
M.isNight = false

function M.change()
    local weathers = {"sunny", "cloudy", "rainy", "starry"}
    M.currentWeather = weathers[math.random(1, #weathers)]
end

function M.toggleDayNight()
    M.isNight = not M.isNight
    -- If it's night, force starry weather, otherwise choose from day weather
    if M.isNight then
        M.currentWeather = "starry"
    else
        local dayWeathers = {"sunny", "cloudy", "rainy"}
        M.currentWeather = dayWeathers[math.random(1, #dayWeathers)]
    end
end

function M.createRaindrop(weatherGroup)
    if M.currentWeather ~= "rainy" then return end
    
    local drop = display.newLine(weatherGroup, 
        math.random(0, display.contentWidth), -20,
        math.random(0, display.contentWidth), -10
    )
    drop:setStrokeColor(config.colors.rain[1], config.colors.rain[2], config.colors.rain[3], config.colors.rain[4])
    drop.strokeWidth = 2
    drop.speed = math.random(15, 25)
    table.insert(raindrops, drop)
    
    transition.to(drop, {
        time = 1500,
        alpha = 0,
        onComplete = function()
            display.remove(drop)
            for i = #raindrops, 1, -1 do
                if raindrops[i] == drop then
                    table.remove(raindrops, i)
                    break
                end
            end
        end
    })
end

function M.update(weatherGroup)
    if M.currentWeather == "rainy" then
        if math.random(1, 3) == 1 then
            M.createRaindrop(weatherGroup)
        end
    end
    
    for i = #raindrops, 1, -1 do
        local drop = raindrops[i]
        if drop and drop.y then
            drop.y = drop.y + drop.speed
        end
    end
end

function M.clear()
    for i = #raindrops, 1, -1 do
        display.remove(raindrops[i])
    end
    raindrops = {}
end

function M.getIcon()
    if M.currentWeather == "sunny" then
        return "SUN"
    elseif M.currentWeather == "cloudy" then
        return "CLOUD"
    elseif M.currentWeather == "rainy" then
        return "RAIN"
    elseif M.currentWeather == "starry" then
        return "NIGHT"
    end
end

function M.getCurrentEffects(config)
    return config.weatherEffects[M.currentWeather] or config.weatherEffects.sunny
end

return M
