---@class EntityConfig
_G.EntityConfig = {}

---Returns the config of the provided entity.
---@param type EntityType
---@param variant? integer @default: `-1`
---@param subType? integer @default: `-1`
---@return EntityConfigEntity?
function EntityConfig.GetEntity(type, variant, subType)
end

---Returns the highest PlayerType currently assigned to a valid character.
---@return PlayerType
function EntityConfig.GetMaxPlayerType()
end

---Returns the config associated with the character of the specified PlayerType.
---@param playerType PlayerType
---@return EntityConfigPlayer?
function EntityConfig.GetPlayer(playerType)
end

---Returns nil if there is no co-op baby with the given ID.
---@param type BabySubType
---@return EntityConfigBaby?
function EntityConfig.GetBaby(type)
end

---Returns the highest ID (corresponds to SubType) currently assigned to a valid co-op baby.
---@return integer
function EntityConfig.GetMaxBabyID()
end

---@return integer
function EntityConfig.GetNumEdenHair()
end

--- Returns the filepath string to the png of the costume, or `nil` for invalid IDs. The first valid ID is 0.
---@return string?
function EntityConfig.GetEdenHair(id)
end

---@return BossType
function EntityConfig.GetBoss(bossID)
end

---@return integer
function EntityConfig.GetMaxBossID()
end

---Fetches the minimap icon for an entity.
---
---Returns `nil` if no icon would be shown.
---
---Some entity types/variants have “default” shared icons, which can be retrieved even if the variant/subtype is not specified (default penny, default slot machine, etc).
---@param entType EntityType
---@param variant? integer @default: `-1`.
---@param subtype? integer @default: `-1`.
---@return MinimapIcon?
function EntityConfig.GetMinimapIcon(entType, variant, subtype)
end

---Allows setting the minimap icon for an entity.
---
--- -1 can be provided for the Variant and/or SubType to assign a “default” icon for a specific entity Type or Variant. If a variant/subtype of that entity does not have its own icon, it will fall back to any icon registered for -1.
---
---Providing your ModReference (that thing returned by RegisterMod) is technically optional, but is recommended in case multiple mods define animations with the same name in their respective content anm2s. Providing this guarantees the icon only comes from your mod’s content anm2 (unless you are using a vanilla icon).
---@param entType EntityType
---@param variant integer
---@param subtype integer
---@param group MinimapIconGroup | string
---@param priority MinimapIconPriority | integer
---@param animation string
---@param frame integer
---@param modRef? ModReference @default: `nil`.
function EntityConfig.SetMinimapIcon(entType, variant, subtype, group, priority, animation, frame, modRef)
end

---Causes the specified entity to not have a minimap icon at all, in case it is a variant or subtype of an entity that normally has one.
---@param entType EntityType
---@param variant integer
---@param subtype integer
function EntityConfig.HideMinimapIcon(entType, variant, subtype)
end