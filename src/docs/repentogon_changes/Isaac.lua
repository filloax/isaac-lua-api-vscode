---Checks if a given character has completed all marks and returns the
---highest difficulty it was accomplished in.
---@param playerType PlayerType
---@return integer
---|0 # None
---|1 # Normal
---|2 # Hard
function Isaac.AllMarksFilled(playerType)
end

---Checks if a given character has completed all tainted-related marks
---and returns the highest difficulty it was accomplished in.
---@param playerType PlayerType
---@param taintedMarksGroup TaintedMarksGroup
---@return integer
---|0 # None
---|1 # Normal
---|2 # Hard
function Isaac.AllTaintedCompletion(playerType, taintedMarksGroup)
end

---@return boolean
function Isaac.CanStartTrueCoop()
end

--- Moves the windows mouse cursor to the center of the game's window. It
---won't move the cursor if the game's window is out of focus.
function Isaac.CenterCursor()
end

---@deprecated
---!Use Room:ClearBossHazards instead!
---
---Kills all projectiles and non-friendly NPCs capable of keeping doors closed.
---@param ignoreNPCs? boolean @default: `false`. If `true`, will not kill aforementioned NPCs.
function Isaac.ClearBossHazards(ignoreNPCs)
end

---Sets the challenge of the corresponding `challengeId` to completed.
---@param challengeId Challenge
function Isaac.ClearChallenge(challengeId)
end

---Deletes all completion marks for the provided character.
---@param playerType PlayerType
function Isaac.ClearCompletionMarks(playerType)
end

---Spawns a timer effect.
---
---The timer is called every game update. This means the timer only runs
---while the game is unpaused and uses update frames for its delay parameter
---(30 frames per second).
---
---If your use case requires a timer that takes paused time into acount, stick with a custom timer running on a RENDER callback.
---@param intervalFunction fun()
---@param interval number How many frames until intervalFunction is ran.
---@param times number The amount of times intervalFunction can be called after enough interval frames passed.
---@param persistent boolean If true, the timer will persist across rooms.
---@return EntityEffect
function Isaac.CreateTimer(intervalFunction, interval, times, persistent)
end

---Creates and returns a Weapon object. It is not automatically useable by
---`owner` and `EntityPlayer:SetWeapon` must be used in tandem.
---@param weaponType WeaponType
---@param owner Entity Advised that this only be used for `EntityPlayer` and `EntityFamiliar` objects.
---@return Weapon
function Isaac.CreateWeapon(weaponType, owner)
end

---Destroys the provided Weapon object.
---@param weapon Weapon
function Isaac.DestroyWeapon(weapon)
end

---Draws a line between two positions on the current render frame.
---@param startPos Vector
---@param endPos Vector
---@param startColor KColor
---@param endColor KColor
---@param thickness integer
function Isaac.DrawLine(startPos, endPos, startColor, endColor, thickness)
end

---Draws a quad for the current render frame.
---@param topLeftPosition Vector
---@param topRightPosition Vector
---@param bottomLeftPosition Vector
---@param bottomRightPosition Vector
---@param color KColor
---@param thickness integer
function Isaac.DrawQuad(topLeftPosition, topRightPosition, bottomLeftPosition, bottomRightPosition, color, thickness)
end

---Fills all of the completion marks for the character.
---@param playerType PlayerType
function Isaac.FillCompletionMarks(playerType)
end

---Returns entities inside of the given capsule, filtered by partitions mask.
---@param Capsule Capsule
---@param EntityPartitions? EntityPartitions @default: `-1`
---@return Entity[]
function Isaac.FindInCapsule(Capsule, EntityPartitions)
end

---Returns the achievement ID by name.
---@param name string
---@return Achievement --Returns `-1` if it fails to find an achievement with the provided name
function Isaac.GetAchievementIdByName(name)
end

---@param direction? Direction @default: `Direction.NO_DIRECTION`
---@return Vector --Returns a vector with a length of 1 or 0 corresponding to the provided direction.
---`NO_DIRECTION`: `Vector(0, 0)`
---
---`LEFT`: `Vector(-1, 0)`
---
---`UP`: `Vector(0, -1)`
---
---`RIGHT`: `Vector(1, 0)`
---
---`DOWN`: `Vector(0, 1)`
function Isaac.GetAxisAlignedUnitVectorFromDir(direction)
end

---Returns the bosscoloridx
---@param name string
---@return integer --Returns `-1` if it fails to find a boss color with the provided name
function Isaac.GetBossColorIdxByName(name)
end

---Returns the contents of the player's clipboard. If nothing is in the
---clipboard, `nil` is returned instead.
---@return string?
function Isaac.GetClipboard()
end

---Returns what position a collectible would actually spawn at from the
---provided position.
---@param position Vector
---@return Vector
function Isaac.GetCollectibleSpawnPosition(position)
end

---Returns a completion mark value for the provided character.
---@param playerType PlayerType
---@param markType CompletionType
---@return Difficulty
function Isaac.GetCompletionMark(playerType, markType)
end

---@class CompletionMarks
---@field PlayerType PlayerType
---@field MomsHeart Difficulty
---@field Isaac Difficulty
---@field Satan Difficulty
---@field BossRush Difficulty
---@field BlueBaby Difficulty
---@field Lamb Difficulty
---@field MegaSatan Difficulty
---@field UltraGreed Difficulty
---@field Hush Difficulty
---@field UltraGreedier Difficulty
---@field Delirium Difficulty
---@field Mother Difficulty
---@field Beast Difficulty

---Returns a dictionary of the character's current completion marks.
---@param playerType PlayerType
---@return CompletionMarks
function Isaac.GetCompletionMarks(playerType)
end

---Returns a table containing all the marks for a character like `Isaac.GetCompletionMarks`, but allows you to get the saved marked for a character that doesn't currently map to a `PlayerType`.
---
---Can be used to obtain marks for a character from a disabled mod, OR to assist in tranferring marks if a character needed to be renamed.
---
---`modId` is usually the workshop ID of the mod as a string, or the mod's `directory` attribute for non-workshop mods.
---@param modID string
---@param playerName string
---@return CompletionMarks
function Isaac.GetCompletionMarkData(modID, playerName)
end

---Sets the completion marks of a character to match an input table.
---Requires a dictionary containing all the marks for the character,
---getting it from GetCompletionMarks is advised for convenience.
---@param marks CompletionMarks
function Isaac.SetCompletionMarks(marks)
end

---Returns the cursor sprite that is rendered when `Options.MouseControl`
---is true.
---@return Sprite
function Isaac.GetCursorSprite()
end

---@param name string
---@return Ending
function Isaac.GetCutsceneIdByName(name)
end

---@param name string
---@return integer
function Isaac.GetEntitySubTypeByName(name)
end

---Returns the giantbook id by name. For vanilla giantbooks, the png filename, from the gfx xml attribute, is used as the giantbook name.
---@param name string
---@return Giantbook
function Isaac.GetGiantBookIdByName(name)
end

---@param name string
---@return BackdropType
function Isaac.GetBackdropIdByName(name)
end

---Returns a key-value table of all loaded script values, where the key is the path of the script and the value is what it returns.
---@return table<string, any>
function Isaac.GetLoadedModules()
end

---Returns the translation string associated with the given key in the given catagory.
---@param category string
---@param key string
---@param language Language
---@return string
---@overload fun(category: string, key: string, languageCode: string): string
function Isaac.GetLocalizedString(category, key, language)
end

---@param challengeId Challenge
---@return integer
function Isaac.GetModChallengeClearCount(challengeId)
end

---@param name string
---@return integer
function Isaac.GetNullItemIdByName(name)
end

---@return PersistentGameData
function Isaac.GetPersistentGameData()
end

---@param position Vector
---@param scale? boolean @default: `true`
---@return Vector
function Isaac.GetRenderPosition(position, scale)
end

---Returns the translation string associated with the given key in the given category. The translation is given in the currently selected language.
---@param category string
---@param key string
---@return string
function Isaac.GetString(category, key)
end

---Returns true if the challenge of the corresponding challengeid is completed.
---@param challengeId Challenge
---@return boolean
function Isaac.IsChallengeDone(challengeId)
end

---Returns `true` if `Game` is non-nil and the current state is correct.
---@return boolean
function Isaac.IsInGame()
end

---Creates a new blank `LevelGeneratorEntry` object.
---@return LevelGeneratorEntry
function Isaac.LevelGeneratorEntry()
end

---Plays a cutscene.
---@param cutsceneId Ending
---@param clearGameState? boolean @default: `false`
function Isaac.PlayCutscene(cutsceneId, clearGameState)
end

---Sets the contents of the player's clipboard.
---@param clipboardData string
---@return boolean wasSet True if the player's clipboard contents were set successfully.
function Isaac.SetClipboard(clipboardData)
end

---Sets a completion mark value of a character.
---@param playerType PlayerType
---@param markType CompletionType
---@param value integer
function Isaac.SetCompletionMark(playerType, markType, value)
end

---Displays a Win32 message box.
---@param title string The title of the message box.
---@param text string The text of the message box.
---@param icon? DialogIcons @default: `DialogIcons.ERROR`. The icon of the message box.
---@param buttons? DialogButtons @default: `DialogButtons.OK`. The buttons on the message box.
---@return DialogReturn buttonPRessed The value that indicates the button pressed.
function Isaac.ShowErrorDialog(title, text, icon, buttons)
end

---Simulates a window resize, useful to refresh some option changes like `MaxRenderScale`.
function Isaac.TriggerWindowResize()
end

---Converts the World position from input to a pinned main menu position that varies depending on the enum selected. It's important to reconvert this every frame, in a similar fashion to `Isaac.WorldToRender`, in order to properly render when menus are changed or the window is resized.
---@param menuId MainMenuType
---@param position Vector
---@return Vector
function Isaac.WorldToMenuPosition(menuId, position)
end

---@param musicid Music
function Isaac.SetCurrentFloorMusic(musicid)
end

---@param backdropid BackdropType
function Isaac.SetCurrentFloorBackdrop(backdropid)
end

---@param name string
function Isaac.SetCurrentFloorName(name)
end

---@return StbType
function Isaac.GetCurrentStageConfigId()
end

---Allows starting the game from within the main menu.
---@param playerType PlayerType
---@param challenge? Challenge @default: `Challenge.CHALLENGE_NULL`
---@param difficulty? Difficulty @default: `Difficulty.DIFFICULTY_NORMAL`
---@param seed? integer @default: `Random()`
---@param isCustomRun? boolean @default: `false`. Disables achievements if set to `true`
---@overload fun(playerType: PlayerType, challenge?: Challenge, difficulty?: Difficulty, seed?: Seeds)
function Isaac.StartNewGame(playerType, challenge, difficulty, seed, isCustomRun)
end

---@return DwmWindowAttributes
function Isaac.GetDwmWindowAttribute()
end

---@param attribute DwmWindowAttributes
function Isaac.SetDwmWindowAttribute(attribute)
end

---Returns the appended text on the game window's title.
---@return string
function Isaac.GetWindowTitle()
end

---Sets the appended text on the game window's title.
---@param title string
function Isaac.SetWindowTitle(title)
end

---Sets the 16x16 icon located on the game window. Does not update the icon elsewhere, such as the taskbar.
---@param icon integer | string Set to 0 for the default Isaac icon, 1 for the Tainted Isaac icon, or a string for the path to a custom icon.
---@param bypassSize? boolean @default: `false`. Set to `true` to bypass the 16x16 resolution cap.
function Isaac.SetIcon(icon, bypassSize)
end

---@param name string
---@return ItemPoolType
function Isaac.GetPoolIdByName(name)
end

---Returns a DoorMask representing all DoorSlots that are allowed for the given RoomShape.
---@param roomShape RoomShape
---@return DoorMask
function Isaac.GetAllowedDoorsMaskForShape(roomShape)
end
---Spawns an NPC forcing it to be a Boss, giving it a boss bar and boss-like qualities.
---@param Type EntityType
---@param Variant integer
---@param SubType integer
---@param Position Vector
---@param Velocity Vector
---@param Spawner Entity
---@param Seed? integer
---@return EntityNPC
function Isaac.SpawnBoss(Type,Variant,SubType,Position,Velocity,Spawner,Seed)
end

---Returns the sprite object for displaying controller-specific button inputs
---@return Sprite
function Isaac.GetButtonsSprite()
end

---Returns a high-resolution timestamp in nanoseconds. Useful for evaluating the performance cost of functions in a non-test environment or for high-precision clocks.
---
---The clock is precise enough to detect the time that passed between two subsequent calls of `Isaac.GetNanoTime()`
---@return integer
function Isaac.GetNanoTime()
end

---Marks the collectible as reworked, making the game not execute the item's original passive logic.
---
---Can only be set during mod load.
---
---**NOTE** Does not prevent the UseActiveItem logic from running.
---@param collectible CollectibleType
function Isaac.ReworkCollectible(collectible)
end

---Marks the player's birthright as reworked, making the game not execute the item's original passive logic.
---
---Can only be set during mod load.
---@param playerType PlayerType
function Isaac.ReworkBirthright(playerType)
end

---Marks the trinket as reworked, making the game not execute the trinket's original passive logic.
---
---Can only be set during mod load.
---@param trinket TrinketType
function Isaac.ReworkTrinket(trinket)
end

---Renders item collection sprite from collection menu/death screen.
---@param itemId CollectibleType
---@param pos Vector
---@param scale? Vector @default: `Vector.One`
---@param color? Color @default: `Color.Default`
function Isaac.RenderCollectionItem(itemId, pos, scale, color)
end

---Transfers Render coordinates into World coordinates.
---
---Unlike `Isaac.ScreenToWorld` (which transfers Window coordinates into World coordinates), this is the true inverse of `Isaac.WorldToScreen` (which transfers World coordinates into Render coordinates).
---
---More information can be obtained on [repentogon.com](https://repentogon.com/Isaac.html#rendertoworld)
---@param pos Vector
---@return Vector
function Isaac.RenderToWorld(pos)
end

---Similar to `Isaac.LoadModData`, but lets you read the saveX.dat file from any existing mod data folder, even if that mod is not currently enabled.
---@param name string
---@return string
function Isaac.LoadModDataFromFolder(name)
end

---Allows checking if a specific modded challenge has been completed by name. Works for challenges from mods that are not currently enabled, or have been renamed.
---
---`modId` is usually the workshop ID of the mod as a string, or the mod's `directory` attribute for non-workshop mods.
---@param modID string
---@param challengeName string
---@return boolean
function Isaac.GetModChallengeCompletionData(modID, challengeName)
end

---Allows setting whether a challenge has been completed.
---
---While setting completion to `false` does work with vanilla challenges, it is not recommended to use it on those, as there are no instances of challenges being uncompleted in vanilla, so it could lead to unexpected behaviour in specific scenarios.
---@param challengeID Challenge
---@param completed boolean
function Isaac.SetChallengeCompletion(challengeID, completed)
end

---@param name string
---@return BabySubType
function Isaac.GetBabyIdByName(name)
end

---@param modRef table
---@param filename? string @If specified, checks if a save file with that name exists.
---@return boolean
function Isaac.HasModData(modRef, filename)
end

---@param modRef table
---@param filename? string @If specified, will attempt to load a save file with that name.
---@return string @If data is not present, loads an empty string.
function Isaac.LoadModData(modRef, filename)
end

---@param modRef table
---@param filename? string @If specified, deletes the save file with that name.
function Isaac.RemoveModData(modRef, filename)
end

---@param modRef table
---@param data string
---@param filename? string @If specified, will create a save file with that name local to your mod. It is not automatically appended with a save file slot number, so it can be accessed globally across all save files.
function Isaac.SaveModData(modRef, data, filename)
end

---@param name string
---@return BossType
function Isaac.GetBossIdByName(name)
end

---@param name string
---@return StbType
function Isaac.GetStageIdByName(name)
end

---@param name string @Unique identifier assigned to your off-grid room. Keep this handy!
---@param persistent? boolean @If `true`, will persist for the entire run, similarly to the Lil Portal room from its Repentance+ rework
---@return integer @Returns the new, or existing, grid index for your off-grid room. Will always be a negative number
function Isaac.RegisterCustomOffGridRoomIndex(name, persistent)
end

---If inside a custom grid room, returns its assigned name. Otherwise, returns `nil`.
---@param index integer
---@return string?
function Isaac.GetCustomOffGridRoomName(index)
end

---If the name has been registered with an off-grid index, returns it. Otherwise, returns `nil`.
---@param name string
---@return integer?
function Isaac.GetCustomOffGridRoomIndex(name)
end
