# Change Log

* [1.19.1]
    - Fix StbType enum def (Ignatz)
    - CallbackAutoComplete: Improve param name picking (Ignatz)

* [1.19.0]
    - Support for REPENTOGON 2.0
    - Add Repentance+ GridRoom enums
    - Fix MC_POST_PICKUP_GET_LOOT_LIST missing the LootList argument
    - Fix EntityPlayer:DropCollectible's return value
    - Fix Beam's constructor overload not returning Beam
    - MusicManager:Play's Volume arg is optional
    - Various miscellaneous comment updates

* [1.18.2]
    - Remove lua runtime version setting as it broke some things with assumptions

* [1.18.1]
    - Partially revert early callback changes in last version (`MC_PRE_SELECT_AMBUSH_WAVE`, `MC_PRE_SELECT_GREED_WAVE` and `MC_PRE_NPC_GET_LOOT_LIST`)
    - Add alternate `DipSubType` enums

* [1.18.0]
    - When REPENTOGON is enabled, the workspace Lua runtime is now set to LuaJIT (with LuaJIT extensions enabled) to match REPENTOGON's LuaJIT port; vanilla stays on Lua 5.3
    - Add REPENTOGON callbacks `MC_PRE_SELECT_AMBUSH_WAVE`, `MC_PRE_SELECT_GREED_WAVE` and `MC_PRE_NPC_GET_LOOT_LIST`
    - `MC_PRE_ADD_COLLECTIBLE` can return `false` to prevent the collectible from being added
    - `MC_PRE_PLAYER_ADD_HEARTS`/`MC_POST_PLAYER_ADD_HEARTS`: `AddHealthType` argument is now named `healthType`
    - Clarify that familiar firing callbacks only apply to non-player-copying familiars
    - Document `Weapon:PlayItemAnim`, `Weapon:ClearItemAnim` and `Weapon:IsItemAnimFinished`; fix `PlayItemAnim` params (`animType`, `direction`, `frame`)
    - Rename `Entity:GetBrimstoneMarkCooldown` to `Entity:GetBrimstoneMarkCountdown`
    - `Room:GetItemPool`'s `Seed` param is now optional
    - Fix `XMLData.GetBossColorByTypeVarSub`, `GetEntryFromEntity` and `GetEntryByOrder` missing return types

* [1.17.1]
    - Completion: fix function names

* [1.17.0]
    - New callback autocomplete feature: callbacks are autocompleted when writing AddCallback and getting to function arg, see README for full info (thanks Ignatz for most of the code!)
    - Add missing rgon grid spawn callbacks (Ignatz)
    - Add CacheFlags, EntityPartitions, and UseFlags that compatible with integer (GoldenShit233)

* [1.16.0]
    - Support for REPENTOGON 1.1.3
    - Various additions and fixes from PR #33 - 38 (Guantol, Ignatz-dev, and GoldenShit233 contribution)

* [1.15.2]
    - Fix : path registration again

* [1.15.1]
    - Custom add callback method registration properly matches paths with : (e.g. registering Mod:AddExtraCallback())
    - Show errors in case loading .isaac-config.lua fails
    - Custom callback returns in plugin are always optional

* [1.15.0]
    - Now has a plugin bundled to auto-recognize callback function parameters with no annotations
        - Plugin can be disabled via a new config setting
        - Works with both functions defined inline in :AddCallback, and functions defined elsewhere
          in the same file then passed to :AddCallback
        - Workspaces can now declare their own custom callback types and custom `AddCallback`-like
          registration functions (like `StageAPI.AddCallback`) via a `.isaac-config.lua` file
    - Callback aliases (CALLBACK_NAME_FUN) offered for custom callback function recognition
    - Add StageAPI support config setting, off by default
        - Adds stageAPI callback aliases
        - Also adds stageAPI callbacks to autorecognition plugin
        - Does not add stageAPI types as they are provided by it, add it to your workspace
    - Fix comments on EntityPickup:Morph

* [1.14.1]
	- Support for REPENTOGON 1.1.2d and 1.1.2de
	- Added the overload for EntiyFamiliar:TryAimAtMarkedTarget
	- Fixed incorrent names for Capsule:GetVec2 and Capsule:GetVec3
	- Added Shape:Circle
	- Any functions with an "ignoreModifiers" argument has been given a comment stating how it functions.

* [1.14.0]
	- Support for REPENTOGON 1.1.2
	- Add RGON's Font overload
	- Add missing RGON callbacks MC_POST_BACKDROP_CHANGE, MC_POST_BOMB_DAMAGE, MC_POST_BOMB_TEARFLAG_EFFECTS, MC_PRE_BOSS_SELECT, MC_PRE_FAMILIAR_CAN_CHARM
	- Update CompletionType enum
	- Add missing Dimension param in Level:CanPlaceRoom
	- Fix GridEntity WaterClipFlag functions being on vanilla instead of RGON
	- Add all Repentance+ additions to the vanilla API
	- Add missing EntityEffect.CreateLootPreview
	- Separate local and global functions for EntityEffect
	- Add missing customVarData param on EntityPlayer:UseActiveItem
	- Add missing param to Isaac.Rework[Collectible/Birthright/Trinket] functions
	- Miscellaneous minor tweaks to various param values and comments

* [1.13.2]
	- Support for REPENTOGON 1.1.1
	- Add REPENTOGON's Room:ClearBossHazards

* [1.13.1]
	- Add EntityNPC:GetPathfinder
	- Add MC_POST_PLAYER_ADD_EFFECT and MC_POST_ROOM_ADD_EFFECT
	- Update comments for MC_POST_PLAYER_TRIGGER_EFFECT_REMOVED and MC_POST_ROOM_TRIGGER_EFFECT_REMOVED. They accept ItemConfigItem as optional arguments
	- Specify return value for RoomConfigEntries:Get

* [1.13.0]
	- Support for REPENTOGON 1.1.0
	- Changed how static methods are exposed under EntityNPC, EntityPickup, and EntityLaser to better separate the global and object versions of the class
	- Add EntityPlayer:AddTrinketEffect and EntityNPC.ThrowMaggot
	- Move EntityPlayer:GetTearRangeModifier to vanilla docs
	- Fix various optional arguments not being labelled as such
	- Fix wrong return value for HistoryItem:GetItemPoolType
	- Fix incorrect name for StatsMenu.IsSecretsMenuVisible
	- Fix RGON's ItemConfigCard variables being sorted under the wrong class
	- Fix incorrect parameters for RGON's EntityNPC.ThrowX functions
	- Add many comments to the Room class' functions and other misc functions

* [1.12.3]
	- Fix two incomplete bitflag enums, causing errors to appear

* [1.12.2]
    - PR [#31](https://github.com/filloax/isaac-lua-api-vscode/pull/31): ItemPool and ItemConfig changes (epfly6)

* [1.12.1]

    - Add Get/SetBloodLustCounter, SubCharge field under ActiveItemDesc, CharacterMenu.SetSelectedCharacterID(ID), RandomVector(), EntityPickup.GetRandomPickupVelocity(Position, RNG, VelocityType), and various Room functions
	- Add PRE_LASER_COLLISION callback
	- Update comments to GRID_COLLISION callbacks with return types and optional args
	- Update comments to PRE_KNIFE_COLLISION and PRE_NPC_COLLISION to be consistent with the other PRE_COLLISION callbacks
	- Add comments to various functions and class fields for more detailed information found on the API docs
	- Fix GetCollectibleFlag.BAN_PASSIVES being incorrectly named as GetCollectibleFlag.BAN_PASSIVE
	- WeaponModifier and EntityTag enumerations are now defined with BitFlags instead of all being "1"
	- Specify specific enumerations for various parameters instead of plain integers
	- Fix some incorrect/missing parameters and returns in various functions and class fields
	- Many functions updated to specify if their arguments are optional
	- PR [#28](https://github.com/filloax/isaac-lua-api-vscode/pull/28): Param and return changes (Kerkel)
	- PR [#29](https://github.com/filloax/isaac-lua-api-vscode/pull/29): Merge RoomConfig with RoomConfigHolder and Add BossPool related classes (Guantol-Lemat)

* [1.12.0]

    - Fix extension erroring when opneing files outside of a workspace, will now self-disable in that case (check README!)
    - Add REPENTANCE_PLUS global
    - Fix FromAngle not being available on global Vector
    - Add Options.JacobEsauControls for Repentance+
    - Rename GetPillcolor -> GetPillColor
    - LoadGraphics argument on Sprite:Load is optional
    - Corrected LevelCurse enum's values all being the exact same
    - Add various missing variables, functions, and arguments for both vanilla and REPENTOGON content
    - PR #25: ItemConfigCard changes

* [1.11.1]

    - Fix enum typos in build
    - Fix EntityEffect.CreateLight (from nazjun)
    - Document Isaac.GetAxisAlignedUnitVectorFromDir (from nazjun)
    - Explain return type on ENTITY_TAKE_DMG
    - strings on HUD:ShowFortuneText are optional
    - Add Color.Default
    - Fix collision callback descriptions
    - Fix FullCharge, Color.Lerp
    - Add Color.Default

* [1.11.0]

    - Support for REPENTOGON 1.0.12
    - Fix issues with ItemConfig: Correct enum values, add descriptions, and move ItemConfig.Config under the enum instead of the class
    - Add missing description information to MC_USE_ITEM and MC_USE_CARD
    - Add XMLNode.BOSSCOLOR

* [1.10.1]

    - Tweaks to REPENTOGON docs

* [1.10.0]

    - Support for REPENTOGON 1.0.11
    - Fix REPENTOGON-added Grid Entity subclasses not being a child of the GridEntity class
    - Fix EntityPlayer:GetFootprintColor returning Color instead of KColor
    - ItemConfig and RoomDescriptor both now work properly as both a class and an enum
    - Add some missing functions

* [1.9.7]

    - Fix for dupe ItemConfig and missing TEARFLAG warnings
    - Fix a few incomplete functions
    - Add remaining additions up to REPENTOGON v1.0.10c

* [1.9.6]

    - Fix EntityConfigEntity:GetGibsAmount
    - RNG constructor and Get/SetConceptionFlags
    - Add ItemConfigItem.CraftingQuality
    - Assort RGON update additions
    - Fix $schema issue when editing files that led to wrong .luarc.json being generated

* [1.9.5]

    - Remove duplicates for SetOverlayFrame

* [1.9.4]

    - Accepts and preserves non-standard JSON formatting in .luarc (comments, trailing commas)

* [1.9.3]

    - Support for REPENTOGON 1.0.9b
    - Tweaks to REPENTOGON and Vanilla docs

* [1.9.2]

    - Support for REPENTOGON 1.0.9a
    - Tweaks to REPENTOGON docs (Sanio, SomeEngineer and thicco-catto contribution)

* [1.9.1]

    - Add Giantbook.MEGA_MUSH
    - Fix MC_TRIGGER_PLAYER_DEATH_POST_CHECK_REVIVES not having it's ID
    - Fix XMLData.GetEntryFromEntity using EntityPlayer instead of Entity

* [1.9.0]

    - Support for REPENTOGON 1.0.9 and some other docs adjustments by Sanio (It's me, I'm Sanio, I can do this now :>)

* [1.8.3]

    - Assorted tweaks and improvements (Sanio & S0meEngineer contribution)

* [1.8.2]

    - Tweaks to REPENTOGON docs (Syntax Sculptor contribution)

* [1.8.1]

    - Tweaks to REPENTOGON docs

* [1.8.0]

    - include defined as alias of require
    - Support for REPENTOGON 1.0.8 (thanks Sanio!)

* [1.7.4]

    - Fix flag enums

* [1.7.3]

    - REPENTOGON
        - XMLData.GetBossColorByTypeVarSub
    - Define Vector.One and Vector.Zero as Vectors
    - Assorted fixes

* [1.7.2]

    - Fix some REPENTOGON functions and overloads
    - Fix some vanilla functions

* [1.7.1]

    - Fix various duplicate entries in REPENTOGON docs
    - More contributions by Sanio and Maya-bee
    - Internal changes: enums are saved as JSON instead
    - Internal changes: now no longer uses docs repo as submodule

* [1.7.0]

    - Many fixes, docs and improvements thanks to Sanio!

* [1.6.1]

    - Fix syntax errors in REPENTOGON API docs

* [1.6.0]

    - Support for [REPENTOGON](https://repentogon.com/) API! Can be enabled via extension settings. Thanks to 4head for writing the Lua docs for it!
    - Re-enabled ModReference class
    - Internal changes

* [1.5.0]

    - The extension now detects if the workspace matches a isaac mod project, and asks the user for confirmation before enabling (once per workspace).
    - Add palette commands to manually enable/disable the extension in the workspace (if you initially denied to enable it)
    - Fixed some warnings in the lua api file

* [1.3.9]

    - Added new enum and API from Repentance 1.7.9b

* [1.3.8]

    - Added new enum values from Repentance 1.7.9a
        + ModCallbacks
            + MC_PRE_ENTITY_DEVOLVE
        + SoundEffect: various missing values
        + TearFlags: various missing values
    - Added functions to Hud from Repentance 1.7.9a
        + Hud:Update()
        + Hud:Render()
        + Hud:PostUpdate()

* [1.3.7]

    - Added new enum values from Repentance 1.7.9
        + PickupPrice
            + PRICE_ONE_SOUL_HEART
            + PRICE_TWO_SOUL_HEARTS
            + PRICE_ONE_HEART_AND_ONE_SOUL_HEART
    - Added missing enum value
        + PickupVariant 
            + PICKUP_BROKEN_SHOVEL 

* [1.3.6]

    - Add some fields that were officially undocumented but work (thanks to kittenchilly)
        + EntityFamiliar:
            + IsDelayed
            + IsFollower
            + OrbitLayer
            + OrbitSpeed
        + ItemConfig_Item:
            + AddCostumeOnPickup
        + RoomConfig_Room:
            + OriginalVariant
        + RoomConfig_Spawn:
            + Entries

* [1.3.5]

    - Set lua version to 5.3
    - Fix function params for various EntityPlayer methods
    - Add MinimapAPI to globals

* [1.3.4]

    - Fix warnings in repentanceapi.lua
    - Fix function params for Isaac.CountEntities, Isaac.GridSpawn, EntityPlayer:SetPocketActive, EntityNPC.ThrowSpider

* [1.3.3]

    - Fix UseActiveItem

* [1.3.2]

    - Fix Isaac.Spawn and Game:Spawn parent not being nullable
    - Fix Game:HasHallucination return type

* [1.3.1]

    - Fix GetPtrHash warnings

* [1.3.0]

    - Use vscode-lua's 3.5.0 new features:
        - @operator: Vectors and other classes with custom operators should work, currently doesn't support number-vector operators such as

        ```
        local a = Vector(0,1)
        local b = 2 * a
        ```
        - @enum: Enums are now properly defined as enum types
    - Fix EntityPlayer:UseActiveItem overloading
    - Fix removing old versions of library

* [1.2.2]

    - Fixed associations setting

* [1.2.1]

    - Fixed some return types for Isaac and Entity classes

* [1.2.0]

    - Settings are now applied locally to the project, without affecting the global settings of the Lua extension, will be configurable in the future on a per-project basis
    - Added "workspaceSettings" setting to disable changing base VSCode settings (ie anm2 to XML file associations)
    - Added placeholder metamethods (:__add, etc) to Vector, will replace with proper metamethod definitions when the Lua extension adds them

* [1.1.3]

    - Fix Entity:ToX() methods
    - Fix RoomDescriptor enum namespace

# [1.1.2]

    - Add API globals to Lua settings 

## [1.1.1]

    - Fix Isaac.FindInRadius and Isaac.FindByType return type
    - Fix some methods having arguments wrongly set as required
    - Fix misnamed fields

## [1.1.0]

    - Added enums to the autocomplete
    - Fix ItemConfig autocomplete

## [1.0.4]

    - Page fixes (still still learning VSCode publishing)

# [1.0.3]

    - Update API to repository changes.

## [1.0.1] - [1.0.2]
        
    - Page fixes (still learning VSCode publishing)

## [1.0.0]

    - Initial release