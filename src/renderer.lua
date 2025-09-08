---
--- Created by nimit.
--- DateTime: 06/09/25 10:33 PM
---

local Renderer = {}
local Utils = require("src/utils")

-- Draw the entire game
function Renderer.draw(grid, config, selectedTile, hoveredTile)
    -- Draw background
    love.graphics.setColor(config.COLORS.BACKGROUND)
    love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())

    -- Draw grid
    Renderer.drawGrid(grid, config.COLORS)
    Renderer.drawHighlights(grid, config.COLORS, selectedTile, hoveredTile)
    Renderer.drawCoordinateLabels(grid, config.COLORS)
    Renderer.drawUI(grid, config.COLORS, selectedTile, hoveredTile)
end

-- Draw the chess grid tiles
function Renderer.drawGrid(grid, colors)
    -- Draw border around entire grid
    love.graphics.setColor(colors.BORDER)
    love.graphics.setLineWidth(3)
    love.graphics.rectangle("line",
        grid.offsetX - 2,
        grid.offsetY - 2,
        grid.size * grid.tileSize + 4,
        grid.size * grid.tileSize + 4
    )

    -- Draw individual tiles
    for row = 1, grid.size do
        for col = 1, grid.size do
            local tile = grid.tiles[row][col]

            -- Set tile color based on light/dark pattern
            if tile.isLight then
                love.graphics.setColor(colors.LIGHT_TILE)
            else
                love.graphics.setColor(colors.DARK_TILE)
            end

            -- Fill tile
            love.graphics.rectangle("fill", tile.x, tile.y, grid.tileSize, grid.tileSize)

            -- Draw tile border
            love.graphics.setColor(colors.GRID_LINES)
            love.graphics.setLineWidth(1)
            love.graphics.rectangle("line", tile.x, tile.y, grid.tileSize, grid.tileSize)
        end
    end
end

-- Draw selection and hover highlights
function Renderer.drawHighlights(grid, colors, selectedTile, hoveredTile)
    for row = 1, grid.size do
        for col = 1, grid.size do
            local tile = grid.tiles[row][col]

            -- Highlight selected tile
            if selectedTile and selectedTile.row == row and selectedTile.col == col then
                love.graphics.setColor(colors.SELECTED)
                love.graphics.rectangle("fill", tile.x, tile.y, grid.tileSize, grid.tileSize)
            end

            -- Highlight hovered tile
            if hoveredTile and hoveredTile.row == row and hoveredTile.col == col then
                love.graphics.setColor(colors.HIGHLIGHT)
                love.graphics.rectangle("fill", tile.x, tile.y, grid.tileSize, grid.tileSize)
            end
        end
    end
end

-- Draw coordinate labels around the grid
function Renderer.drawCoordinateLabels(grid, colors)
    love.graphics.setColor(colors.TEXT)

    -- Calculate appropriate font size based on tile size
    local fontSize = math.max(12, math.min(16, grid.tileSize / 6))
    love.graphics.setFont(love.graphics.newFont(fontSize))

    -- Column labels (A, B, C, D, ...)
    for col = 1, grid.size do
        local letter = string.char(64 + col) -- A=65, B=66, etc.
        local x = grid.offsetX + (col - 1) * grid.tileSize + grid.tileSize/2 - fontSize/3

        -- Top labels
        love.graphics.print(letter, x, grid.offsetY - 25)
        -- Bottom labels
        love.graphics.print(letter, x, grid.offsetY + grid.size * grid.tileSize + 10)
    end

    -- Row labels (numbers, reversed for chess notation)
    for row = 1, grid.size do
        local number = tostring(grid.size - row + 1) -- Reverse numbering
        local y = grid.offsetY + (row - 1) * grid.tileSize + grid.tileSize/2 - fontSize/2

        -- Left labels
        love.graphics.print(number, grid.offsetX - 25, y)
        -- Right labels
        love.graphics.print(number, grid.offsetX + grid.size * grid.tileSize + 10, y)
    end
end

-- Draw UI information and instructions
function Renderer.drawUI(grid, colors, selectedTile, hoveredTile)
    love.graphics.setColor(colors.TEXT)
    love.graphics.setFont(love.graphics.newFont(16))

    -- Game title
    love.graphics.print("Eternal Gambit - " .. grid.size .. "x" .. grid.size .. " Chess Grid", 10, 10)

    -- Hover information
    if hoveredTile then
        local notation = Utils.gridToChessNotation(hoveredTile.row, hoveredTile.col, grid.size)
        love.graphics.print("Hovering: " .. notation, 10, 35)
    end

    -- Selection information
    if selectedTile then
        local notation = Utils.gridToChessNotation(selectedTile.row, selectedTile.col, grid.size)
        love.graphics.print("Selected: " .. notation, 10, 55)
    end

    -- Instructions (simplified)
    love.graphics.setFont(love.graphics.newFont(12))
    local instructions = {
        "Left click: Select tile",
        "Right click: Deselect",
        "R: Reset grid",
        "ESC: Quit"
    }

    for i, instruction in ipairs(instructions) do
        love.graphics.print(instruction, 10, love.graphics.getHeight() - (#instructions * 15) + (i-1) * 15)
    end
end

return Renderer