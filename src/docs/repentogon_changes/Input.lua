---@param idx integer
---@return string
function Input.GetDeviceNameByIdx(idx)
end

---@return Vector
function Input.GetMouseWheel()
end

---@param button MouseButton
---@return boolean
function Input.IsMouseBtnPressed(button)
end

---@param buttonAction ButtonAction
---@param controllerIndex integer
---@return integer[]
function Input.GetActionButtons(buttonAction, controllerIndex)
end

---Returns the animation frame in `(controls_)buttons.anm2` to use for the given button (-1 for invalid buttons).
---@param button integer
---@param controllerIndex integer
---@return integer
function Input.GetButtonFrame(button, controllerIndex)
end