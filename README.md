# SKY JUMP - Portfolio Project

A professional, feature-rich vertical platformer game built with Solar2D (Corona SDK).

## 📁 Project Structure

```
skyjump/
├── main.lua                    # Main game entry point
├── config.lua                  # Solar2D configuration
├── build.settings              # Build settings
├── src/
│   └── modules/
│       ├── config.lua          # Game configuration & constants
│       ├── weather.lua         # Dynamic weather system
│       ├── player.lua          # Player character module
│       ├── platform.lua        # Platform creation & management
│       └── particle.lua        # Particle effects system
└── README.md
```

## 🎮 Features

### Gameplay
- **4 Platform Types:**
  - 🟢 Normal (Green) - Standard platforms
  - 🔴 Spring (Red-Orange) - Extra bounce power
  - 🟡 Breakable (Gold) - Breaks after landing
  - 🟣 Moving (Purple) - Moves left and right

- **Power-Ups:**
  - 💜 Boost - Super jump rocket
  - 🔵 Shield - Protection
  - 🟡 Magnet - Score multiplier

- **Combo System** - Chain landings for higher scores
- **Dynamic Weather** - Changes between sunny, cloudy, rainy, and starry
- **Particle Effects** - Visual feedback on every action
- **Screen Wrapping** - Go off one side, appear on the other

### Visuals
- Gradient sky background
- Parallax cloud layers
- Shadows on all objects
- Smooth animations
- Modern color palette
- Clean UI design

### Controls
- **Mouse:** Click and hold to move left/right
- **Keyboard:** Arrow keys or A/D keys
- **Touch:** Tap and drag (mobile)

## 🚀 How to Run

1. **Install Solar2D** from https://solar2d.com/
2. **Open Solar2D Simulator**
3. **File → Open** and select the `skyjump` folder
4. **Play!**

## 💻 Code Architecture

### Modular Design
Each game system is separated into its own module for:
- Easy maintenance
- Code reusability
- Clean organization
- Better testing

### Module Overview

**config.lua** - Central configuration
- All colors and constants
- Platform type definitions
- Power-up types
- Game physics settings

**weather.lua** - Weather system
- Rain effects
- Weather transitions
- Visual indicators

**player.lua** - Player character
- Character creation
- Visual updates
- Face animations
- Shadow rendering

**platform.lua** - Platform management
- Platform generation
- Special platform types
- Moving platform logic
- Cleanup system

**particle.lua** - Particle effects
- Burst effects
- Physics simulation
- Automatic cleanup

## 🎯 Portfolio Highlights

- **Clean Code:** Well-organized, commented, modular architecture
- **Game Design:** Multiple mechanics, progression, feedback systems
- **Visual Polish:** Particles, shadows, animations, gradients
- **User Experience:** Responsive controls, clear UI, smooth gameplay
- **Scalability:** Easy to add new features or modify existing ones

## 📊 Technical Details

- **Engine:** Solar2D (Lua-based)
- **Physics:** Box2D integration
- **Architecture:** Modular MVC-style pattern
- **Performance:** Optimized object pooling and cleanup
- **Cross-platform:** Works on desktop, mobile, and tablets

## 🎨 Color Scheme

- Sky: Blue gradient (#87CEEB → #4169E1)
- Platforms: Vibrant greens, oranges, golds, purples
- Player: Pink with dark outline
- UI: White with yellow accents

## 📝 License

This is a portfolio project - feel free to reference or learn from it!

---

**Created by:** [Your Name]  
**Date:** December 2025  
**Purpose:** Professional portfolio demonstration
