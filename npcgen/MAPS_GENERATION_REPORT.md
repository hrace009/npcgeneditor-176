# Maps.conf Generation Report

## Source
**Client Path:** `D:\PW Data\00.PWZENITH\00.CLIENT\PW_Zenith\element\maps`  
**Generated:** 2026-05-02 23:36:38  
**Output File:** `C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\Maps.conf`

## Analysis Results

### Total Maps Analyzed
- **Total directories scanned:** 50
- **Valid maps with tiles:** 44
- **Empty/unused maps:** 6 (a03, a04, a16.ori, a17.ori, a21.ori, a22.ori, a27.ori, b06)

### Map Categories by Size

#### Small Instance Maps (1024x1024) - 25 maps
Single tile instances:
- a01, a02, a05, a06, a07, a08, a09, a10
- a11, a12, a13, a14, a15, a16, a17
- a24, a26, a27, a28, a29, a31
- a45, a46
- b01, b02, b03, b04, b05, b30
- login

#### Medium Instance Maps (2048x2048) - 3 maps
2x2 tile grid (4 tiles):
- a33, a38, a44

#### Large Instance Maps (3072x3072) - 8 maps
3x3 tile grid (9 tiles):
- a18, a19, a20, a23, a25, a32

#### Extra Large Instance Maps (4096x4096) - 2 maps
4x4 tile grid (16 tiles):
- a21, a22

#### Special Size Maps
- **a43:** 4096x3072 (12 tiles, 4x3 grid)

#### World Map (11264x8192) - 1 map
88 tiles (11x8 grid):
- **world** - The main open world map

## Map Dimension Calculation Method

The dimensions were calculated based on the tile count in each map directory:

| Tile Count | Grid Layout | Dimensions (pixels) | Maps |
|------------|-------------|---------------------|------|
| 1 | 1x1 | 1024 x 1024 | 25 maps |
| 4 | 2x2 | 2048 x 2048 | 3 maps |
| 9 | 3x3 | 3072 x 3072 | 8 maps |
| 12 | 4x3 | 4096 x 3072 | 1 map (a43) |
| 16 | 4x4 | 4096 x 4096 | 2 maps |
| 88 | 11x8 | 11264 x 8192 | 1 map (world) |

**Note:** Each tile is 1024x1024 pixels in Perfect World client.

## Excluded Maps

The following map directories were excluded from Maps.conf because they contain no map tiles:
- a03 (0 tiles)
- a04 (0 tiles)
- b06 (0 tiles)

Maps with `.ori` suffix were also excluded as they are backup/original versions:
- a16.ori, a17.ori, a21.ori, a22.ori, a27.ori

## Usage

The generated `Maps.conf` file is now ready to use with the NPC Gen Editor. Place it in the application startup directory (same folder as the executable).

When displaying maps, the editor will use these dimensions to properly render the map visualization.

## File Format

```
MapName->Width,Height
```

Example:
```
world->11264,8192
a21->4096,4096
a01->1024,1024
```

## Verification

To verify the Maps.conf is loaded correctly:
1. Run the NPC Gen Editor
2. Load a npcgen.data file
3. Open surfaces.pck
4. Try to show a map
5. If the map is not found, the error message will now show available maps

## Notes

- All dimensions are calculated automatically based on tile count
- Maps with non-standard tile counts (like a43 with 12 tiles) are handled with custom logic
- The world map uses a non-square 11x8 grid (88 tiles total)
- Comments in the file (lines starting with #) are supported by the updated parser
