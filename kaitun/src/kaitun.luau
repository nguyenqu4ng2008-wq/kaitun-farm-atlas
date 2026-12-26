--[[
	Kaitun Farm - standalone AFK farming script built from the Atlas BSS source.
	Copyright (C) 2026 Chris12089 (Atlas BSS) and Kaitun Farm modifications.
	SPDX-License-Identifier: AGPL-3.0-only
	Licensed strictly under GNU AGPL version 3 (no later version).
	Provided without warranty; see LICENSE.

	Runtime overrides (optional), set before executing:
		getgenv().KaitunConfig = { field = "Coconut Field", smiley = true, ... }
]]

while not game:IsLoaded() do
	task.wait()
end

local Services = require("@s/services")
local Player = Services.LocalPlayer
local PlayerGui = (Player :: any).PlayerGui

Services.WaitWhile(function()
	local gui = PlayerGui:FindFirstChild("LoadingScreenGui")
	local message = if gui then gui:FindFirstChild("LoadingMessage") else nil
	return not message or message:IsA("GuiObject") and message.Visible
end, 10)

local previous = _G.KaitunFarm
if
	_G.KaitunFarmRunning
	and type(previous) == "table"
	and previous.UI
	and previous.UI.Gui
	and previous.UI.Gui.Parent
then
	return
end
_G.KaitunFarmRunning = nil

if not require("@s/checks/executor_support")() then
	return
end

-- Loads field zones and helpers (needed by the config schema and farm tasks).
require("@s/movement/field").Load()

local Config = require("@s/core/config")

-- Same default generation as Atlas BSS, minus UI-only Config-tab schema (10.config)
-- so the script never touches the executor filesystem at startup.
Config.GenerateDefaults({
	require("@s/ui_schema/1.home"),
	require("@s/ui_schema/2.farming"),
	require("@s/ui_schema/3.combat"),
	require("@s/ui_schema/4.quests"),
	require("@s/ui_schema/5.planters"),
	require("@s/ui_schema/6.toys"),
	require("@s/ui_schema/7.rbc"),
	require("@s/ui_schema/8.webhook"),
	require("@s/ui_schema/9.settings"),
})
Config.GenerateDefaults({
	require("@s/ui_modals/schema/duped_tokens"),
	require("@s/ui_modals/schema/memory_match"),
	require("@s/ui_modals/schema/materials"),
	require("@s/ui_modals/schema/stickers"),
	require("@s/ui_modals/schema/smiley"),
})

local State = require("@s/state")
local StateConfig = Config.State

-- Kaitun-ready farm preset. These keys match Atlas BSS farming config IDs.
local DEFAULT_FARM_CONFIG: { [string]: any } = {
	field = "Dandelion Field",
	autofarm = true,

	smiley = true,
	gummy_star = true,
	petals = true,
	clouds = true,
	scorching = true,
	precise = true,
	precise_mark = true,
	pop_star = true,

	combo = true,
	combo_amount = 100,
	coconuts = true,
	showers = true,

	convert_honey = true,
	convert_honey_at = 100,
	convert_wait = false,
	convert_precise_stand = true,
	convert_precise_stand_at = 75,
	convert_instant = false,
	convert_field = false,
	convert_reset = false,
	convert_balloon = false,
}

-- Optional user overrides via getgenv().KaitunConfig.
local overrides: { [string]: any } = {}
for key, value in DEFAULT_FARM_CONFIG do
	overrides[key] = value
end
if type(getgenv) == "function" then
	local env = getgenv()
	if type(env) == "table" and type(env.KaitunConfig) == "table" then
		for key, value in env.KaitunConfig do
			overrides[key] = value
		end
	end
end
for key, value in overrides do
	(StateConfig :: any)[key] = value
end

-- Minimal HUD + console/notify stubs (State.Console / State.Notify).
local UI = require("@s/kaitun_ui")()

local function any_enabled(...: any): boolean
	for i = 1, select("#", ...) do
		if select(i, ...) then
			return true
		end
	end
	return false
end

local function safe_call(name: string, fn: (...any) -> (), ...: any)
	local ok, err = pcall(fn, ...)
	if not ok then
		local notify = State.Notify
		if notify then
			notify("Kaitun Farm", `Skipped {name}: {tostring(err)}`, { Type = "warning", Persistent = true })
		end
	end
end

-- Claim a free hive before the farm loop starts.
local ClaimHive = require("@s/checks/hive")
ClaimHive()

-- Core Atlas listeners (item expiry, monsters, particles, tokens, etc.).
require("@s/listeners/hooks")

-- Wire the remaining listeners that the original UI config actions would toggle.
-- Safe listeners are loaded directly; hook-based ones are installed lazily/retried
-- below so an executor without a ready connection cannot abort startup.
local CloudsToggle = require("@s/listeners/events/clouds")
local FlowersToggle = require("@s/listeners/events/flowers")
local SproutsToggle = require("@s/listeners/events/sprouts")
local PassivesToggle = require("@s/listeners/events/passives")
local BalloonsToggle = require("@s/listeners/events/balloons")
local FaceToggle = require("@s/features/face")

if StateConfig.clouds == true then
	safe_call("clouds listener", CloudsToggle, true)
end

if any_enabled(StateConfig.leaves, StateConfig.ant, StateConfig.quest_ants) then
	safe_call("flowers listener", FlowersToggle, true)
end

safe_call("sprouts listener", SproutsToggle)

if any_enabled(StateConfig.scorching, StateConfig.xflame) then
	safe_call("passives listener", PassivesToggle, true)
end

if any_enabled(StateConfig.balloons, StateConfig.face_balloons, StateConfig.face_gballoons) then
	safe_call("balloons listener", BalloonsToggle, true)
end

if
	any_enabled(
		StateConfig.face_balloons,
		StateConfig.face_gballoons,
		StateConfig.face_bubbles,
		StateConfig.face_gbubbles,
		StateConfig.face_blooms,
		StateConfig.face_center,
		StateConfig.face_direction,
		StateConfig.face_fires
	)
then
	safe_call("face task", FaceToggle, true)
end

local function install_optional_listener(name: string, loader: () -> any, enabled: boolean)
	if not enabled then
		return
	end

	local attempts = 0
	local function attempt()
		attempts += 1

		local ok, toggle = pcall(loader)
		if ok and type(toggle) == "function" then
			local toggled, err = pcall(toggle, true)
			if toggled then
				return
			end
			toggle = err
		end

		if attempts < 20 then
			task.delay(1, attempt)
			return
		end

		local notify = State.Notify
		if notify then
			notify(
				"Kaitun Farm",
				`Could not enable {name}: {tostring(toggle)}`,
				{ Type = "warning", Persistent = true }
			)
		end
	end

	attempt()
end

-- These modules read live event connections at require time, so only load them
-- when their config options are enabled and retry for up to ~20 seconds.
install_optional_listener(
	"marks listener",
	function()
		return require("@s/listeners/functions/marks")
	end,
	any_enabled(
		StateConfig.marks,
		StateConfig.precise_mark,
		StateConfig.precise,
		StateConfig.smiley_marks
	)
)

install_optional_listener(
	"blooms listener",
	function()
		return require("@s/listeners/functions/blooms")
	end,
	any_enabled(StateConfig.blooms, StateConfig.face_blooms)
)

install_optional_listener(
	"duped token listener",
	function()
		return require("@s/listeners/functions/duped")
	end,
	any_enabled(StateConfig.duped_tokens, StateConfig.quest_duped_tokens)
)

-- Registers the autofarm -> autodig hook and farm-only task set, then starts
-- the Heartbeat farming loop.
require("@s/kaitun_setup")

-- Sprout planting reads its batch amount through an Atlas config action, which
-- is normally triggered by the UI textbox; replay it once for overridden values.
local sprouts_amount = (StateConfig :: any).sprouts_amount
if type(sprouts_amount) == "number" then
	Config.RunAction("sprouts_amount", sprouts_amount, nil)
end

require("@s/tasks").Start()

_G.KaitunFarmRunning = true
_G.KaitunFarm = {
	Version = "1.0.0",
	Config = Config,
	State = State,
	UI = UI,
}

local start_notify = State.Notify
if start_notify then
	start_notify(
		"Kaitun Farm",
		`Started | Field: {tostring(StateConfig.field)} | Pause with the HUD button or _G.KaitunFarm.Config.State.autofarm = false`,
		{ Type = "success" }
	)
end
