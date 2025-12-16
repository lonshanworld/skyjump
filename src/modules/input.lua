-----------------------------------------------------------------------------------------
-- INPUT - Input handling module
-----------------------------------------------------------------------------------------

local M = {}

local mousePressed = false
local mouseX = 0
local playerModule

function M.init(refs)
    playerModule = refs.playerModule
end

function M.getMouseState()
    return mousePressed, mouseX
end

function M.onTouch(event, gameState)
    if gameState ~= "playing" then return end
    
    if event.phase == "began" or event.phase == "moved" then
        mousePressed = true
        mouseX = event.x
    elseif event.phase == "ended" or event.phase == "cancelled" then
        mousePressed = false
        playerModule.velX = 0
    end
    
    return true
end

function M.onKey(event, gameState)
    if gameState ~= "playing" then return end
    
    if event.phase == "down" then
        if event.keyName == "left" or event.keyName == "a" then
            playerModule.velX = -300
        elseif event.keyName == "right" or event.keyName == "d" then
            playerModule.velX = 300
        end
    elseif event.phase == "up" then
        if event.keyName == "left" or event.keyName == "a" or 
           event.keyName == "right" or event.keyName == "d" then
            playerModule.velX = 0
        end
    end
    
    return true
end

return M
