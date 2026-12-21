---@class EntityConfigBoss
local EntityConfigBoss = {}

---@return BossType
function EntityConfigBoss:GetBossID()
end

---@return string
function EntityConfigBoss:GetName()
end

---@return string
function EntityConfigBoss:GetNamePath()
end

---@return string
function EntityConfigBoss:GetPortraitPath()
end

---@return Vector
function EntityConfigBoss:GetPivot()
end

---@return Achievement
function EntityConfigBoss:GetAchievement()
end

---@param idx integer
---@return EntityConfigBossAlt
function EntityConfigBoss:GetAlt(idx)
end

---@return integer
function EntityConfigBoss:GetNumAlts()
end