---
--- Created by nimit.
--- DateTime: 06/09/25 10:36 PM
---

-- Load all modules
local Config = require("src/config")
local Grid = require("src/grid")
local Input = require("src/input")
local Renderer = require("src/renderer")
local Utils = require("src/utils")

-- Game state
local gameGrid
local selectedTile = nil
local hoveredTile = nil

-- Initialize grid using config values
function initializeGrid()
    gameGrid = Grid.new(Config)
    selectedTile = nil
    Utils.debugPrint("Grid initialized with size: " .. Config.GRID.SIZE)
end

-- LÖVE 2D Callbacks
function love.load()
    love.window.setTitle(Config.WINDOW.TITLE)
    love.window.setMode(Config.WINDOW.WIDTH, Config.WINDOW.HEIGHT)

    -- Initialize grid using hardcoded config value
    initializeGrid()

    Utils.debugPrint("Eternal Gambit loaded successfully!")
    Utils.debugPrint("Grid size: " .. Config.GRID.SIZE .. "x" .. Config.GRID.SIZE)
    Utils.debugPrint("Tile size: " .. Config.GRID.TILE_SIZE .. " pixels")
end

function love.update(dt)
    -- Update hover state based on mouse position
    local mouseX, mouseY = love.mouse.getPosition()
    hoveredTile = Input.updateHover(gameGrid, mouseX, mouseY, Config)
end

function love.draw()
    Renderer.draw(gameGrid, Config, selectedTile, hoveredTile)
end

function love.mousepressed(x, y, button, istouch, presses)
    selectedTile = Input.handleMousePress(gameGrid, x, y, button, selectedTile, Config)
end

function love.keypressed(key)
    local action = Input.handleKeyPress(key)

    if action == "reset" then
        initializeGrid() -- Reset grid
    end
end

-- Example of how to add pieces (for future development)
function addExamplePieces()
    Grid.placePiece(gameGrid, 1, 1, {type = "rook", color = "white"})
    Grid.placePiece(gameGrid, gameGrid.size, gameGrid.size, {type = "king", color = "black"})
end