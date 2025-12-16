-----------------------------------------------------------------------------------------
-- CONFIG - Game configuration and constants
-----------------------------------------------------------------------------------------

local M = {}

-- Screen-based responsive scaling
local screenW = display.contentWidth
local screenH = display.contentHeight
local baseWidth = 320
local baseHeight = 480

-- Dynamic scale factor - works for all device sizes
M.scale = math.min(screenW / baseWidth, screenH / baseHeight)

-- Additional responsive helpers
M.screenWidth = screenW
M.screenHeight = screenH
M.isTablet = (screenW >= 768 or screenH >= 1024) -- Detect tablets
M.isPhone = not M.isTablet

-- Modern flat colors
M.colors = {
    sky1 = {0.53, 0.81, 0.98},  -- Soft sky blue
    sky2 = {0.4, 0.68, 0.93},   -- Deeper blue
    skyNight1 = {0.16, 0.2, 0.35},  -- Night blue
    skyNight2 = {0.08, 0.1, 0.2},   -- Dark night
    platform = {0.4, 0.82, 0.46},   -- Fresh green
    platformSpring = {1, 0.4, 0.42},  -- Coral red
    platformBreak = {1, 0.87, 0.34},  -- Warm yellow
    platformMoving = {0.58, 0.7, 1},  -- Soft purple-blue
    player = {1, 0.65, 0.76},       -- Soft pink
    playerOutline = {0.85, 0.3, 0.45},  -- Deep pink
    particle = {1, 1, 0.7},         -- Soft yellow
    star = {1, 1, 0.95},
    cloud = {1, 1, 1, 0.7},
    rain = {0.7, 0.9, 1},
    ui = {1, 1, 1},
    uiDark = {0.15, 0.17, 0.25},
    accent = {1, 0.92, 0.4}         -- Bright yellow
}

-- Platform types (responsive sizes)
M.platformTypes = {
    {type = "normal", color = M.colors.platform, weight = 50, breakable = false, bounce = 1},
    {type = "spring", color = M.colors.platformSpring, weight = 20, breakable = false, bounce = 1.8},
    {type = "breakable", color = M.colors.platformBreak, weight = 15, breakable = true, bounce = 1},
    {type = "moving", color = M.colors.platformMoving, weight = 15, breakable = false, moving = true, bounce = 1}
}

-- Power-up types
M.powerUpTypes = {
    {name = "boost", color = {0.85, 0.25, 0.85}, effect = "BOOST!"},
    {name = "shield", color = {0.25, 0.55, 0.95}, effect = "SHIELD!"},
    {name = "magnet", color = {0.95, 0.75, 0.15}, effect = "MAGNET!"}
}

-- Responsive game settings (scale with device)
M.gravity = 25 * (M.isTablet and 1.2 or 1)  -- Slightly higher gravity on tablets
M.playerRadius = 16 * M.scale
M.platformGap = {
    min = 70 * M.scale, 
    max = 100 * M.scale
}
M.springGap = {
    min = 55 * M.scale, 
    max = 75 * M.scale
}
M.bounceStrength = -550 * M.scale
M.playerMaxSpeed = 350 * M.scale
M.platformWidth = {
    min = math.max(60, 70 * M.scale),  -- Minimum usable width
    max = math.min(screenW * 0.4, 110 * M.scale)  -- Max 40% of screen
}
M.platformHeight = math.max(12, 16 * M.scale)  -- Minimum tap target size

-- Font sizes (responsive with minimum readability)
local fontScale = M.isTablet and M.scale * 1.3 or M.scale
M.fontSize = {
    huge = math.max(40, math.floor(56 * fontScale)),
    large = math.max(28, math.floor(36 * fontScale)),
    medium = math.max(20, math.floor(24 * fontScale)),
    normal = math.max(16, math.floor(18 * fontScale)),
    small = math.max(12, math.floor(14 * fontScale))
}

-- Touch-friendly button sizes
M.buttonHeight = math.max(44, 50 * M.scale)  -- Minimum 44pt for iOS guidelines
M.buttonMinWidth = math.max(88, 100 * M.scale)

-- Weather effects on gameplay
M.weatherEffects = {
    sunny = {
        gravityMultiplier = 0.95,  -- Slightly lighter (5% less gravity)
        bounceMultiplier = 1.05,   -- 5% stronger bounce
        speedMultiplier = 1.0,     -- Normal speed
        visibility = 1.0           -- Clear visibility
    },
    cloudy = {
        gravityMultiplier = 1.0,   -- Normal gravity
        bounceMultiplier = 1.0,    -- Normal bounce
        speedMultiplier = 0.95,    -- Slightly slower (5%)
        visibility = 0.9           -- Slightly reduced visibility
    },
    rainy = {
        gravityMultiplier = 1.15,  -- Heavier (15% more gravity - rain pulls down)
        bounceMultiplier = 0.85,   -- Weaker bounce (wet/slippery)
        speedMultiplier = 0.85,    -- Slower horizontal movement (15% slower)
        visibility = 0.8           -- Reduced visibility
    },
    starry = {
        gravityMultiplier = 0.9,   -- Lighter at night (10% less gravity)
        bounceMultiplier = 1.1,    -- Better bounce (10% stronger)
        speedMultiplier = 1.05,    -- Faster movement (5%)
        visibility = 0.7           -- Dark night - reduced visibility
    }
}

return M
