--[[
	Kaitun Farm - runtime diagnostics.
	Chay script nay trong executor khi da vao Beeswarm (nhan vat da spawn).
	No chi kiem tra moi truong, KHONG hook, KHONG farm, KHONG ghi file.
	Copy toan bo output trong console (hoac clipboard neu executor ho tro).
]]

local lines: { string } = {}
local failures = 0

local function add(ok: boolean, label: string, detail: string?)
	if not ok then
		failures += 1
	end
	local line = `[KaitunDiag] {if ok then "OK  " else "FAIL"} {label}{if detail and detail ~= "" then ": " .. detail else ""}`
	table.insert(lines, line)
	print(line)
end

local function section(name: string)
	local line = `[KaitunDiag] ---- {name} ----`
	table.insert(lines, line)
	print(line)
end

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Player = Players.LocalPlayer

local env: { [string]: any } = {}
if type(getgenv) == "function" then
	local ok, result = pcall(getgenv)
	if ok and type(result) == "table" then
		env = result
	end
end

local function has_env(name: string): boolean
	local value = env[name]
	if value ~= nil then
		return true
	end
	if name == "debug.getupvalue" then
		return type(debug) == "table" and type(debug.getupvalue) == "function"
	elseif name == "debug.getupvalues" then
		return type(debug) == "table" and type(debug.getupvalues) == "function"
	elseif name == "debug.setupvalue" then
		return type(debug) == "table" and type(debug.setupvalue) == "function"
	end
	return false
end

section("Moi truong")
add(game:IsLoaded(), "game:IsLoaded()")
add(Player ~= nil, "LocalPlayer", if Player then tostring(Player.Name) else "nil")
if Player then
	local character = Player.Character
	add(character ~= nil, "Player.Character")
	if character then
		add(character:FindFirstChild("Humanoid") ~= nil, "Character.Humanoid")
		add(character:FindFirstChild("HumanoidRootPart") ~= nil, "Character.HumanoidRootPart")
	end
end

section("Executor globals (bat buoc)")
for _, name in
	{
		"getconnections",
		"hookfunction",
		"newcclosure",
		"restorefunction",
		"getsenv",
		"getrenv",
		"getthreadidentity",
		"setthreadidentity",
		"loadstring",
		"getfenv",
		"setfenv",
		"debug.getupvalue",
		"debug.getupvalues",
		"debug.setupvalue",
	} do
	add(has_env(name), name)
end

section("Executor globals (tuy chon)")
for _, name in { "getgenv", "gethui", "cloneref", "setclipboard", "getgc", "checkcaller" } do
	local ok = has_env(name) or (name == "getgenv" and type(getgenv) == "function")
	add(ok, name)
end
add(type(getgenv) == "function", "getgenv() doc lap")
add(type(gethui) == "function", "gethui() doc lap")

section("PlayerGui / UI game")
local PlayerGui = Player and Player:FindFirstChild("PlayerGui")
add(PlayerGui ~= nil, "PlayerGui")
local function find_path(root: Instance?, names: { string }): (Instance?, string)
	local current = root
	for _, name in names do
		if not current then
			return nil, table.concat(names, "/")
		end
		current = current:FindFirstChild(name)
	end
	if not current then
		return nil, table.concat(names, "/")
	end
	return current, ""
end
for _, path in
	{
		{ "ScreenGui" },
		{ "ScreenGui", "NPC" },
		{ "ScreenGui", "MinigameLayer" },
		{ "Camera" },
		{ "Camera", "Controllers" },
		{ "Camera", "Controllers", "NPC" },
		{ "ShiftLockButton" },
		{ "ShiftLockButton", "MouseLockLabel" },
	} do
	local node, missing = find_path(PlayerGui, path)
	add(node ~= nil, "PlayerGui/" .. table.concat(path, "/"), if node then node.ClassName else "thieu " .. missing)
end
local dialog, _ = find_path(PlayerGui, { "ScreenGui", "NPC" })
if dialog then
	add(dialog:FindFirstChild("ButtonOverlay") ~= nil, "NPC.ButtonOverlay")
	local overlay = dialog:FindFirstChild("ButtonOverlay")
	if overlay then
		add(overlay:FindFirstChild("MouseButton1Click") ~= nil, "NPC.ButtonOverlay.MouseButton1Click")
	end
	add(dialog:FindFirstChild("OptionFrame") ~= nil, "NPC.OptionFrame")
end

section("ReplicatedStorage modules")
local required_modules = {
	"Events",
	"ClientStatCache",
	"StatTools",
	"LocalPlanters",
	"ClientMonsterTools",
	"CameraTools",
	"Quests",
	"LocalFlyingEntity",
	"ClickManager",
}
for _, name in required_modules do
	local inst = ReplicatedStorage:FindFirstChild(name)
	add(inst ~= nil, "ReplicatedStorage." .. name, if inst then inst.ClassName else "khong tim thay")
end

section("Events / connection [1]")
local Events = ReplicatedStorage:FindFirstChild("Events")
local event_names = {
	"CollectibleEvent",
	"LocalFX",
	"ServerMonsterEvent",
	"ReceiveAlert",
	"StationEvent",
	"PoppablePlant_Spawn",
	"PoppablePlant_Update",
	"PoppablePlant_Remove",
	"DupedTokenCreate",
	"DupedTokenDestroy",
	"DupedTokenCharge",
	"DupedTokenUncharge",
}
local function conn_count(instance: Instance?): (number?, string)
	if not instance then
		return nil, "khong co event"
	end
	if type(getconnections) ~= "function" then
		return nil, "khong co getconnections"
	end
	local ok, result = pcall(function()
		return (getconnections :: any)(instance)
	end)
	if not ok then
		return nil, tostring(result)
	end
	if type(result) ~= "table" then
		return nil, "ket qua khong phai table"
	end
	return #result, ""
end
for _, name in event_names do
	local event = if Events then Events:FindFirstChild(name) else nil
	local count, err = conn_count(event)
	add(count ~= nil and count > 0, "Events." .. name, if count then `{count} connection(s)` else err)
end
if dialog then
	local overlay = dialog:FindFirstChild("ButtonOverlay")
	local signal = if overlay then overlay:FindFirstChild("MouseButton1Click") else nil
	local count, err = conn_count(signal)
	add(count ~= nil and count > 0, "NPC.ButtonOverlay.MouseButton1Click", if count then `{count} connection(s)` else err)
end

section("Upvalue ma Atlas doc khi khoi dong")
local okLp, lp = pcall(require, ReplicatedStorage:FindFirstChild("LocalPlanters"))
if okLp and type(lp) == "table" then
	local okUp, up = pcall(function()
		return debug.getupvalue(lp.CheckForNearbyHarvestablePlanters, 1)
	end)
	add(okUp and type(up) == "table", "LocalPlanters.CheckForNearbyHarvestablePlanters upvalue 1", `kieu={type(up)}`)
else
	add(false, "require LocalPlanters", tostring(lp))
end
local okCsc, csc = pcall(require, ReplicatedStorage:FindFirstChild("ClientStatCache"))
if okCsc and type(csc) == "table" then
	local okUp, up = pcall(function()
		return debug.getupvalue(csc.Get, 1)
	end)
	add(okUp and type(up) == "table", "ClientStatCache.Get upvalue 1", `kieu={type(up)}`)
else
	add(false, "require ClientStatCache", tostring(csc))
end
local okEvents, eventsModule = pcall(require, Events)
if okEvents and type(eventsModule) == "table" then
	add(type(eventsModule.ClientCall) == "function", "Events.ClientCall")
else
	add(false, "require Events", tostring(eventsModule))
end

section("Ket luan")
local summary = if failures == 0
	then "[KaitunDiag] TAT CA OK - moi truong co ve du dieu kien de chay kaitun_farm.lua"
	else `[KaitunDiag] CO {failures} MUC FAIL - cac dong FAIL o tren la nguyen nhan script khong chay duoc`
table.insert(lines, summary)
print(summary)

pcall(function()
	StarterGui:SetCore("SendNotification", {
		Title = "Kaitun Diag",
		Text = if failures == 0 then "Tat ca OK - xem console" else `Co {failures} loi - xem console`,
		Duration = 10,
	})
end)

if type(setclipboard) == "function" then
	pcall(setclipboard, table.concat(lines, "\n"))
	print("[KaitunDiag] Da copy ket qua vao clipboard.")
end
