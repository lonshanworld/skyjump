-----------------------------------------------------------------------------------------
--
-- SKY JUMP - Professional Portfolio Project  
-- Clean modular architecture with separation of concerns
--
-----------------------------------------------------------------------------------------

display.setStatusBar(display.HiddenStatusBar)

-- Physics setup
local physics = require("physics")
physics.start()
physics.setGravity(0, 30)

-- Import all modules
local config = require("src.modules.config")
local weather = require("src.modules.weather")
local playerModule = require("src.modules.player")
local platformModule = require("src.modules.platform")
local particleModule = require("src.modules.particle")
local backgroundModule = require("src.modules.background")
local uiModule = require("src.modules.ui")
local powerupModule = require("src.modules.powerup")
local gamestateModule = require("src.modules.gamestate")
local collisionModule = require("src.modules.collision")
local inputModule = require("src.modules.input")

-- Seed random
math.randomseed(os.time())

-----------------------------------------------------------------------------------------
-- DISPLAY GROUPS
-----------------------------------------------------------------------------------------

local backgroundGroup = display.newGroup()
local gameGroup = display.newGroup()
local platformGroup = display.newGroup()
local powerUpGroup = display.newGroup()
local particleGroup = display.newGroup()
local weatherGroup = display.newGroup()
local uiGroup = display.newGroup()

gameGroup:insert(platformGroup)
gameGroup:insert(powerUpGroup)
gameGroup:insert(particleGroup)

-- Screen dimensions
local centerX = display.contentCenterX
local centerY = display.contentCenterY
local screenW = display.contentWidth
local screenH = display.contentHeight

-- Background layers
local backgroundLayers = {}
local weatherOverlay = nil

-----------------------------------------------------------------------------------------
-- MODULE INITIALIZATION
-----------------------------------------------------------------------------------------

-- Initialize particleModule group reference
particleModule.group = particleGroup

-- Initialize game state with references
gamestateModule.init({
    gameGroup = gameGroup,
    uiModule = uiModule,
    platformModule = platformModule,
    powerupModule = powerupModule,
    playerModule = playerModule,
    backgroundLayers = backgroundLayers,
    screenH = screenH,
    screenW = screenW
})

-- Initialize collision module
collisionModule.init({
    config = config,
    particleModule = particleModule,
    playerModule = playerModule,
    uiGroup = uiGroup,
    centerX = centerX,
    screenH = screenH,
    powerupModule = powerupModule,
    weather = weather
})

-- Initialize input module
inputModule.init({
    playerModule = playerModule
})

-----------------------------------------------------------------------------------------
-- HELPER FUNCTIONS
-----------------------------------------------------------------------------------------

-- Update physics based on weather
local function updateWeatherPhysics()
    local weatherEffects = weather.getCurrentEffects(config)
    local baseGravity = 30
    physics.setGravity(0, baseGravity * weatherEffects.gravityMultiplier)
    
    -- Update visibility overlay
    if weatherOverlay then
        display.remove(weatherOverlay)
    end
    
    -- Create darkness overlay for reduced visibility (rain/night)
    if weatherEffects.visibility < 1.0 then
        weatherOverlay = display.newRect(uiGroup, centerX, centerY, screenW, screenH)
        weatherOverlay:setFillColor(0, 0, 0)
        weatherOverlay.alpha = (1.0 - weatherEffects.visibility) * 0.5
        weatherOverlay:toBack()
        uiGroup:insert(1, weatherOverlay)
    end
end

-----------------------------------------------------------------------------------------
-- GAME INITIALIZATION
-----------------------------------------------------------------------------------------

function initGame()
    gamestateModule.reset()
    gameGroup.y = 0
    
    -- Clear all game objects
    platformModule.clear()
    particleModule.clear()
    weather.clear()
    playerModule.destroy()
    powerupModule.clear()
    
    -- Create starting platform
    platformModule.create(platformGroup, screenH - 50, "normal")
    
    -- Create platforms going up
    for i = 1, 12 do
        local y = screenH - 50 - (i * 110)
        platformModule.create(platformGroup, y)
        
        if i > 3 and math.random(1, 5) == 1 then
            powerupModule.create(powerUpGroup, math.random(60, screenW - 60), y - 60)
        end
    end
    
    -- Create player
    playerModule.create(gameGroup, centerX, screenH - 80)
    
    -- Update UI
    uiModule.updateScore(0)
    uiModule.updateHighScore(gamestateModule.highScore)
    
    -- Set weather and background
    weather.change()
    uiModule.createWeatherIcon(uiGroup, screenW, screenH, weather)
    backgroundModule.update(weather)
    updateWeatherPhysics()
end

-----------------------------------------------------------------------------------------
-- PLAYER UPDATE
-----------------------------------------------------------------------------------------

local function updatePlayer()
    local player = playerModule.instance
    if not player or gamestateModule.state ~= "playing" then return end
    
    local mousePressed, mouseX = inputModule.getMouseState()
    local weatherEffects = weather.getCurrentEffects(config)
    
    if mousePressed then
        local diff = mouseX - player.x
        playerModule.velX = playerModule.velX * 0.7 + (diff * 8 * weatherEffects.speedMultiplier) * 0.3
    else
        playerModule.velX = playerModule.velX * 0.95
    end
    
    local vx, vy = player:getLinearVelocity()
    player:setLinearVelocity(playerModule.velX * weatherEffects.speedMultiplier, vy)
    
    -- Screen wrapping
    if player.x < -35 then
        player.x = screenW + 35
    elseif player.x > screenW + 35 then
        player.x = -35
    end
    
    -- Speed limit (adjusted by weather)
    vx, vy = player:getLinearVelocity()
    local maxSpeed = config.playerMaxSpeed * weatherEffects.speedMultiplier
    if math.abs(vx) > maxSpeed then
        player:setLinearVelocity(vx * 0.92, vy)
    end
    
    playerModule.updateVisuals()
end

-----------------------------------------------------------------------------------------
-- GAME LOOP
-----------------------------------------------------------------------------------------

local function gameLoop()
    if gamestateModule.state == "playing" then
        updatePlayer()
        gamestateModule.updateCamera()
        particleModule.update()
        platformModule.update()
        weather.update(weatherGroup)
        gamestateModule.generatePlatforms(platformGroup, config, function(x, y)
            powerupModule.create(powerUpGroup, x, y)
        end)
        platformModule.cleanup(gamestateModule.cameraY)
        powerupModule.cleanup(gamestateModule.cameraY, screenH)
        gamestateModule.checkGameOver(function()
            uiModule.showGameOver(uiGroup, centerX, centerY, screenW, screenH, 
                gamestateModule.score, gamestateModule.highScore, initGame)
        end)
        
        -- Day/Night cycle (20 seconds = 1200 frames at 60fps)
        gamestateModule.dayNightTimer = gamestateModule.dayNightTimer + 1
        if gamestateModule.dayNightTimer > 1200 then
            gamestateModule.dayNightTimer = 0
            weather.toggleDayNight()
            uiModule.createWeatherIcon(uiGroup, screenW, screenH, weather)
            backgroundModule.update(weather)
            updateWeatherPhysics()
        end
        
        -- Weather changes within day/night (10 seconds = 600 frames)
        gamestateModule.weatherTimer = gamestateModule.weatherTimer + 1
        if gamestateModule.weatherTimer > 600 then
            gamestateModule.weatherTimer = 0
            -- Only change weather if not forcing night
            if not weather.isNight then
                weather.change()
            else
                -- During night, keep it starry
                weather.currentWeather = "starry"
            end
            uiModule.createWeatherIcon(uiGroup, screenW, screenH, weather)
            updateWeatherPhysics()
        end
    end
end

Runtime:addEventListener("enterFrame", gameLoop)

-----------------------------------------------------------------------------------------
-- EVENT LISTENERS
-----------------------------------------------------------------------------------------

-- Collision handling
local function onCollision(event)
    collisionModule.handle(event, gamestateModule.state)
end
Runtime:addEventListener("collision", onCollision)

-- Input handling
local function onTouch(event)
    return inputModule.onTouch(event, gamestateModule.state)
end
Runtime:addEventListener("touch", onTouch)
Runtime:addEventListener("mouse", onTouch)

local function onKey(event)
    return inputModule.onKey(event, gamestateModule.state)
end
Runtime:addEventListener("key", onKey)

-----------------------------------------------------------------------------------------
-- START GAME
-----------------------------------------------------------------------------------------

-- Create background
backgroundLayers = backgroundModule.create(backgroundGroup, centerX, centerY, screenW, screenH, weather)

-- Create UI
uiModule.createGameUI(uiGroup, centerX, centerY, screenW, screenH)
uiModule.createWeatherIcon(uiGroup, screenW, screenH, weather)

-- Show menu
uiModule.showMenu(uiGroup, centerX, centerY, screenW, screenH, initGame)
