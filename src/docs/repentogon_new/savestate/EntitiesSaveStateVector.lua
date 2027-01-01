---@class EntitiesSaveStateVector
local EntitiesSaveStateVector = {}

---TODO: Document me!
---@param index integer
---@return EntitySaveState
function EntitiesSaveStateVector:Get(index)
end

---TODO: Document me!
---@param type EntityType
---@param variant? integer @default: `0`
---@param subType? integer @default: `0`
---@return EntitySaveState
function EntitiesSaveStateVector:GetByType(type, variant, subType)
end

function EntitiesSaveStateVector:Clear()
end