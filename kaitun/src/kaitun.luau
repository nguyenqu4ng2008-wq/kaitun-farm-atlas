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

-- Robust boot helpers: report failures through warn + CoreGui notification even
-- before the custom HUD / State.Notify exist.
local function external_notify(title: string, text: string, duration: number?)
	pcall(function()
		local StarterGui = game:GetService("StarterGui")
		StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = tostring(text),
			Duration = duration or 12,
		})
	end)
end

local function boot_fail(stage: string, message: any)
	local text = tostring(message)
	if #text > 900 then
		text = string.sub(text, 1, 900) .. "..."
	end
	warn(`[KaitunFarm] {stage}: {text}`)
	external_notify(`Kaitun Farm: {stage}`, text, 15)
end

local function wait_while(predicate: () -> boolean, timeout: number): boolean
	local deadline = os.clock() + timeout
	while predicate() do
		if os.clock() >= deadline then
			return false
		end
		task.wait()
	end
	return true
end

local Players = game:GetService("Players")
local loadingPlayer = Players.LocalPlayer
while not loadingPlayer do
	task.wait()
	loadingPlayer = Players.LocalPlayer
end
local loadingPlayerGui = (loadingPlayer :: any).PlayerGui
while not loadingPlayerGui do
	task.wait()
	loadingPlayerGui = (loadingPlayer :: any).PlayerGui
end

wait_while(function()
	local gui = loadingPlayerGui:FindFirstChild("LoadingScreenGui")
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

-- Check executor capabilities before requiring any Atlas module (some modules
-- call getconnections/hookfunction/getsenv while loading). Missing functions
-- used to throw a cryptic error before any message was shown.
local capability_checks: { { string } } = {
	{ "getconnections", if type(getconnections) == "function" then "ok" else "missing" },
	{ "hookfunction", if type(hookfunction) == "function" then "ok" else "missing" },
	{ "newcclosure", if type(newcclosure) == "function" then "ok" else "missing" },
	{ "restorefunction", if type(restorefunction) == "function" then "ok" else "missing" },
	{ "getsenv", if type(getsenv) == "function" then "ok" else "missing" },
	{ "getrenv", if type(getrenv) == "function" then "ok" else "missing" },
	{ "getthreadidentity", if type(getthreadidentity) == "function" then "ok" else "missing" },
	{ "setthreadidentity", if type(setthreadidentity) == "function" then "ok" else "missing" },
	{ "loadstring", if type(loadstring) == "function" then "ok" else "missing" },
	{ "getfenv", if type(getfenv) == "function" then "ok" else "missing" },
	{ "setfenv", if type(setfenv) == "function" then "ok" else "missing" },
	{ "debug.getupvalue", if type(debug.getupvalue) == "function" then "ok" else "missing" },
	{ "debug.getupvalues", if type(debug.getupvalues) == "function" then "ok" else "missing" },
	{ "debug.setupvalue", if type(debug.setupvalue) == "function" then "ok" else "missing" },
}

do
	local missing: { string } = {}
	for _, check in capability_checks do
		if check[2] ~= "ok" then
			table.insert(missing, check[1])
		end
	end
	if #missing > 0 then
		boot_fail(
			"Executor không được hỗ trợ",
			`Thiếu hàm: {table.concat(missing, ", ")}. Hãy dùng executor PC hỗ trợ đầy đủ các hàm này.`
		)
		return
	end
end

-- The Atlas modules index these PlayerGui paths at require time. Wait for them
-- so running a bit early does not produce a nil-index error.
local function wait_gui_path(root: Instance, names: { string }, timeout: number): (boolean, string)
	local current: Instance? = root
	local deadline = os.clock() + timeout
	local missing: { string } = {}

	for _, name in names do
		if not current then
			break
		end

		local child = current:FindFirstChild(name)
		if not child then
			local remaining = deadline - os.clock()
			if remaining > 0 then
				local parent = current
				local ok, found = pcall(function()
					return parent:WaitForChild(name, remaining)
				end)
				if ok and typeof(found) == "Instance" then
					child = found
				end
			end
		end

		if not child then
			table.insert(missing, name)
			break
		end
		current = child
	end

	return current ~= nil, table.concat(missing, "/")
end

do
	local playerGui = loadingPlayer:WaitForChild("PlayerGui", 10)
	if not playerGui then
		boot_fail("Chưa sẵn sàng", "Không tìm thấy PlayerGui. Hãy chạy script sau khi đã vào game.")
		return
	end

	local required_paths: { { string } } = {
		{ "ScreenGui" },
		{ "ScreenGui", "NPC" },
		{ "ScreenGui", "MinigameLayer" },
		{ "Camera" },
		{ "Camera", "Controllers" },
		{ "Camera", "Controllers", "NPC" },
	}
	local failed_path = ""
	for _, path in required_paths do
		local ok, missing = wait_gui_path(playerGui, path, 25)
		if not ok then
			failed_path = table.concat(path, "/") .. (if missing ~= "" then ` (thiếu {missing})` else "")
			break
		end
	end
	if failed_path ~= "" then
		boot_fail(
			"Game UI chưa sẵn sàng",
			`Không tìm thấy PlayerGui/{failed_path}. Hãy chạy khi đã vào trong game và nhân vật đã spawn.`
		)
		return
	end
end

local boot_result = table.pack(xpcall(function()
	if not require("@s/checks/executor_support")() then
		boot_fail("Executor không được hỗ trợ", "Executor không vượt qua kiểm tra tương thích của Atlas BSS.")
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
		local env: any = getgenv()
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
			warn(`[KaitunFarm] Skipped {name}: {err}`)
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
			warn(`[KaitunFarm] Could not enable {name}: {toggle}`)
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

	local AZ = require("@s/kaitun_az")
	AZ.Start()

	_G.KaitunFarmRunning = true
	_G.KaitunFarm = {
		Version = "2.0.0",
		Config = Config,
		State = State,
		UI = UI,
		AZ = AZ,
	}

	local start_notify = State.Notify
	if start_notify then
		start_notify(
			"Kaitun A-Z",
			`Autopilot started | Field: {tostring(StateConfig.field)} | Toggle features in the HUD or _G.KaitunFarm.AZ`,
			{ Type = "success" }
		)
	end
end, function(err)
	return debug.traceback(tostring(err), 2)
end))

if not boot_result[1] then
	_G.KaitunFarmRunning = nil
	boot_fail("Lỗi khởi động", boot_result[2])
end
