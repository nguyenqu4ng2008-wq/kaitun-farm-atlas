-- Full A-Z quest driver: auto accepts, progresses and turns in NPC quests and
-- selects the matching farming field. Uses the game's own NPC dialog + events.

local Services = require("@s/services")
local State = require("@s/state")
local Config = require("@s/core/config")
local Remotes = require("@s/remotes")
local QuestsFeature = require("@s/features/quests")
local FieldTools = require("@s/movement/field")
local MenuTask = require("@s/tasks/main/2.menus")
local Progression = require("@s/kaitun_progression")
local Movement = require("@s/kaitun_movement")

local Player = Services.LocalPlayer
local RunService = Services.RunService
local Dialog = MenuTask.Dialog
local DoDialog = MenuTask.DoDialog

local busy = false
local last_action_at = 0
local last_field_choice: string? = nil
local ActionLog: { string } = {}

local function push_log(text: string)
	table.insert(ActionLog, 1, text)
	while #ActionLog > 8 do
		table.remove(ActionLog)
	end
	local console = State.Console
	if console then
		console.Log(text)
	end
end

local function is_quest_complete(quest_name: string): boolean
	local data = Remotes.Cache()
	if not data or not data.Quests then
		return false
	end
	for _, active in data.Quests.Active do
		if active.Name == quest_name then
			local quest = Remotes.QuestData[quest_name]
			if not quest then
				return false
			end
			local ok, progress = pcall(function()
				return Remotes.QuestProgress(quest.Tasks, data, active.StartValues, quest_name)
			end)
			if not ok or type(progress) ~= "table" then
				return false
			end
			for _, entry in progress do
				if type(entry) == "table" and (entry[1] or 0) < 1 then
					return false
				end
			end
			return true
		end
	end
	return false
end

local function is_active(quest_name: string): boolean
	local data = Remotes.Cache()
	if not data or not data.Quests then
		return false
	end
	for _, active in data.Quests.Active do
		if active.Name == quest_name then
			return true
		end
	end
	return false
end

local function is_completed(quest_name: string): boolean
	local data = Remotes.Cache()
	if not data or not data.Quests or type(data.Quests.Completed) ~= "table" then
		return false
	end
	return table.find(data.Quests.Completed, quest_name) ~= nil
end

local function npc_eligible_quest(npc: string): (string?, string?)
	local data = Remotes.Cache()
	if type(data) ~= "table" then
		return nil, nil
	end

	-- 1. Turn in an active quest for this NPC (done first so the chain advances).
	for _, active in data.Quests.Active do
		local quest = Remotes.QuestData[active.Name]
		if quest and quest.NPC == npc and is_quest_complete(active.Name) then
			return "turnin", active.Name
		end
	end

	-- 2. Accept the next available quest from this NPC.
	local StateConfig = Config.Values
	for name, quest in Remotes.QuestData do
		if
			quest.NPC == npc
			and not quest.Hidden
			and (StateConfig.az_xmas == true or quest.Theme ~= "Xmas")
			and not is_active(name)
			and (quest.Repeatable or not is_completed(name))
		then
			local ok, passes = pcall(function()
				if type(quest.Requirements) == "table" and #quest.Requirements > 0 then
					return Remotes.StatTools.CheckReqs(data, quest.Requirements :: any)
				end
				return true
			end)
			if ok and passes then
				return "accept", name
			end
		end
	end

	return nil, nil
end

local function next_action(): (string?, string?, string?)
	local StateConfig = Config.Values
	local priority: { string } = if type(StateConfig.az_npc_priority) == "table"
		then (StateConfig.az_npc_priority :: any)
		else Progression.QuestNpcPriority

	for _, npc in priority do
		local action, quest = npc_eligible_quest(npc)
		if action then
			return npc, quest, action
		end
	end

	-- Polar Bear repeatable quests stay active on the macro for Polar Power.
	if StateConfig.az_polar == true then
		for _, active in Remotes.Cache().Quests.Active do
			local quest = Remotes.QuestData[active.Name]
			if quest and quest.NPC == "Polar Bear" and is_quest_complete(active.Name) then
				return "Polar Bear", active.Name, "turnin"
			end
		end
	end

	return nil, nil, nil
end

local function get_npc_instance(npc: string): Instance?
	local npcs = workspace:FindFirstChild("NPCs")
	local model = if npcs then npcs:FindFirstChild(npc) else nil
	if not model then
		local data = (Remotes.NPCData :: any)[npc]
		if data then
			model = data.Model
		end
	end
	return model
end

local function get_npc_position(model: Instance): Vector3?
	if model:IsA("Model") then
		local pivot_ok, pivot = pcall(function()
			return model:GetPivot().Position
		end)
		if pivot_ok and typeof(pivot) == "Vector3" then
			return pivot + Vector3.new(0, 4, 0)
		end
		if model.PrimaryPart then
			return model.PrimaryPart.Position + Vector3.new(0, 4, 0)
		end
	elseif model:IsA("BasePart") then
		return model.Position + Vector3.new(0, 4, 0)
	end
	return nil
end

local function travel_and_talk(npc: string): boolean
	local model = get_npc_instance(npc)
	if not model then
		return false
	end

	local target = get_npc_position(model)
	if not target then
		return false
	end

	local moved = Movement.FlyTo(target)
	if not moved then
		local ok, walked = pcall(function()
			return require("@s/movement").Move(target, npc)
		end)
		if not ok or walked ~= true then
			return false
		end
	end

	if Dialog.Visible then
		return false
	end

	local opened = pcall(function()
		Remotes.Button("NPCs", nil, Player, model)
	end)
	if not opened then
		return false
	end

	local deadline = os.clock() + 3
	while not Dialog.Visible and os.clock() < deadline do
		RunService.Heartbeat:Wait()
	end

	if not Dialog.Visible then
		return false
	end

	local ok = DoDialog()
	if not ok then
		return false
	end

	-- Give the server a moment to register GiveQuest / CompleteQuest.
	task.wait(0.4)
	return true
end

local function run_action(npc: string, quest: string?, action: string?)
	if busy then
		return
	end
	busy = true
	local previous_autofarm = Config.State.autofarm
	Config.State.autofarm = false

	local console = State.Console
	if console then
		console.Status(nil, if action == "turnin" then `Turning in {quest}` else `Getting quest from {npc}`)
	end

	local ok, err = pcall(function()
		return travel_and_talk(npc)
	end)
	local succeeded = ok and err == true

	if succeeded then
		push_log(`{if action == "turnin" then "Turned in" else "Accepted"} {quest or npc} ({npc})`)
	else
		push_log(`Could not reach {npc}: {tostring(if ok then "dialog failed" else err)}`)
	end

	Movement.Stop()
	Config.State.autofarm = previous_autofarm
	busy = false
end

local function choose_quest_field(): string?
	local StateConfig = Config.Values
	if StateConfig.az_quest_field ~= true then
		return nil
	end

	QuestsFeature.Refresh()
	local list = QuestsFeature.State.List
	local best: string? = nil
	for _, entry in list do
		if entry.Field and FieldTools.FieldNames[entry.Field] then
			best = entry.Field
			break
		end
	end

	if best and best ~= last_field_choice then
		last_field_choice = best
		push_log(`Quest field -> {best}`)
	end

	return best
end

local function tick()
	local StateConfig = Config.Values
	if StateConfig.az_enabled ~= true then
		return
	end

	-- Field auto-selection runs continuously (cheap, no travel).
	if StateConfig.az_field_auto == true then
		local quest_field = choose_quest_field()
		Config.State.field = if quest_field then quest_field else Progression.GetRecommendedField()
	end

	if StateConfig.az_quests ~= true or StateConfig.az_quest_claim ~= true then
		return
	end

	local now = os.clock()
	if now - last_action_at < 6 then
		return
	end
	if busy or Dialog.Visible or State.Humanoid.Health <= 0 then
		return
	end

	local npc, quest, action = next_action()
	if not npc then
		return
	end

	last_action_at = now
	task.spawn(run_action, npc, quest, action)
end

task.spawn(function()
	local count = 0
	while true do
		RunService.Heartbeat:Wait()
		count += 1
		if count >= 45 then
			count = 0
			local ok, err = pcall(tick)
			if not ok then
				local console = State.Console
				if console then
					console.Warn("Quest tick:", tostring(err))
				end
			end
		end
	end
end)

return {
	Tick = tick,
	NextAction = next_action,
	ChooseQuestField = choose_quest_field,
	RunAction = run_action,
	IsBusy = function(): boolean
		return busy
	end,
	Log = ActionLog,
}
