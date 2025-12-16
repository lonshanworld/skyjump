-----------------------------------------------------------------------------------------
-- GAMESTATE - Game state and logic management module
-----------------------------------------------------------------------------------------

local M = {}

-- State variables
M.state = "menu"
M.score = 0
M.highScore = 0
M.highestY = 0
M.cameraY = 0
M.weatherTimer = 0
M.dayNightTimer = 0

-- References (set by main)
local gameGroup, uiModule, platformModule, powerupModule, playerModule
local backgroundLayers = {}
local screenH, screenW

function M.init(refs)
    gameGroup = refs.gameGroup
    uiModule = refs.uiModule
    platformModule = refs.platformModule
    powerupModule = refs.powerupModule
    playerModule = refs.playerModule
    backgroundLayers = refs.backgroundLayers
    screenH = refs.screenH
    screenW = refs.screenW
end

function M.updateCamera()
    local player = playerModule.instance
    if not player or not player.y then return end
    
    local targetY = screenH * 0.65 - player.y
    
    if targetY > M.cameraY then
        -- Smooth camera follow
        local diff = targetY - M.cameraY
        M.cameraY = M.cameraY + (diff * 0.15)
        gameGroup.y = M.cameraY
        
        -- Pou-style scoring: only when reaching NEW highest point
        if player.y < M.highestY then
            M.highestY = player.y
            -- Score is distance climbed divided by unit
            local newScore = math.floor((screenH - 100 - M.highestY) / 40)
            if newScore > M.score then
                M.score = newScore
                uiModule.updateScore(M.score)
                
                if M.score > M.highScore then
                    M.highScore = M.score
                    uiModule.updateHighScore(M.highScore)
                end
            end
        end
        
        for i, layer in ipairs(backgroundLayers) do
            if layer.group then
                layer.group.y = M.cameraY * layer.speed
            end
        end
    end
end

function M.generatePlatforms(platformGroup, config, createPowerUpCallback)
    local player = playerModule.instance
    if not player then return end
    
    local highestPlatform = 0
    local lastPlatformType = nil
    for _, platform in ipairs(platformModule.list) do
        if platform.y and platform.y < highestPlatform then
            highestPlatform = platform.y
            lastPlatformType = platform.platformType
        end
    end
    
    local lowestNeeded = player.y - screenH * 2
    
    while highestPlatform > lowestNeeded do
        -- Use smaller gap after spring platforms
        local gapConfig = (lastPlatformType == "spring") and config.springGap or config.platformGap
        local gap = math.random(gapConfig.min, gapConfig.max)
        highestPlatform = highestPlatform - gap
        
        local newPlatform = platformModule.create(platformGroup, highestPlatform)
        lastPlatformType = newPlatform.platformType
        
        if math.random(1, 8) == 1 and createPowerUpCallback then
            createPowerUpCallback(math.random(60, screenW - 60), highestPlatform - 60)
        end
    end
end

function M.checkGameOver(showGameOverCallback)
    local player = playerModule.instance
    if player and player.y then
        -- Game over if player falls below visible bottom
        local screenBottom = -M.cameraY + screenH
        if player.y > screenBottom + 150 then
            M.state = "gameover"
            timer.performWithDelay(100, showGameOverCallback)
        end
    end
end

function M.reset()
    M.state = "playing"
    M.score = 0
    M.cameraY = 0
    M.highestY = screenH - 100
    M.weatherTimer = 0
    M.dayNightTimer = 0
end

return M
