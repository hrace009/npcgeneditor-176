# PW Zenith Maps Overview

## Quick Statistics

```
Total Maps: 44
├── Small (1024x1024):     25 maps (56.8%)
├── Medium (2048x2048):     3 maps (6.8%)
├── Large (3072x3072):      8 maps (18.2%)
├── Extra Large (4096x4096): 2 maps (4.5%)
├── Special (4096x3072):    1 map  (2.3%)
└── World (11264x8192):     1 map  (2.3%)
```

## Map Listing by Type

### 🌍 World Map (11264x8192)
- **world** - Main open world, 88 tiles (11×8 grid)

### 🏛️ Extra Large Maps (4096x4096) - 16 tiles
- **a21** - Cube of Fate
- **a22** - Faction Base

### 🏰 Large Maps (3072x3072) - 9 tiles
- **a18** - Phoenix Valley
- **a19** - Dragon Palace
- **a20** - Frostcover City
- **a23** - Morai
- **a25** - Warsong City
- **a32** - Primal World

### 🏗️ Medium Maps (2048x2048) - 4 tiles
- **a33** - Flowsilver Palace
- **a38** - Twilight Temple
- **a44** - Squad Arena

### 📦 Small Instance Maps (1024x1024) - 1 tile
#### Main Instances (a01-a17)
- **a01** - FB19 (Gate of Delirium)
- **a02** - FB29 (Secret Frostcover Grounds)
- **a05** - FB39 (Den of Rabid Wolves)
- **a06** - FB49 (Hall of Deception)
- **a07** - FB51 (Wraithgate)
- **a08** - FB59 (Eden)
- **a09** - FB69 (Cave of the Vicious)
- **a10** - FB79 (Hallucinatory Trench)
- **a11** - FB89 (Firecrag Grotto)
- **a12** - FB99 (Valley of Disaster)
- **a13** - FB109 (Gate of Delusion)
- **a14** - FB119 (Temple of the Dragon)
- **a15** - FB129 (Brimstone Pit)
- **a16** - FB139 (Palace of Nirvana)
- **a17** - FB149 (Lunar Glade)

#### Additional Instances (a24-a46)
- **a24** - Secret Passage
- **a26** - Arena of the Gods
- **a27** - Wedding Chamber
- **a28** - Treasure Trove
- **a29** - Seat of Torment
- **a31** - Rebirth Order Instance
- **a45** - Celestial Vale
- **a46** - Additional Instance

#### Battle Arenas (b01-b30)
- **b01** - Battle Arena 1
- **b02** - Battle Arena 2
- **b03** - Battle Arena 3
- **b04** - Battle Arena 4
- **b05** - Battle Arena 5
- **b30** - Special Arena

#### System Maps
- **login** - Character Selection Screen

### ⚠️ Special Size Maps
- **a43** (4096x3072) - Non-standard 4×3 grid (12 tiles)

## Notes on Map Types

### Instance Dungeons (FB = Full Broadcast)
Small instances (1024x1024) are typically dungeon instances with level requirements:
- FB19, FB29, etc. indicate the recommended level
- These are instanced areas for parties/squads

### Territory Wars
- Medium and large maps (a18-a25) are often used for Territory Wars and faction battles

### PvP Arenas
- Battle arenas (b-series) are dedicated PvP zones
- Various sizes for different game modes

### World Boss Areas
- Some large maps host world bosses and events

## Excluded Maps

### Empty Maps (No tiles found)
- a03, a04, b06

### Backup Versions (.ori suffix)
- a16.ori, a17.ori, a21.ori, a22.ori, a27.ori

These backup maps are excluded from Maps.conf to avoid conflicts.

## Technical Details

### Tile System
- Each tile: 1024×1024 pixels
- Tiles are numbered sequentially (e.g., world_1.t2bk through world_88.t2bk)
- Maps are assembled from tiles in a grid pattern

### File Types
- `.t2bk` - Terrain block files
- `.t2lm` - Lightmap files
- `.t2mk` - Marker/minimap files
- `.ecwld` - World configuration
- `.cld` - Collision data

## Map Coordinate Reference

### World Map Bounds
- Width: 11,264 pixels (11 tiles × 1,024 pixels)
- Height: 8,192 pixels (8 tiles × 1,024 pixels)
- In-game coordinates typically range: -8192 to +8192 on both X and Z axes

### Instance Map Coordinates
- 1024×1024: -512 to +512
- 2048×2048: -1024 to +1024
- 3072×3072: -1536 to +1536
- 4096×4096: -2048 to +2048
