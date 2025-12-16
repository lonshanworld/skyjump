-----------------------------------------------------------------------------------------
-- PLATFORM - Platform creation and management
-----------------------------------------------------------------------------------------

local config = require("src.modules.config")

local M = {}
M.list = {}

function M.create(platformGroup, y, forceType)
    local platformWidth = math.random(config.platformWidth.min, config.platformWidth.max)
    local platformHeight = config.platformHeight
    local x = math.random(platformWidth/2 + 30, display.contentWidth - platformWidth/2 - 30)
    
    -- Select type
    local pType = config.platformTypes[1]
    if not forceType then
        local rand = math.random(1, 100)
        local cumulative = 0
        for _, pt in ipairs(config.platformTypes) do
            cumulative = cumulative + pt.weight
            if rand <= cumulative then
                pType = pt
                break
            end
        end
    else
        for _, pt in ipairs(config.platformTypes) do
            if pt.type == forceType then
                pType = pt
                break
            end
        end
    end
    
    -- Simple shadow
    local shadow = display.newRoundedRect(platformGroup, x + 2, y + 3, platformWidth, platformHeight, platformHeight/2)
    shadow:setFillColor(0, 0, 0, 0.15)
    
    -- Main platform - flat design
    local platform = display.newRoundedRect(platformGroup, x, y, platformWidth, platformHeight, platformHeight/2)
    platform:setFillColor(pType.color[1], pType.color[2], pType.color[3])
    platform.strokeWidth = 0  -- No stroke for clean look
    
    platform.platformType = pType.type
    platform.breakable = pType.breakable
    platform.broken = false
    platform.bounce = pType.bounce or 1
    platform.shadow = shadow
    platform.parts = {}
    
    -- Special visuals - clean flat style
    if pType.type == "spring" then
        local springW = platformHeight * 1.1
        local springH = platformHeight * 0.6
        local spring = display.newRoundedRect(platformGroup, x, y, springW, springH, 2)
        spring:setFillColor(0.85, 0.15, 0.15)
        platform.parts.spring = spring
        
        transition.to(spring, {
            time = 500,
            y = y + 2,
            iterations = -1,
            transition = easing.inOutSine
        })
    elseif pType.type == "breakable" then
        -- Simple crack lines
        local crack1 = display.newLine(platformGroup, 
            x - platformWidth/4, y,
            x + platformWidth/4, y
        )
        crack1:setStrokeColor(0.85, 0.65, 0.15)
        crack1.strokeWidth = 1.5
        table.insert(platform.parts, crack1)
    elseif pType.type == "moving" then
        -- Simple arrow indicator
        local arrow = display.newCircle(platformGroup, x, y, platformHeight * 0.35)
        arrow:setFillColor(1, 1, 1, 0.5)
        platform.parts.arrow = arrow
        platform.direction = (math.random(1, 2) == 1) and 1 or -1
        platform.moveSpeed = math.random(1.5, 3) * config.scale
    end
    
    physics.addBody(platform, "kinematic", {friction = 0.5, bounce = 0.2})
    table.insert(M.list, platform)
    
    return platform
end

function M.update()
    for _, platform in ipairs(M.list) do
        if platform.platformType == "moving" and not platform.broken then
            platform.x = platform.x + (platform.direction * platform.moveSpeed)
            
            if platform.shadow then
                platform.shadow.x = platform.x + 2
            end
            if platform.parts.arrow then
                platform.parts.arrow.x = platform.x
            end
            
            local margin = 60 * config.scale
            if platform.x < margin or platform.x > display.contentWidth - margin then
                platform.direction = -platform.direction
            end
        end
    end
end

function M.cleanup(cameraY)
    for i = #M.list, 1, -1 do
        local platform = M.list[i]
        if platform.y and platform.y - cameraY > display.contentHeight + 100 then
            if platform.shadow then display.remove(platform.shadow) end
            for _, part in pairs(platform.parts) do
                display.remove(part)
            end
            display.remove(platform)
            table.remove(M.list, i)
        end
    end
end

function M.clear()
    for i = #M.list, 1, -1 do
        local p = M.list[i]
        if p.shadow then display.remove(p.shadow) end
        for _, part in pairs(p.parts) do
            display.remove(part)
        end
        display.remove(p)
    end
    M.list = {}
end

return M
