---
--- Created by nimit.
--- Contains grid logic
--- DateTime: 06/09/25 9:48 PM
---
local Grid = {}
local Utils = require("src/utils")

-- Create a new grid using config values
function Grid.new(config)
    local grid = {
        size = config.GRID.SIZE,
        tileSize = config.GRID.TILE_SIZE,
        offsetX = config.GRID.OFFSET_X,
        offsetY = config.GRID.OFFSET_Y,
        tiles = {}
    }

    -- Initialize the grid tiles
    for row = 1, grid.size do
        grid.tiles[row] = {}
        for col = 1, grid.size do
            grid.tiles[row][col] = {
                row = row,
                col = col,
                piece = nil,  -- Will hold piece data later
                x = grid.offsetX + (col - 1) * grid.tileSize,
                y = grid.offsetY + (row - 1) * grid.tileSize,
                isLight = (row + col) % 2 == 0  -- Checkerboard pattern
            }
        end
    end

    Utils.debugPrint("Created " .. grid.size .. "x" .. grid.size .. " grid with tile size " .. grid.tileSize)
    return grid
end

-- Get tile at specific coordinates
function Grid.getTile(grid, row, col)
    if Utils.isValidTile(row, col, grid.size) then
        return grid.tiles[row][col]
    end
    return nil
end

-- Place a piece on the grid
function Grid.placePiece(grid, row, col, piece)
    local tile = Grid.getTile(grid, row, col)
    if tile then
        tile.piece = piece
        Utils.debugPrint("Placed piece at " .. Utils.gridToChessNotation(row, col, grid.size))
        return true
    end
    return false
end

-- Remove a piece from the grid
function Grid.removePiece(grid, row, col)
    local tile = Grid.getTile(grid, row, col)
    if tile and tile.piece then
        local piece = tile.piece
        tile.piece = nil
        Utils.debugPrint("Removed piece from " .. Utils.gridToChessNotation(row, col, grid.size))
        return piece
    end
    return nil
end

-- Get piece at specific coordinates
function Grid.getPiece(grid, row, col)
    local tile = Grid.getTile(grid, row, col)
    return tile and tile.piece or nil
end

return Grid
