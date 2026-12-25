-- Wrapper around hl.bind that takes the keys as separate arguments:
--   bind_keys(action, mainMod, shiftMod, "Q")
--   bind_keys(action, mainMod, shiftMod, "Q", { flags })
-- joins the keys with " + " and calls hl.bind("SUPER + SHIFT + Q", action, flags).
-- `action` is an hl.dsp.* dispatcher (a table) or a Lua function.
-- If the last argument is a table, it is used as the flags table.
-- Returns hl.bind's result, so :unbind() still works.
local function bind_keys(action, ...)
	local t = type(action)
	if t ~= "function" and t ~= "table" and t ~= "userdata" then
		error("bind_keys: action must be a function or an hl.dsp.* dispatcher, got " .. t, 2)
	end

	local n = select("#", ...)
	local flags = nil
	if n > 0 and type((select(n, ...))) == "table" then
		flags = (select(n, ...))
		n = n - 1
	end

	if n == 0 then
		error("bind_keys: give at least one key", 2)
	end

	local keys = {}
	for i = 1, n do
		local key = (select(i, ...))
		if type(key) ~= "string" and type(key) ~= "number" then
			error("bind_keys: key " .. i .. " must be a string, got " .. type(key), 2)
		end
		keys[i] = key
	end

	local key_combo = table.concat(keys, " + ")
	if flags then
		return hl.bind(key_combo, action, flags)
	end
	return hl.bind(key_combo, action)
end

return bind_keys
