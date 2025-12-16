-----------------------------------------------------------------------------------------
-- UI - User interface management module
-----------------------------------------------------------------------------------------

local config = require("src.modules.config")

local M = {}
local scoreText, highScoreText
local weatherIcon
local menuGroup, gameOverGroup

function M.createGameUI(uiGroup, centerX, centerY, screenW, screenH)
    -- Score background
    local scoreBg = display.newRoundedRect(uiGroup, centerX, 32 * config.scale, 
        screenW * 0.45, 42 * config.scale, 21)
    scoreBg:setFillColor(0, 0, 0, 0.3)
    
    scoreText = display.newText({
        parent = uiGroup,
        text = "0",
        x = centerX,
        y = 28 * config.scale,
        font = native.systemFontBold,
        fontSize = config.fontSize.large
    })
    scoreText:setFillColor(1, 1, 1)
    scoreText.strokeWidth = 3
    scoreText:setStrokeColor(0, 0, 0, 0.5)
    
    highScoreText = display.newText({
        parent = uiGroup,
        text = "Best: 0",
        x = centerX,
        y = 55 * config.scale,
        font = native.systemFont,
        fontSize = config.fontSize.small
    })
    highScoreText:setFillColor(1, 1, 1, 0.9)
    highScoreText.strokeWidth = 2
    highScoreText:setStrokeColor(0, 0, 0, 0.4)
end

function M.createWeatherIcon(uiGroup, screenW, screenH, weather)
    if weatherIcon then
        display.remove(weatherIcon)
    end
    
    weatherIcon = display.newGroup()
    uiGroup:insert(weatherIcon)
    
    local iconX = screenW - 30 * config.scale
    local iconY = 30 * config.scale
    local size = 12 * config.scale
    
    local bg = display.newRoundedRect(weatherIcon, iconX, iconY, 50 * config.scale, 35 * config.scale, 8)
    bg:setFillColor(0, 0, 0, 0.5)
    
    if weather.currentWeather == "sunny" then
        -- Sun circle
        local sun = display.newCircle(weatherIcon, iconX, iconY, size * 0.7)
        sun:setFillColor(1, 0.9, 0.3)
        -- Sun rays
        for i = 0, 7 do
            local angle = math.rad(i * 45)
            local ray = display.newLine(weatherIcon, 
                iconX + math.cos(angle) * size * 0.9, 
                iconY + math.sin(angle) * size * 0.9,
                iconX + math.cos(angle) * size * 1.3, 
                iconY + math.sin(angle) * size * 1.3
            )
            ray:setStrokeColor(1, 0.9, 0.3)
            ray.strokeWidth = 2
        end
    elseif weather.currentWeather == "cloudy" then
        -- Cloud shapes
        local c1 = display.newCircle(weatherIcon, iconX - size * 0.5, iconY, size * 0.5)
        c1:setFillColor(0.9, 0.9, 0.95)
        local c2 = display.newCircle(weatherIcon, iconX, iconY - size * 0.3, size * 0.6)
        c2:setFillColor(0.9, 0.9, 0.95)
        local c3 = display.newCircle(weatherIcon, iconX + size * 0.5, iconY, size * 0.5)
        c3:setFillColor(0.9, 0.9, 0.95)
    elseif weather.currentWeather == "rainy" then
        -- Cloud
        local c1 = display.newCircle(weatherIcon, iconX - size * 0.4, iconY - size * 0.3, size * 0.4)
        c1:setFillColor(0.6, 0.6, 0.7)
        local c2 = display.newCircle(weatherIcon, iconX, iconY - size * 0.5, size * 0.5)
        c2:setFillColor(0.6, 0.6, 0.7)
        local c3 = display.newCircle(weatherIcon, iconX + size * 0.4, iconY - size * 0.3, size * 0.4)
        c3:setFillColor(0.6, 0.6, 0.7)
        -- Rain drops
        for i = -1, 1 do
            local drop = display.newLine(weatherIcon, 
                iconX + i * size * 0.5, iconY + size * 0.3,
                iconX + i * size * 0.5, iconY + size * 0.7
            )
            drop:setStrokeColor(0.5, 0.7, 1)
            drop.strokeWidth = 2
        end
    elseif weather.currentWeather == "starry" then
        -- Moon crescent
        local moon = display.newCircle(weatherIcon, iconX, iconY, size * 0.7)
        moon:setFillColor(0.95, 0.95, 0.8)
        local shadow = display.newCircle(weatherIcon, iconX + size * 0.4, iconY - size * 0.1, size * 0.6)
        shadow:setFillColor(0.16, 0.2, 0.35)
        -- Stars
        for i = 1, 3 do
            local sx = iconX + (i - 2) * size * 0.8
            local sy = iconY + size * 0.6
            local star = display.newLine(weatherIcon, sx - 3, sy, sx + 3, sy)
            star:setStrokeColor(1, 1, 0.9)
            star.strokeWidth = 2
            local star2 = display.newLine(weatherIcon, sx, sy - 3, sx, sy + 3)
            star2:setStrokeColor(1, 1, 0.9)
            star2.strokeWidth = 2
        end
    end
end

function M.updateScore(score)
    if scoreText then
        scoreText.text = tostring(score)
    end
end

function M.updateHighScore(highScore)
    if highScoreText then
        highScoreText.text = "Best: " .. highScore
    end
end

function M.showMenu(uiGroup, centerX, centerY, screenW, screenH, startCallback)
    menuGroup = display.newGroup()
    uiGroup:insert(menuGroup)
    
    -- Title shadow
    local titleShadow = display.newText({
        parent = menuGroup,
        text = "SKY JUMP",
        x = centerX + 2,
        y = centerY - 80 * config.scale - 2,
        font = native.systemFontBold,
        fontSize = config.fontSize.huge
    })
    titleShadow:setFillColor(0, 0, 0, 0.3)
    
    local title = display.newText({
        parent = menuGroup,
        text = "SKY JUMP",
        x = centerX,
        y = centerY - 80 * config.scale,
        font = native.systemFontBold,
        fontSize = config.fontSize.huge
    })
    title:setFillColor(1, 1, 1)
    title.strokeWidth = 4
    title:setStrokeColor(0, 0, 0, 0.6)
    
    local subtitleBg = display.newRoundedRect(menuGroup, centerX, centerY - 25 * config.scale, screenW * 0.7, 35 * config.scale, 8)
    subtitleBg:setFillColor(0, 0, 0, 0.5)
    
    local subtitle = display.newText({
        parent = menuGroup,
        text = "Reach for the Stars!",
        x = centerX,
        y = centerY - 25 * config.scale,
        font = native.systemFont,
        fontSize = config.fontSize.medium
    })
    subtitle:setFillColor(1, 1, 1)
    subtitle.strokeWidth = 3
    subtitle:setStrokeColor(0, 0, 0, 0.8)
    
    -- Responsive button sizing with touch-friendly dimensions
    local btnW = math.max(config.buttonMinWidth or 100, screenW * 0.6)
    local btnH = math.max(config.buttonHeight or 44, 50 * config.scale)
    local btnY = centerY + 45 * config.scale
    
    -- Button shadow
    local btnShadow = display.newRoundedRect(menuGroup, centerX + 2, btnY + 2, btnW, btnH, 10)
    btnShadow:setFillColor(0, 0, 0, 0.3)
    
    local playBtn = display.newRoundedRect(menuGroup, centerX, btnY, btnW, btnH, 10)
    playBtn:setFillColor(0.25, 0.75, 0.35)
    playBtn.strokeWidth = 2
    playBtn:setStrokeColor(0.15, 0.55, 0.25)
    
    local playText = display.newText({
        parent = menuGroup,
        text = "PLAY",
        x = centerX,
        y = btnY,
        font = native.systemFontBold,
        fontSize = config.fontSize.large
    })
    playText:setFillColor(1, 1, 1)
    
    local instructionsBg = display.newRoundedRect(menuGroup, centerX, centerY + 110 * config.scale, screenW * 0.85, 50 * config.scale, 8)
    instructionsBg:setFillColor(0, 0, 0, 0.5)
    
    local instructions = display.newText({
        parent = menuGroup,
        text = "Click & Hold to Move • Arrow Keys or A/D\nLand on platforms • Avoid falling!",
        x = centerX,
        y = centerY + 110 * config.scale,
        font = native.systemFont,
        fontSize = config.fontSize.small,
        align = "center"
    })
    instructions:setFillColor(1, 1, 1)
    instructions.strokeWidth = 3
    instructions:setStrokeColor(0, 0, 0, 0.8)
    
    local function startGame()
        display.remove(menuGroup)
        menuGroup = nil
        if startCallback then startCallback() end
    end
    
    playBtn:addEventListener("tap", startGame)
    playText:addEventListener("tap", startGame)
    
    return menuGroup
end

function M.showGameOver(uiGroup, centerX, centerY, screenW, screenH, score, highScore, retryCallback)
    gameOverGroup = display.newGroup()
    uiGroup:insert(gameOverGroup)
    
    -- Full screen overlay
    local overlay = display.newRect(gameOverGroup, centerX, centerY, screenW * 2, screenH * 2)
    overlay:setFillColor(0, 0, 0, 0.75)
    
    -- Compact stats panel - positioned at screen center
    local panelW = screenW * 0.75
    local panelH = screenH * 0.4
    local panel = display.newRoundedRect(gameOverGroup, centerX, centerY, panelW, panelH, 12)
    panel:setFillColor(config.colors.uiDark[1], config.colors.uiDark[2], config.colors.uiDark[3], 0.92)
    panel.strokeWidth = 2
    panel:setStrokeColor(0.3, 0.3, 0.4)
    
    local gameOverText = display.newText({
        parent = gameOverGroup,
        text = "GAME OVER",
        x = centerX,
        y = centerY - 80 * config.scale,
        font = native.systemFontBold,
        fontSize = config.fontSize.large
    })
    gameOverText:setFillColor(1, 0.5, 0.5)
    gameOverText.strokeWidth = 3
    gameOverText:setStrokeColor(0.3, 0, 0)
    
    local finalScore = display.newText({
        parent = gameOverGroup,
        text = "Score: " .. score,
        x = centerX,
        y = centerY - 20 * config.scale,
        font = native.systemFontBold,
        fontSize = config.fontSize.medium
    })
    finalScore:setFillColor(1, 1, 1)
    finalScore.strokeWidth = 3
    finalScore:setStrokeColor(0, 0, 0, 0.5)
    
    local bestScore = display.newText({
        parent = gameOverGroup,
        text = "Best: " .. highScore,
        x = centerX,
        y = centerY + 15 * config.scale,
        font = native.systemFont,
        fontSize = config.fontSize.normal
    })
    bestScore:setFillColor(1, 1, 1, 0.9)
    bestScore.strokeWidth = 2
    bestScore:setStrokeColor(0, 0, 0, 0.4)
    
    -- Responsive button sizing with touch-friendly dimensions
    local btnW = math.max(config.buttonMinWidth or 100, screenW * 0.5)
    local btnH = math.max(config.buttonHeight or 44, 45 * config.scale)
    local btnY = centerY + 70 * config.scale
    
    local retryBtn = display.newRoundedRect(gameOverGroup, centerX, btnY, btnW, btnH, 8)
    retryBtn:setFillColor(0.25, 0.75, 0.35)
    retryBtn.strokeWidth = 2
    retryBtn:setStrokeColor(0.15, 0.55, 0.25)
    
    local retryText = display.newText({
        parent = gameOverGroup,
        text = "RETRY",
        x = centerX,
        y = btnY,
        font = native.systemFontBold,
        fontSize = config.fontSize.medium
    })
    retryText:setFillColor(1, 1, 1)
    
    local function restart()
        display.remove(gameOverGroup)
        gameOverGroup = nil
        if retryCallback then retryCallback() end
    end
    
    retryBtn:addEventListener("tap", restart)
    retryText:addEventListener("tap", restart)
    
    return gameOverGroup
end

return M
