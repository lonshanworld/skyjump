-----------------------------------------------------------------------------------------
-- PARTICLE - Particle effects system
-----------------------------------------------------------------------------------------

local M = {}
M.list = {}

function M.create(particleGroup, x, y, color, count)
    count = count or 8
    for i = 1, count do
        local particle = display.newCircle(particleGroup, x + math.random(-10, 10), y, math.random(2, 5))
        particle:setFillColor(color[1], color[2], color[3])
        particle.xVel = math.random(-8, 8)
        particle.yVel = math.random(-15, -5)
        particle.alpha = 1
        table.insert(M.list, particle)
        
        transition.to(particle, {
            time = 1000,
            alpha = 0,
            onComplete = function()
                display.remove(particle)
            end
        })
    end
end

function M.update()
    for i = #M.list, 1, -1 do
        local p = M.list[i]
        if p and p.x then
            p.x = p.x + p.xVel
            p.y = p.y + p.yVel
            p.yVel = p.yVel + 0.5
            p.xVel = p.xVel * 0.98
        else
            table.remove(M.list, i)
        end
    end
end

function M.clear()
    for i = #M.list, 1, -1 do
        display.remove(M.list[i])
    end
    M.list = {}
end

return M
