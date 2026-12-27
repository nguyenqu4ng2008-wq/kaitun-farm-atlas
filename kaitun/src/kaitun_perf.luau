-- Performance profiles for Kaitun A-Z. Toggles Atlas's own anti-lag config
-- switches (read live by listeners/hooks and listeners/functions/*).

local Config = require("@s/core/config")

local PROFILES: { [string]: { [string]: any } } = {
	Off = {
		hide_tokens = false,
		hide_particles = false,
		hide_duped_tokens = false,
		hide_blooms = false,
		hide_marks = false,
		hide_bees = false,
		hide_flowers = false,
		hide_balloons = false,
		hide_decorations = false,
		hide_main = false,
		hide_3d_rendering = false,
		az_ui_refresh = 0.2,
	},
	Balanced = {
		hide_tokens = false,
		hide_particles = false,
		hide_duped_tokens = true,
		hide_blooms = false,
		hide_marks = false,
		hide_bees = false,
		hide_flowers = false,
		hide_balloons = true,
		hide_decorations = true,
		hide_main = false,
		hide_3d_rendering = false,
		az_ui_refresh = 0.25,
	},
	["Max FPS"] = {
		hide_tokens = true,
		hide_particles = true,
		hide_duped_tokens = true,
		hide_blooms = true,
		hide_marks = true,
		hide_bees = true,
		hide_flowers = true,
		hide_balloons = true,
		hide_decorations = true,
		hide_main = true,
		hide_3d_rendering = true,
		az_ui_refresh = 0.5,
	},
}

local function apply(profile: string?)
	local values = PROFILES[profile or "Off"]
	if not values then
		return false
	end

	local StateConfig = Config.Values
	for key, value in values do
		StateConfig[key] = value
	end
	StateConfig.az_performance = profile
	return true
end

return {
	Profiles = PROFILES,
	Apply = apply,
}
