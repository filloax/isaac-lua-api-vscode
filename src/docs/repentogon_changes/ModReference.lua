
---@param filename? string @If specified, checks if a save file with that name exists.
---@return boolean
function ModReference:HasModData(filename)
end

---@param filename? string @If specified, will attempt to load a save file with that name.
---@return string @If data is not present, loads an empty string.
function ModReference:LoadModData(filename)
end

---@param filename? string @If specified, deletes the save file with that name.
function ModReference:RemoveModData(filename)
end

---@param data string
---@param filename? string @If specified, will create a save file with that name local to your mod. It is not automatically appended with a save file slot number, so it can be accessed globally across all save files.
function ModReference:SaveModData(data, filename)
end