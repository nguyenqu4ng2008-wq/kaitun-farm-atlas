-- Kaitun A-Z autopilot coordinator: one-click Blue Team progression from
-- starter bees to endgame. Wires quests, gear, flight and performance together.

local Config = require("@s/core/config")
local Progression = require("@s/kaitun_progression")
local Quests = require("@s/kaitun_quests")
local Movement = require("@s/kaitun_movement")
local Perf = require("@s/kaitun_perf")

local DEFAULT_AZ_CONFIG: { [string]: any } = {
	az_enabled = true,
	az_quests = true,
	az_quest_claim = true,
	az_quest_field = true,
	az_field_auto = true,
	az_polar = true,
	az_gear = true,
	az_promo = true,
	az_bee_level = true,
	az_flight = true,
	az_noclip = true,
	az_flight_always = false,
	az_performance = "Balanced",
	az_ui_refresh = 0.25,
}

local started = false

local function apply_overrides(env: any)
	if type(env) ~= "table" then
		return
	end

	local state = Config.Values
	for key, value in DEFAULT_AZ_CONFIG do
		if state[key] == nil then
			state[key] = value
		end
	end

	if type(env.KaitunConfig) == "table" then
		for key, value in env.KaitunConfig do
			if string.find(key, "az_", 1, true) == 1 or key == "az_performance" then
				state[key] = value
			end
		end
	end

	Perf.Apply(Config.Values.az_performance :: string?)
end

local function start()
	if started then
		return
	end
	started = true

	if type(getgenv) == "function" then
		apply_overrides(getgenv())
	else
		apply_overrides(nil)
	end

	task.spawn(function()
		-- Let the HUD and all listeners settle before the first action.
		task.wait(2)
		Quests.Tick()
		Progression.Tick()
	end)
end

return {
	Start = start,
	ForceTick = function()
		Quests.Tick()
		Progression.Tick()
	end,
	Status = Progression.GetStatus,
	Progression = Progression,
	Quests = Quests,
	Movement = Movement,
	Perf = Perf,
}
