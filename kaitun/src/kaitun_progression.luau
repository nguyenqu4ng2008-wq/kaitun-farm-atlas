-- Guide-driven Blue Team progression (derived from the team blue BSS roadmap).
-- Purchases use the game's own Events.ClientCall("PlayerPurchase", name), so the
-- server still validates every cost and requirement. No resource is duplicated.

local Services = require("@s/services")
local Remotes = require("@s/remotes")
local State = require("@s/state")
local Config = require("@s/core/config")
local Equipment = require("@s/features/equipment")

local RunService = Services.RunService

local PROMO_CODES = {
	"BeesBuzz123",
	"38217",
	"BopMaster",
	"Connoisseur",
	"Crawlers",
	"Nectar",
	"Roof",
	"Wax",
}

-- Ordered by the guide. Anything Robux-only or event-locked is skipped by the
-- server automatically; invalid/unaffordable attempts are rate-limited below.
local GEAR_ORDER = {
	-- Stage 1: 0 -> 25 bees
	"Scissors",
	"Port-O-Hive",
	"Yellow Belt",
	"Yellow Boots",
	"Beekeeper's Mask",
	"Propeller Hat",
	"Bubble Wand",
	-- Stage 2: 25 -> 40 bees
	"Parachute",
	"Elite Guard",
	"Porcelain Dipper",
	"Bubble Mask",
	"Cobalt Guard",
	"Crimson Guard",
	-- Stage 3: 40 -> 45 bees
	"Diamond Mask",
	"Petal Belt",
	"Petal Wand",
	"Coconut Canister",
	"Coconut Clogs",
	"Gummy Mask",
	-- Stage 4: 45 -> 50 bees / level 15
	"Supreme Saturator",
	-- Stage 5: endgame (guide order depends on daily macro hours)
	"Tide Popper",
	"Hydroponic Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"The Planter Of Plenty",
	"Coconut Belt",
}

local QUEST_NPC_PRIORITY = {
	"Mother Bear",
	"Onett",
	"Spirit Bear",
	"Science Bear",
	"Polar Bear",
	"Panda Bear",
	"Dapper Bear",
	"Black Bear",
	"Brown Bear",
	"Bucko Bee",
	"Riley Bee",
	"Honey Bee",
}

local REPEATABLE_NPCS = {
	["Brown Bear"] = true,
	["Polar Bear"] = true,
	["Black Bear"] = true,
	["Bucko Bee"] = true,
	["Riley Bee"] = true,
	["Honey Bee"] = true,
}

local PROTECTED_RESOURCES = {
	"Star Egg",
	"Diamond Egg",
	"Star Jelly",
	"Gumdrop",
	"Stinger",
	"Glitter",
	"Moon Charm",
}

local NECTAR_PRIORITY = { "Comforting", "Motivating" }

-- Blue-oriented field progression unlocked by bee count (movement/field.BEE_ZONES).
local FIELD_BY_BEES = {
	{ Bees = 35, Field = "Coconut Field" },
	{ Bees = 25, Field = "Mountain Top Field" },
	{ Bees = 15, Field = "Pine Tree Forest" },
	{ Bees = 5, Field = "Bamboo Field" },
	{ Bees = 0, Field = "Blue Flower Field" },
}

local STAGE_LABELS = {
	"Stage 1: Starter (0-25 bees)",
	"Stage 2: Mid Early (25-40 bees)",
	"Stage 3: Pre-SSA (40-45 bees)",
	"Stage 4: Early Blue (45-50 bees, lvl 15)",
	"Stage 5: Endgame Blue (lvl 15-20)",
}

local last_purchase_at = 0
local last_promo_at = 0
local last_feed_at = 0
local promo_done: { [string]: boolean } = {}
local purchase_failures: { [string]: number } = {}
local last_stage = 1

local find_next_gear: (data: any) -> string?
local get_recommended_field: (bees: number?) -> string
local count_promos: () -> number

local function safe_event(name: string, ...: any): any
	local ok, result = pcall(function(...: any): any
		return (Remotes.Event :: any)[name](...)
	end, ...)

	if not ok then
		return nil
	end
	return result
end

local function get_bee_count(): number
	local ok, count = pcall(function()
		local data = Remotes.Cache()
		return Remotes.StatTools.CountBees(data)
	end)

	if ok and type(count) == "number" then
		return count
	end
	return State.Bees or 0
end

local function get_stage(bees: number): number
	if bees >= 45 then
		return if bees >= 50 then 5 else 4
	elseif bees >= 40 then
		return 3
	elseif bees >= 25 then
		return 2
	end
	return 1
end

local function has_item(list: { string }?, name: string): boolean
	if type(list) ~= "table" then
		return false
	end
	for _, item in list do
		if item == name then
			return true
		end
	end
	return false
end

local function owns_gear(data: any, name: string): boolean
	if has_item(data.Accessories, name) or has_item(data.Collectors, name) then
		return true
	end
	-- Planters / belts / hats show up in inventory flags or the character itself.
	local character = State.Character
	if character and character:FindFirstChild(name) then
		return true
	end
	return false
end

local function get_status(): { [string]: any }
	local data = Remotes.Cache()
	local bees = get_bee_count()
	local stage = get_stage(bees)
	return {
		Bees = bees,
		Stage = stage,
		StageLabel = STAGE_LABELS[stage],
		NextGear = find_next_gear(data),
		Field = get_recommended_field(bees),
		ActiveQuests = (data and data.Quests and data.Quests.Active) or {},
		CompletedQuests = (data and data.Quests and data.Quests.Completed) or {},
		Protected = PROTECTED_RESOURCES,
		PromoRedeemed = count_promos(),
	}
end

find_next_gear = function(data: any): string?
	if type(data) ~= "table" then
		return nil
	end
	for _, name in GEAR_ORDER do
		if not owns_gear(data, name) then
			return name
		end
	end
	return nil
end

get_recommended_field = function(bees: number?): string
	local count = bees or get_bee_count()
	for _, entry in FIELD_BY_BEES do
		if count >= entry.Bees then
			return entry.Field
		end
	end
	return "Blue Flower Field"
end

count_promos = function(): number
	local count = 0
	for _, code in PROMO_CODES do
		if promo_done[code] then
			count += 1
		end
	end
	return count
end

local function redeem_promos()
	local StateConfig = Config.Values
	if StateConfig.az_promo ~= true then
		return
	end

	local now = os.clock()
	if now - last_promo_at < 2 then
		return
	end

	for _, code in PROMO_CODES do
		if not promo_done[code] then
			last_promo_at = now
			promo_done[code] = true
			safe_event("PromoCodeEvent", code)
			local console = State.Console
			if console then
				console.Log("Promo code submitted:", code)
			end
			return
		end
	end
end

local function purchase_next_gear()
	local StateConfig = Config.Values
	if StateConfig.az_gear ~= true then
		return
	end

	local now = os.clock()
	if now - last_purchase_at < 4 then
		return
	end

	local data = Remotes.Cache()
	local next_item = find_next_gear(data)
	if not next_item then
		return
	end

	local failed_at = purchase_failures[next_item]
	if failed_at and now - failed_at < 300 then
		return
	end

	last_purchase_at = now
	local ok = safe_event("PlayerPurchase", next_item)
	if ok == false then
		purchase_failures[next_item] = now
		return
	end

	-- ClientCall does not report every server-side rejection; confirm ownership
	-- before equipping, and back off on items that are not yet obtainable.
	task.delay(1.5, function()
		local fresh = Remotes.Cache()
		if owns_gear(fresh, next_item) then
			purchase_failures[next_item] = nil
			pcall(function()
				Equipment.Equip(next_item, true)
			end)
			local console = State.Console
			if console then
				console.Log("Gear owned:", next_item)
			end
		else
			purchase_failures[next_item] = os.clock()
		end
	end)
end

-- Best-effort bee leveling: only clicks basic Treat / Level Up actions in the
-- in-game Bee or Hive menu, never rare Star Treats, Star Jellies or gumdrops.
-- The server still validates every treat cost.
local function feed_bees()
	local StateConfig = Config.Values
	if StateConfig.az_bee_level ~= true then
		return
	end

	local now = os.clock()
	if now - last_feed_at < 3 then
		return
	end
	last_feed_at = now

	local gui = Services.LocalPlayer:FindFirstChild("PlayerGui")
	if not gui then
		return
	end

	local function safe_feed_text(text: string): boolean
		if string.find(text, "Star", 1, true) or string.find(text, "Gumdrop", 1, true) then
			return false
		end
		if string.find(text, "Level Up", 1, true) then
			return true
		end
		return string.find(text, "Treat", 1, true) ~= nil
	end

	local function click_feed_buttons(root: Instance)
		for _, descendant in root:GetDescendants() do
			if not descendant:IsA("TextButton") or not descendant.Visible then
				continue
			end
			local text = descendant.Text
			if type(text) == "string" and safe_feed_text(text) then
				local conns = getconnections(descendant.MouseButton1Click)
				for _, conn in conns do
					if conn.Function then
						pcall(function()
							Remotes.SecureCall(conn.Function, root)
						end)
					end
				end
				return true
			end
		end
		return false
	end

	pcall(function()
		for _, name in { "BeeMenu", "HiveMenu" } do
			local container = gui:FindFirstChild(name, true)
			if container and click_feed_buttons(container) then
				return
			end
		end
	end)
end

local function tick()
	local StateConfig = Config.Values
	if StateConfig.az_enabled ~= true then
		return
	end

	local bees = get_bee_count()
	local stage = get_stage(bees)
	if stage ~= last_stage then
		last_stage = stage
		local console = State.Console
		if console then
			console.Log(STAGE_LABELS[stage])
		end
		local notify = State.Notify
		if notify then
			notify("Kaitun A-Z", STAGE_LABELS[stage], { Type = "success" })
		end
	end

	redeem_promos()
	purchase_next_gear()
	feed_bees()
end

task.spawn(function()
	local interval = 1
	while true do
		RunService.Heartbeat:Wait()
		interval += 1
		if interval >= 30 then
			interval = 0
			tick()
		end
	end
end)

return {
	PromoCodes = PROMO_CODES,
	GearOrder = GEAR_ORDER,
	QuestNpcPriority = QUEST_NPC_PRIORITY,
	RepeatableNpcs = REPEATABLE_NPCS,
	ProtectedResources = PROTECTED_RESOURCES,
	NectarPriority = NECTAR_PRIORITY,
	StageLabels = STAGE_LABELS,
	GetBeeCount = get_bee_count,
	GetStage = get_stage,
	GetRecommendedField = get_recommended_field,
	FindNextGear = find_next_gear,
	GetStatus = get_status,
	RedeemPromos = redeem_promos,
	PurchaseNextGear = purchase_next_gear,
	Tick = tick,
}
