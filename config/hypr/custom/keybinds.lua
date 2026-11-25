hl.bind(
	"CTRL+SUPER+ALT+Slash",
	hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"),
	{ description = "Edit user keybinds" }
)

hl.bind(
	"CTRL+SUPER+ALT+Slash",
	hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"),
	{ description = "Edit user keybinds" }
)

local function sync_lid_state()
	local f = io.popen("awk '{print $2}' /proc/acpi/button/lid/*/state 2>/dev/null")
	local state = f and f:read("*l") or "open"
	if f then
		f:close()
	end

	local has_external = false
	for _, m in ipairs(hl.get_monitors()) do
		if m.name ~= "eDP-1" then
			has_external = true
			break
		end
	end

	if state == "closed" and has_external then
		hl.monitor({ output = "eDP-1", disabled = true })
	else
		hl.monitor({ output = "eDP-1", disabled = false })
	end
end

-- Check lid state immediately on boot / config reload
sync_lid_state()

-- Also update whenever lid opens or closes live
hl.bind("switch:on:Lid Switch", sync_lid_state, { locked = true })
hl.bind("switch:off:Lid Switch", sync_lid_state, { locked = true })
