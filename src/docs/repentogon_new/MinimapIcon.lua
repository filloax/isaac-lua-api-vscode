---@class MinimapIcon
local MinimapIcon = {}

---@return string
function MinimapIcon:GetGroup()
end

---@return string
function MinimapIcon:GetAnimation()
end

---@return integer
function MinimapIcon:GetFrame()
end

---@return integer
function MinimapIcon:GetPriority()
end

---Returns a copy of the Sprite object used on the minimap. Modifiying it has no effect on its visuals on the minimap.
---@return Sprite
function MinimapIcon:GetSprite()
end