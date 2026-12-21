---@class DungeonGenerator
local DungeonGenerator = {}

---@param gridIndex integer
---@param roomConfigRoom RoomConfigRoom
---@param doorMask? DoorMask @default: `-1`. Providing a DoorMask allows you to restrict the set of allowed doors for this room, even if the RoomConfigRoom has other slots available. Manually specifying the DoorMask can also enable placing adjacent rooms that are not connected to each other with doors.
---@return DungeonGeneratorRoom
function DungeonGenerator:PlaceRoom(gridIndex, roomConfigRoom, doorMask)
end

---By default, places a “placeholder” room that will be automatically filled in at the end of generation with a RoomConfigRoom with doors that fit with any other adjacent “placeholder” rooms. This is what you’d typically use for “normal” rooms.
---@param gridIndex integer
---@param options DungeonGeneratorOptions
---@overload fun(self: DungeonGenerator, row: integer, column: integer, options: DungeonGeneratorOptions): DungeonGeneratorRoom
---@return DungeonGeneratorRoom
function DungeonGenerator:PlaceRandomRoom(gridIndex, options)
end

---Allows manually populating a vanilla off-grid room with specific/custom data. Any such rooms not manually populated will automatically be filled in with the usual vanilla defaults.
---
---Custom off-grid rooms are handled through their usual dedicated functions.
---@param gridRoom GridRooms
---@param roomConfigRoom RoomConfigRoom
---@return DungeonGeneratorRoom
function DungeonGenerator:PlaceOffGridRoom(gridRoom, roomConfigRoom)
end

---Places the default starting room at the default location (GridIndex 84).
---
---Calling this function is not required, but you must place *something* at index 84.
---
---DoorMask allows you to restrict which door slots are usable.
---@param doorMask integer
---@return DungeonGeneratorRoom
function DungeonGenerator:TryPlaceDefaultStartingRoom(doorMask)
end

---Marks the final boss room of the floor (in case there are multiple), which is the one where things such as the trapdoor and devil room can spawn once cleared.
---
---**Required for valid layouts**
---@param dungeonGeneratorRoom DungeonGeneratorRoom
function DungeonGenerator:SetFinalBossRoom(dungeonGeneratorRoom)
end

---Mark an index as blocked, preventing rooms from being placed there.
---@param gridIndex integer
function DungeonGenerator:SetGreedGoldRoom(gridIndex)
end

---Returns true if the current layout is considered valid.
---
---Note that this function will currently also trigger RoomConfigRoom selection, assign doors, and may print errors to the console.
---@return boolean
function DungeonGenerator:Validate()
end

---Completely resets the layout back to a blank state.
function DungeonGenerator:Reset()
end

---When called for the first time (and not in greed mode), executes the `MC_LEVEL_GENERATOR_PARAMS` callback normally reserved for vanilla level generation. This allows you to poll for some general level generation requests, when appropriate, such as which special rooms are allowed to spawn, or additional special rooms requested by mods.
---
---Not necessary for curated layouts akin to Blue Womb, but provided for situations where such compatibility support could be helpful.
---@return LevelGeneratorParams
function DungeonGenerator:GetLevelGeneratorParams()
end