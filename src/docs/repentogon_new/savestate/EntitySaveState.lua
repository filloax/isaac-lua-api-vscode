---@class EntitySaveState
local EntitySaveState = {}

---TODO: Document me!
---@return boolean
function EntitySaveState:GetB1()
end

---TODO: Document me!
---@return boolean
function EntitySaveState:GetB2()
end

---Returns the equivalent `Entity.DropSeed`
---@return integer
function EntitySaveState:GetDropSeed()
end

---TODO: Document me!
---@return number
function EntitySaveState:GetF1()
end

---TODO: Document me!
---@return number
function EntitySaveState:GetF2()
end

---Returns the equivalent `Entity.SpawnGridIndex`
---@return integer
function EntitySaveState:GetGridSpawnIdx()
end

---TODO: Document me!
---@return integer
function EntitySaveState:GetI1()
end

---TODO: Document me!
---@return integer
function EntitySaveState:GetI2()
end

---TODO: Document me!
---@return integer
function EntitySaveState:GetI3()
end

---TODO: Document me!
---@return integer
function EntitySaveState:GetI4()
end

---TODO: Document me!
---@return integer
function EntitySaveState:GetI5()
end

---TODO: Document me!
---@return integer
function EntitySaveState:GetI6()
end

---TODO: Document me!
---@return integer
function EntitySaveState:GetI7()
end

---TODO: Document me!
---@return integer
function EntitySaveState:GetI8()
end

---Returns the equivalent `Entity.InitSeed`
---@return integer
function EntitySaveState:GetInitSeed()
end

---Returns the equivalent `Entity.SpawnerType`
---@return EntityType
function EntitySaveState:GetSpawnerType()
end

---Returns the equivalent `Entity.SpawnerVariant`
---@return integer
function EntitySaveState:GetSpawnerVariant()
end

---Returns the equivalent `Entity.SubType`
---@return integer
function EntitySaveState:GetSubType()
end

---Returns the equivalent `Entity.Type`
---@return EntityType
function EntitySaveState:GetType()
end

---TODO: Document me!
---@return integer
function EntitySaveState:GetU1()
end

---Returns the equivalent `Entity.Variant`
---@return integer
function EntitySaveState:GetVariant()
end

---TODO: Document me!
---@param value boolean
function EntitySaveState:SetB1(value)
end

---TODO: Document me!
---@param value boolean
function EntitySaveState:SetB2(value)
end

---TODO: Document me!
---@param value number
function EntitySaveState:SetF1(value)
end

---TODO: Document me!
---@param value number
function EntitySaveState:SetF2(value)
end

---TODO: Document me!
---@param value integer
function EntitySaveState:SetI1(value)
end

---TODO: Document me!
---@param value integer
function EntitySaveState:SetI2(value)
end

---TODO: Document me!
---@param value integer
function EntitySaveState:SetI3(value)
end

---TODO: Document me!
---@param value integer
function EntitySaveState:SetI4(value)
end

---TODO: Document me!
---@param value integer
function EntitySaveState:SetI5(value)
end

---TODO: Document me!
---@param value integer
function EntitySaveState:SetI6(value)
end

---TODO: Document me!
---@param value integer
function EntitySaveState:SetI7(value)
end

---TODO: Document me!
---@param value integer
function EntitySaveState:SetI8(value)
end

---Sets the equivalent `Entity.Position`
---@param position Vector
function EntitySaveState:SetPos(position)
end

---Sets the equivalent `Entity.SubType`
---@param subType integer
function EntitySaveState:SetSubType(subType)
end

---Sets the equivalent `Entity.Type`
---@param type integer
function EntitySaveState:SetType(type)
end

---TODO: Document me!
---@param num integer
function EntitySaveState:SetU1(num)
end

---Sets the equivalent `Entity.Variant`
---@param variant integer
function EntitySaveState:SetVariant(variant)
end

---Returns whatever icon would be used for the entity.
---@return MinimapIcon? `nil` if no icon would be shown.
function EntitySaveState:GetMinimapIcon()
end

---If the entity has an override icon set, returns it.
---@return MinimapIcon? `nil` if no override is set
function EntitySaveState:GetMinimapIconOverride()
end

---Allows setting a persistent override to the icon for this specific entity. Not entities of its type - this SPECIFIC one, for as long as it persists.
---@param group MinimapIconGroup | string
---@param priority MinimapIconPriority | integer
---@param animation string
---@param frame integer
---@param modReference? ModReference @default: `nil`.
function EntitySaveState:SetMinimapIconOverride(group, priority, animation, frame, modReference)
end

---Unique override that prevents this entity from creating a minimap icon at all.
function EntitySaveState:HideMinimapIcon()
end

---Removes any existing minimap icon override for this entity.
function EntitySaveState:ClearMinimapIconOverride()
end