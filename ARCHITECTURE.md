# Sky Jump - Professional Portfolio Project

A clean, modular Sky Jump game built with Solar2D/Corona SDK featuring Pou-style gameplay mechanics.

## 📁 Project Structure

### Main Entry Point
- **main.lua** (236 lines) - Game initialization, game loop, and module coordination

### Core Modules (`src/modules/`)

#### Game Systems
- **gamestate.lua** - Game state management, scoring system, camera control
- **collision.lua** - Collision detection and physics interactions
- **input.lua** - Input handling (touch, mouse, keyboard)

#### Visual Elements
- **ui.lua** - User interface components (menus, HUD, game over screen, weather icons)
- **background.lua** - Background rendering and day/night cycle
- **weather.lua** - Weather system (sunny, cloudy, rainy, starry)
- **particle.lua** - Particle effects system

#### Game Objects
- **player.lua** - Player character creation and management
- **platform.lua** - Platform types (normal, spring, breakable, moving)
- **powerup.lua** - Power-up system (boost, speed)

#### Configuration
- **config.lua** - Game constants, colors, scaling, platform definitions

## 🎮 Features

### Gameplay
- **Pou-Style Scoring**: Height-based progression system
- **4 Platform Types**: Normal, Spring (1.8x bounce), Breakable, Moving
- **2 Power-Ups**: Mega Boost, Speed Up
- **Smooth Physics**: Box2D with interpolated camera movement
- **Screen Wrapping**: Seamless horizontal movement

### Visual Design
- **Clean Flat 2D** aesthetic with soft pastel colors
- **Responsive Scaling**: Adapts to different screen sizes
- **Weather System**: 4 weather types with graphical icons
- **Day/Night Cycle**: Background transitions every 15 seconds
- **Particle Effects**: Visual feedback on collisions

### Technical Implementation
- **Modular Architecture**: Clean separation of concerns
- **Event-Driven**: Collision, input, and game loop systems
- **State Management**: Centralized game state control
- **Resource Management**: Proper cleanup and memory handling

## 🏗️ Architecture Pattern

```
main.lua (Orchestrator)
    ├── Initializes all modules
    ├── Sets up display groups
    ├── Manages game loop
    └── Coordinates module interactions

Modules (Specialized Systems)
    ├── Self-contained functionality
    ├── Exported public API
    └── Internal state management
```

## 📊 Code Metrics

| File | Lines | Purpose |
|------|-------|---------|
| main.lua | 236 | Game coordination |
| ui.lua | ~320 | Interface management |
| platform.lua | ~150 | Platform logic |
| collision.lua | ~155 | Physics interactions |
| gamestate.lua | ~120 | State & scoring |
| background.lua | ~70 | Visual atmosphere |
| All modules | ~1200 | Total codebase |

**Improvement**: Reduced from 827 lines in single file to modular ~240 line main + specialized modules

## 🚀 Getting Started

1. Open project in Solar2D Simulator
2. Run `main.lua`
3. Use mouse/touch or arrow keys/A-D to control player
4. Reach new heights and beat your high score!

## 🎯 Portfolio Highlights

- **Clean Code**: Modular, maintainable architecture
- **Professional Structure**: Industry-standard organization
- **Full Game Loop**: Complete gameplay with state management
- **Visual Polish**: Smooth animations and responsive design
- **Technical Skills**: Physics, collision detection, event handling

---

**Built with**: Solar2D (Corona SDK) | Lua | Box2D Physics
**Architecture**: Modular OOP | Event-Driven | MVC-inspired
