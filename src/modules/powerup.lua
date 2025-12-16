-----------------------------------------------------------------------------------------
-- POWERUP - Power-up management module
-----------------------------------------------------------------------------------------

local config = require("src.modules.config")
local physics = require("physics")

local M = {}
local powerUps = {}

function M.create(powerUpGroup, x, y)
    local pType = config.powerUpTypes[math.random(1, #config.powerUpTypes)]
    
    local powerUp = display.newCircle(powerUpGroup, x, y, 15)
    powerUp:setFillColor(pType.color[1], pType.color[2], pType.color[3])
    powerUp.strokeWidth = 3
    powerUp:setStrokeColor(1, 1, 1)
    powerUp.name = "powerup"
    powerUp.powerType = pType.name
    powerUp.effectText = pType.effect
    
    local icon = display.newCircle(powerUpGroup, x, y, 8)
    icon:setFillColor(1, 1, 1)
    powerUp.icon = icon
    
    physics.addBody(powerUp, "static", {isSensor = true})
    table.insert(powerUps, powerUp)
    
    transition.to(powerUp, {
        time = 1500,
        y = y - 15,
        iterations = -1,
        transition = easing.inOutSine
    })
    
    return powerUp
end

function M.cleanup(cameraY, screenH)
    for i = #powerUps, 1, -1 do
        local powerUp = powerUps[i]
        if powerUp.y and powerUp.y - cameraY > screenH + 100 then
            if powerUp.icon then display.remove(powerUp.icon) end
            display.remove(powerUp)
            table.remove(powerUps, i)
        end
    end
end

function M.clear()
    for i = #powerUps, 1, -1 do
        if powerUps[i].icon then display.remove(powerUps[i].icon) end
        display.remove(powerUps[i])
    end
    powerUps = {}
end

function M.getPowerUps()
    return powerUps
end

return M
