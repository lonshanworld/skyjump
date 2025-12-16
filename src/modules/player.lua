-----------------------------------------------------------------------------------------
-- PLAYER - Player character module
-----------------------------------------------------------------------------------------

local config = require("src.modules.config")

local M = {}
M.instance = nil
M.velX = 0

function M.create(gameGroup, x, y)
    local r = config.playerRadius
    
    -- Simple shadow
    local shadow = display.newCircle(gameGroup, x + 2, y + 3, r)
    shadow:setFillColor(0, 0, 0, 0.2)
    
    -- Main body - clean flat circle
    local player = display.newCircle(gameGroup, x, y, r)
    player:setFillColor(config.colors.player[1], config.colors.player[2], config.colors.player[3])
    player.strokeWidth = 2.5
    player:setStrokeColor(config.colors.playerOutline[1], config.colors.playerOutline[2], config.colors.playerOutline[3])
    
    physics.addBody(player, "dynamic", {density = 1.0, friction = 0, bounce = 0.2, radius = r})
    player.isFixedRotation = true
    player.angularDamping = 0
    player.linearDamping = 0.1
    
    player.shadow = shadow
    player.parts = {}
    
    -- Simple expressive eyes
    local eyeSize = r * 0.28
    local pupilSize = r * 0.14
    local eyeOffset = r * 0.38
    local eyeY = -r * 0.22
    
    -- Left eye
    player.parts.leftEye = display.newCircle(gameGroup, x - eyeOffset, y + eyeY, eyeSize)
    player.parts.leftEye:setFillColor(1, 1, 1)
    
    player.parts.leftPupil = display.newCircle(gameGroup, x - eyeOffset, y + eyeY, pupilSize)
    player.parts.leftPupil:setFillColor(0.2, 0.2, 0.3)
    
    -- Right eye
    player.parts.rightEye = display.newCircle(gameGroup, x + eyeOffset, y + eyeY, eyeSize)
    player.parts.rightEye:setFillColor(1, 1, 1)
    
    player.parts.rightPupil = display.newCircle(gameGroup, x + eyeOffset, y + eyeY, pupilSize)
    player.parts.rightPupil:setFillColor(0.2, 0.2, 0.3)
    
    -- Simple curved smile
    local mouthY = r * 0.3
    local mouthWidth = r * 0.5
    player.parts.mouth = display.newRoundedRect(gameGroup, x, y + mouthY, mouthWidth, r * 0.2, 3)
    player.parts.mouth:setFillColor(config.colors.playerOutline[1], config.colors.playerOutline[2], config.colors.playerOutline[3])
    
    M.instance = player
    return player
end

function M.updateVisuals()
    local player = M.instance
    if not player or not player.x then return end
    
    local r = config.playerRadius
    local eyeOffset = r * 0.38
    local eyeY = -r * 0.22
    
    if player.shadow then
        player.shadow.x = player.x + 2
        player.shadow.y = player.y + 3
    end
    
    if player.parts then
        player.parts.leftEye.x = player.x - eyeOffset
        player.parts.leftEye.y = player.y + eyeY
        player.parts.leftPupil.x = player.x - eyeOffset
        player.parts.leftPupil.y = player.y + eyeY
        
        player.parts.rightEye.x = player.x + eyeOffset
        player.parts.rightEye.y = player.y + eyeY
        player.parts.rightPupil.x = player.x + eyeOffset
        player.parts.rightPupil.y = player.y + eyeY
        
        player.parts.mouth.x = player.x
        player.parts.mouth.y = player.y + r * 0.3
    end
end

function M.destroy()
    if M.instance then
        if M.instance.shadow then display.remove(M.instance.shadow) end
        if M.instance.parts then
            for _, part in pairs(M.instance.parts) do
                display.remove(part)
            end
        end
        display.remove(M.instance)
        M.instance = nil
    end
end

return M
