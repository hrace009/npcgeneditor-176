# Maps.conf Configuration Fix

## Issue
The application was showing the error "Map options haven't been found in Maps.conf" when trying to display maps.

## Root Causes
1. **Missing error handling**: The Maps.conf file parser had no error handling, causing crashes on empty or malformed files
2. **Resource leak**: The StreamReader was not being disposed properly
3. **Poor validation**: No validation for empty lines or malformed entries
4. **Unclear error messages**: Error messages didn't indicate which map was missing or what maps were available

## Changes Made

### 1. Enhanced Maps.conf Loading (Form1.cs, Form1_Load method)
- Added `try-catch` block to handle file reading errors gracefully
- Wrapped StreamReader in `using` statement to ensure proper disposal
- Added validation for empty/whitespace lines
- Added validation for properly formatted entries (must have "->" separator and two values)
- Skip malformed lines instead of crashing
- Show informative error message if Maps.conf fails to load

### 2. Improved Error Messages (LinkMaps method)
- Enhanced error message to show which map name was not found
- Lists all available maps when a map is not found
- Indicates if Maps.conf is empty or has no valid entries
- Available in both Russian and English

## How to Use Maps.conf

### File Location
Place `Maps.conf` in the application startup directory (same folder as the .exe file).

### File Format
```
MapName->Width,Height
```

Each line should contain:
- Map name (exactly as it appears in the game)
- Arrow separator: `->`
- Width in pixels
- Comma separator: `,`
- Height in pixels

### Example Maps.conf
```
world->16384,16384
a01->4096,4096
instance01->2048,2048
```

### Notes
- Empty lines are ignored
- Lines starting with # can be used as comments
- If a map name doesn't match exactly, you'll see an error with available map names
- Common map sizes: 2048x2048 (small), 4096x4096 (medium), 8192x8192 (large), 16384x16384 (world)

## Testing
Build successful ✓

## Benefits
1. **No more crashes**: Application handles missing or malformed Maps.conf gracefully
2. **Better diagnostics**: Users can see exactly which map is missing and what's available
3. **Flexibility**: Can have empty lines and comments in Maps.conf
4. **Resource safety**: No file handle leaks with proper using statement
5. **Robustness**: Skips malformed lines instead of crashing on first error
