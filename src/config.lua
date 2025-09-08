---
--- Created by nimit.
--- Contains all configs and constants.
--- DateTime: 06/09/25 9:41 PM
---

local Config = {}

-- HARDCODED GRID SIZE - Change this value to whatever N you want (1-8)
Config.GRID_SIZE = 8  -- <<<< CHANGE THIS VALUE FOR DIFFERENT BOARD SIZES

-- Calculate optimal tile size and layout for any N up to 8
local function calculateLayout(n)
    local maxWindowWidth = 800
    local maxWindowHeight = 700
    local labelSpace = 60  -- Space for coordinate labels
    local uiSpace = 120    -- Space for UI text

    -- Calculate available space for the actual grid
    local availableWidth = maxWindowWidth - labelSpace
    local availableHeight = maxWindowHeight - uiSpace

    -- Calculate maximum tile size that fits
    local maxTileSize = math.min(
        math.floor(availableWidth / n),
        math.floor(availableHeight / n)
    )

    -- Ensure minimum readable size
    local tileSize = math.max(maxTileSize, 40)

    -- Calculate actual grid dimensions
    local gridWidth = n * tileSize
    local gridHeight = n * tileSize

    -- Center the grid in the window
    local offsetX = math.floor((maxWindowWidth - gridWidth) / 2)
    local offsetY = math.floor((maxWindowHeight - gridHeight - uiSpace/2) / 2)

    return {
        tileSize = tileSize,
        offsetX = offsetX,
        offsetY = offsetY,
        windowWidth = maxWindowWidth,
        windowHeight = maxWindowHeight
    }
end

-- Get layout for current grid size
local layout = calculateLayout(Config.GRID_SIZE)

-- Grid configuration
Config.GRID = {
    SIZE = Config.GRID_SIZE,
    TILE_SIZE = layout.tileSize,
    OFFSET_X = layout.offsetX,
    OFFSET_Y = layout.offsetY
}

-- Window configuration
Config.WINDOW = {
    WIDTH = layout.windowWidth,
    HEIGHT = layout.windowHeight,
    TITLE = "Eternal Gambit - " .. Config.GRID_SIZE .. "x" .. Config.GRID_SIZE .. " Chess Grid"
}

-- Visual colors
Config.COLORS = {
    LIGHT_TILE = {0.94, 0.85, 0.68},    -- Light beige
    DARK_TILE = {0.55, 0.40, 0.26},     -- Dark brown
    BORDER = {0.2, 0.2, 0.2},           -- Dark gray border
    HIGHLIGHT = {1, 1, 0, 0.5},         -- Yellow hover highlight
    SELECTED = {0, 1, 0, 0.7},          -- Green selection
    GRID_LINES = {0.3, 0.3, 0.3},       -- Grid line color
    BACKGROUND = {0.1, 0.1, 0.1},       -- Background color
    TEXT = {1, 1, 1}                    -- White text
}

return Config
