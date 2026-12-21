---For the purposes of storing per-mod arbitrary data for all entities that support being persistent across exit & continue (players, familiars, pickups, bombs, slots, etc.).
---
---All data tracked by this class is saved and restored automatically.
---@class SaveStateManager
local SaveStateManager = {}

---Returns a Lua table containing mod-related data associated with the current save slot.
---
---Can be used to hold any arbitrary data that is saved automatically. Data is overwritten any time the game would save or load a game state, such as selecting a save file, exiting a run, or using Glowing Hourglass.
---@param modRef ModReference
---@return table
function SaveStateManager.GetGameData(modRef)
end

---Clears any associated data saved into the table returned from `SaveStateManager.GetGameData`
---@param modRef ModReference
function SaveStateManager.ClearGameData(modRef)
end

---Returns a Lua table containing mod-related data associated with the entity.
---
---Additionally returns whether or not the table is newly created or pre-existing.
---@param modRef ModReference
---@param ent Entity
---@return table, boolean
function SaveStateManager.GetEntityData(modRef, ent)
end

---Returns a Lua table containing mod-related data associated with the entity.
---
---Additionally returns whether or not the table is newly created or pre-existing.
---@param modRef ModReference
---@param saveState EntitiesSaveState
---@return table, boolean
function SaveStateManager.GetEntitySaveStateData(modRef, saveState)
end

---Like `GetEntityData` but only returns a table if it already exists.
---@param modRef ModReference
---@param ent Entity
---@return table?
function SaveStateManager.TryGetEntityData(modRef, ent)
end

---Like `GetEntitySaveStateData` but only returns a table if it already exists.
---@param modRef ModReference
---@param saveState EntitiesSaveState
---@return table?
function SaveStateManager.TryGetEntitySaveStateData(modRef, saveState)
end

---@alias EntitySaveStateManager SaveStateManager
_G.EntitySaveStateManager = SaveStateManager