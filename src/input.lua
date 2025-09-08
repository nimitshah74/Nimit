---
--- Created by nimit.
--- Contains all input handling logic
--- DateTime: 06/09/25 10:26 PM
---

local Input = {}
local Utils = require("src/utils")

-- Handle mouse movement for hover effects
function Input.updateHover(grid, mouseX, mouseY, config)
    local row, col = Utils.screenToGrid(mouseX, mouseY, config)

    if row and col then
        return {row = row, col = col}
    end
    return nil
end

-- Handle mouse clicks
function Input.handleMousePress(grid, x, y, button, selectedTile, config)
    local row, col = Utils.screenToGrid(x, y, config)

    if button == 1 then -- Left mouse button
        if row and col then
            local newSelection = {row = row, col = col}
            Utils.debugPrint("Selected tile: " .. Utils.gridToChessNotation(row, col, grid.size))
            return newSelection
        else
            return nil -- Clicked outside grid
        end
    elseif button == 2 then -- Right mouse button
        Utils.debugPrint("Deselected tile")
        return nil
    end

    return selectedTile -- No change
end

-- Handle keyboard input (simplified - no resize keys)
function Input.handleKeyPress(key)
    if key == "escape" then
        love.event.quit()
    elseif key == "r" then
        Utils.debugPrint("Reset requested")
        return "reset"
    elseif key == "space" then
        Utils.debugPrint("Space pressed - ready for future functionality")
        return "space"
    end

    return nil
end

return Input