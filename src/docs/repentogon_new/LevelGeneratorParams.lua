---@class LevelGeneratorParams
---@field AllowTreasureRooms boolean @This value can be overridden to force Treasure Rooms to spawn. Default value accounts for factors automatically such as Bloody Crown.
---@field AllowShops boolean @This value can be overridden to force Shops to spawn. Default value accounts for factors automatically such as Silver Dollar.
---@field AllowBedrooms boolean @This value can be overridden to allow Bedrooms to spawn. This does not guarantee/force that one will spawn, instead allowing the chance for it to spawn.
---@field AllowOtherSpecialRooms boolean @This value can be overridden to allow other special rooms to spawn, not including Treasure Rooms, Shops, Bedrooms, and Planetariums. This does not guarantee/force that these special rooms will spawn, instead allowing the chance for it to spawn. Planetarium appearances can be controlled with its dedicated callbacks.
local LevelGeneratorParams = {}

---Returns the current number of loops that the generation code will perform. This is roughly analogous to the “size” of the stage, though it is not 1:1 with the number of rooms.
---
--- - Base value: min(floor((LevelStage * 10) / 3 + 5 + (seed % 2)), 20)
--- - Basement I: 8~9
--- - Caves I: 15~16
--- - Depths I and beyond: 20
--- - Curse of the Labyrinth: +4
--- - Curse of the Maze: min(floor(basevalue * 1.8), 45)
--- - Void: 50~54 (note: custom void alts do not inherit this)
---@return number
function LevelGeneratorParams:GetNumGenerationLoops()
end

---Sets the current number of loops that the generation code will perform. This is roughly analogous to the “size” of the stage, though it is not 1:1 with the number of rooms.
---
--- - Base value: min(floor((LevelStage * 10) / 3 + 5 + (seed % 2)), 20)
--- - Basement I: 8~9
--- - Caves I: 15~16
--- - Depths I and beyond: 20
--- - Curse of the Labyrinth: +4
--- - Curse of the Maze: min(floor(basevalue * 1.8), 45)
--- - Void: 50~54 (note: custom void alts do not inherit this)
---@param amount number
function LevelGeneratorParams:SetNumGenerationLoops(amount)
end

---Adds/removes the current number of loops that the generation code will perform. This is roughly analogous to the “size” of the stage, though it is not 1:1 with the number of rooms.
---
--- - Base value: min(floor((LevelStage * 10) / 3 + 5 + (seed % 2)), 20)
--- - Basement I: 8~9
--- - Caves I: 15~16
--- - Depths I and beyond: 20
--- - Curse of the Labyrinth: +4
--- - Curse of the Maze: min(floor(basevalue * 1.8), 45)
--- - Void: 50~54 (note: custom void alts do not inherit this)
---@param amount number
function LevelGeneratorParams:AddGenerationLoops(amount)
end

---Returns the current minimum dead ends that the game wants to generate, if the initial generation loops do not create enough dead ends.
---@return number
function LevelGeneratorParams:GetNumDeadEnds()
end

---Allows increasing the minimum dead end target. This cannot be decreased, as dead ends are required for special rooms to spawn, and decreasing dead ends can lead to generation failures.
---@param amount? integer @default: `-1`.
function LevelGeneratorParams:AddDeadEnd(amount)
end

---Requests that the provided room be placed at an available dead end.
---
---“High Priority” rooms are placed early, and automatically add new dead ends to accommodate them. You do not need to call AddDeadEnd alongside this.
---
---“High Priority” is intended for important rooms, such as stage-specific gimmicks akin to the Knife Piece rooms. Prefer the lower priorities in most cases!
---
---If “High Priority” rooms cannot be placed, generation will fail and be retried. These rooms are also the last thing we will give up on if generation fails repeatedly, and an error will be printed to the console if we give up on placing a “High Priority” room.
---
---Repeated generation failures that require us to give up on these rooms should be rare outside of extreme cases (like if mods request way too many “High Priority” rooms) but you may want to have some sort of detection/fallback in the event that we fail to place the room, if it is important.
---@param roomConfigRoom RoomConfigRoom
function LevelGeneratorParams:AddHighPriorityExtraSpecialRoom(roomConfigRoom)
end

---Similar to “High Priority” rooms, these rooms are placed early (though after the “High Priority” rooms) and automatically add new dead ends (you do not need to call AddDeadEnd). However, generation will not fail if these rooms cannot be placed.
---
---Failure to place rooms should be rare outside of extreme cases, but the possibility should still be considered.
---@param roomConfigRoom RoomConfigRoom
function LevelGeneratorParams:AddMediumPriorityExtraSpecialRoom(roomConfigRoom)
end

---These rooms will be placed at available “dead ends” late in the process, if there are any left, but do not innately create additional dead ends themselves. Chance of success without increasing the size of the floor may be increased by disabling a vanilla special room via the room filter.
---@param roomConfigRoom RoomConfigRoom
function LevelGeneratorParams:AddLowPriorityExtraSpecialRoom(roomConfigRoom)
end

---Allows fetching the set of requested rooms. Primarily for potential use in custom floor generation.
---@return RoomConfigRoom[]
function LevelGeneratorParams:GetHighPriorityExtraSpecialRooms()
end

---Allows fetching the set of requested rooms. Primarily for potential use in custom floor generation.
---@return RoomConfigRoom[]
function LevelGeneratorParams:GetMediumPriorityExtraSpecialRooms()
end

---Allows fetching the set of requested rooms. Primarily for potential use in custom floor generation.
---@return RoomConfigRoom[]
function LevelGeneratorParams:GetLowPriorityExtraSpecialRooms()
end

---Prevents the specified vanilla RoomType from spawning on the floor.
---@param roomType RoomType
function LevelGeneratorParams:BlockRoomType(roomType)
end

---Returns `true` if the specified vanilla RoomType is prevented from spawning, either from BlockRoomType above or the current challenges’ room filter.
---@param roomType RoomType
---@return boolean
function LevelGeneratorParams:IsRoomTypeBlocked(roomType)
end