-----------------------------------------------------------------------------------------
-- COLLISION - Collision handling module
-----------------------------------------------------------------------------------------

local M = {}

local config, particleModule, playerModule, uiGroup, centerX, screenH, powerupModule, weather

function M.init(refs)
    config = refs.config
    particleModule = refs.particleModule
    playerModule = refs.playerModule
    uiGroup = refs.uiGroup
    centerX = refs.centerX
    screenH = refs.screenH
    powerupModule = refs.powerupModule
    weather = refs.weather
end

function M.handle(event, gameState)
    if event.phase == "began" and gameState == "playing" then
        local obj1 = event.object1
        local obj2 = event.object2
        local player = playerModule.instance
        
        -- Platform collision
        if (obj1 == player and obj2.platformType) or (obj2 == player and obj1.platformType) then
            local platform = (obj1.platformType and obj1) or obj2
            
            if player.y < platform.y - 5 then
                local vx, vy = player:getLinearVelocity()
                
                -- Only process if moving downward AND haven't bounced recently
                if vy > 30 and not platform.recentBounce then
                    -- Set cooldown to prevent spam
                    platform.recentBounce = true
                    timer.performWithDelay(200, function()
                        if platform and not platform.broken then
                            platform.recentBounce = false
                        end
                    end)
                    
                    -- Get weather effects and apply to bounce
                    local weatherEffects = weather.getCurrentEffects(config)
                    local bounceStrength = config.bounceStrength * (platform.bounce or 1) * weatherEffects.bounceMultiplier
                    player:setLinearVelocity(vx * 0.8, bounceStrength)
                    
                    particleModule.create(particleModule.group, platform.x, platform.y - 10, config.colors.particle, 12)
                    
                    -- Break platform if breakable (after bounce)
                    if platform.breakable and not platform.broken then
                        platform.broken = true
                        timer.performWithDelay(100, function()
                            transition.to(platform, {
                                time = 200,
                                alpha = 0,
                                onComplete = function()
                                    if platform.shadow then display.remove(platform.shadow) end
                                    for _, part in pairs(platform.parts) do
                                        display.remove(part)
                                    end
                                    display.remove(platform)
                                end
                            })
                        end)
                    end
                end
            end
        end
        
        -- Power-up collision
        if (obj1 == player and obj2.name == "powerup") or (obj2 == player and obj1.name == "powerup") then
            local powerUp = (obj1.name == "powerup" and obj1) or obj2
            
            if powerUp.powerType == "boost" then
                local vx, vy = player:getLinearVelocity()
                player:setLinearVelocity(vx, -900)
                
                -- Display "BOOSTED!" text
                local boostText = display.newText({
                    parent = uiGroup,
                    text = "BOOSTED!",
                    x = centerX,
                    y = 120 * config.scale,
                    font = native.systemFontBold,
                    fontSize = config.fontSize.medium
                })
                boostText:setFillColor(1, 0.3, 1)
                boostText.strokeWidth = 3
                boostText:setStrokeColor(0.1, 0, 0.1)
                boostText.xScale = 1.5
                boostText.yScale = 1.5
                transition.to(boostText, {
                    time = 600,
                    alpha = 0,
                    xScale = 1,
                    yScale = 1,
                    y = 90 * config.scale,
                    onComplete = function()
                        display.remove(boostText)
                    end
                })
            elseif powerUp.powerType == "shield" then
                local vx, vy = player:getLinearVelocity()
                player:setLinearVelocity(vx * 1.5, vy)
                if vy > -200 then
                    player:setLinearVelocity(vx * 1.5, -400)
                end
                
                -- Display "SPEED UP!" text
                local speedText = display.newText({
                    parent = uiGroup,
                    text = "SPEED UP!",
                    x = centerX,
                    y = 120 * config.scale,
                    font = native.systemFontBold,
                    fontSize = config.fontSize.medium
                })
                speedText:setFillColor(0.3, 0.8, 1)
                speedText.strokeWidth = 3
                speedText:setStrokeColor(0, 0.1, 0.2)
                speedText.xScale = 1.5
                speedText.yScale = 1.5
                transition.to(speedText, {
                    time = 600,
                    alpha = 0,
                    xScale = 1,
                    yScale = 1,
                    y = 90 * config.scale,
                    onComplete = function()
                        display.remove(speedText)
                    end
                })
            end
            
            particleModule.create(particleModule.group, powerUp.x, powerUp.y, {1, 1, 0.3}, 15)
            
            -- Remove power-up
            if powerUp.icon then display.remove(powerUp.icon) end
            display.remove(powerUp)
            local powerUps = powerupModule.getPowerUps()
            for i = #powerUps, 1, -1 do
                if powerUps[i] == powerUp then
                    table.remove(powerUps, i)
                    break
                end
            end
        end
    end
end

return M
