---@class EntitiesSaveState
local EntitiesSaveState = {}

---TODO: Document me!
---@return boolean
function EntitiesSaveState:GetB1()
end

---TODO: Document me!
---@return boolean
function EntitiesSaveState:GetB2()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetDropSeed()
end

---TODO: Document me!
---@return number
function EntitiesSaveState:GetF1()
end

---TODO: Document me!
---@return number
function EntitiesSaveState:GetF2()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetGridSpawnIdx()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetI1()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetI2()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetI3()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetI4()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetI5()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetI6()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetI7()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetI8()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetInitSeed()
end

---TODO: Document me!
---@return EntityType
function EntitiesSaveState:GetSpawnerType()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetSpawnerVariant()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetSubType()
end

---TODO: Document me!
---@return EntityType
function EntitiesSaveState:GetType()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetU1()
end

---TODO: Document me!
---@return integer
function EntitiesSaveState:GetVariant()
end

---TODO: Document me!
---@param value boolean
function EntitiesSaveState:SetB1(value)
end

---TODO: Document me!
---@param value boolean
function EntitiesSaveState:SetB2(value)
end

---TODO: Document me!
---@param value number
function EntitiesSaveState:SetF1(value)
end

---TODO: Document me!
---@param value number
function EntitiesSaveState:SetF2(value)
end

---TODO: Document me!
---@param value integer
function EntitiesSaveState:SetI1(value)
end

---TODO: Document me!
---@param value integer
function EntitiesSaveState:SetI2(value)
end

---TODO: Document me!
---@param value integer
function EntitiesSaveState:SetI3(value)
end

---TODO: Document me!
---@param value integer
function EntitiesSaveState:SetI4(value)
end

---TODO: Document me!
---@param value integer
function EntitiesSaveState:SetI5(value)
end

---TODO: Document me!
---@param value integer
function EntitiesSaveState:SetI6(value)
end

---TODO: Document me!
---@param value integer
function EntitiesSaveState:SetI7(value)
end

---TODO: Document me!
---@param value integer
function EntitiesSaveState:SetI8(value)
end

---TODO: Document me!
---@param position Vector
function EntitiesSaveState:SetPos(position)
end

---TODO: Document me!
---@param subType integer
function EntitiesSaveState:SetSubType(subType)
end

---TODO: Document me!
---@param type integer
function EntitiesSaveState:SetType(type)
end

---TODO: Document me!
---@param num integer
function EntitiesSaveState:SetU1(num)
end

---TODO: Document me!
---@param variant integer
function EntitiesSaveState:SetVariant(variant)
end

---Returns whatever icon would be used for the entity.
---@return MinimapIcon? `nil` if no icon would be shown.
function EntitiesSaveState:GetMinimapIcon()
end

---If the entity has an override icon set, returns it.
---@return MinimapIcon? `nil` if no override is set
function EntitiesSaveState:GetMinimapIconOverride()
end

---Allows setting a persistent override to the icon for this specific entity. Not entities of its type - this SPECIFIC one, for as long as it persists.
---@param group MinimapIconGroup | string
---@param priority MinimapIconPriority | integer
---@param animation string
---@param frame integer
---@param modReference? ModReference @default: `nil`.
function EntitiesSaveState:SetMinimapIconOverride(group, priority, animation, frame, modReference)
end

---Unique override that prevents this entity from creating a minimap icon at all.
function EntitiesSaveState:HideMinimapIcon()
end

---Removes any existing minimap icon override for this entity.
function EntitiesSaveState:ClearMinimapIconOverride()
end