---
--- Created by nimit.
--- Contains helper functions
--- DateTime: 06/09/25 9:45 PM
---

local Utils = {}

-- Convert screen coordinates to grid coordinates
function Utils.screenToGrid(x, y, config)
    local col = math.floor((x - config.GRID.OFFSET_X) / config.GRID.TILE_SIZE) + 1
    local row = math.floor((y - config.GRID.OFFSET_Y) / config.GRID.TILE_SIZE) + 1

    if row >= 1 and row <= config.GRID.SIZE and col >= 1 and col <= config.GRID.SIZE then
        return row, col
    end
    return nil, nil
end

-- Check if coordinates are within valid grid bounds
function Utils.isValidTile(row, col, gridSize)
    return row >= 1 and row <= gridSize and col >= 1 and col <= gridSize
end

-- Convert grid coordinates to chess notation (A1, B2, etc.)
function Utils.gridToChessNotation(row, col, gridSize)
    local colLetter = string.char(64 + col) -- A=65, B=66, etc.
    local rowNumber = gridSize - row + 1    -- Reverse numbering
    return colLetter .. rowNumber
end

-- Print debug information
function Utils.debugPrint(message)
    print("[DEBUG] " .. message)
end

return Utils

