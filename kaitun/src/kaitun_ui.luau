-- Polished tabbed HUD, console and notifications for Kaitun A-Z.
-- Derived from the Atlas BSS UI interfaces (AGPL-3.0-only).

local Services = require("@s/services")
local State = require("@s/state")
local Config = require("@s/core/config")
local Progression = require("@s/kaitun_progression")
local Quests = require("@s/kaitun_quests")
local Movement = require("@s/kaitun_movement")
local Perf = require("@s/kaitun_perf")

local raw_print = print
local raw_warn = warn

local THEME = {
	Background = Color3.fromRGB(12, 17, 28),
	Panel = Color3.fromRGB(20, 28, 44),
	Card = Color3.fromRGB(28, 39, 60),
	Hover = Color3.fromRGB(38, 53, 80),
	Stroke = Color3.fromRGB(55, 74, 106),
	Accent = Color3.fromRGB(62, 165, 255),
	Accent2 = Color3.fromRGB(88, 220, 190),
	AccentOff = Color3.fromRGB(240, 181, 72),
	Text = Color3.fromRGB(238, 245, 255),
	Muted = Color3.fromRGB(146, 166, 196),
	Error = Color3.fromRGB(244, 96, 106),
	Warning = Color3.fromRGB(246, 194, 76),
	Success = Color3.fromRGB(86, 214, 148),
}

local function join_args(...: any): string
	local parts = {}
	for i = 1, select("#", ...) do
		parts[i] = tostring(select(i, ...))
	end
	return table.concat(parts, " ")
end

local function accent_for(kind: string?): Color3
	if kind == "error" then
		return THEME.Error
	elseif kind == "warning" then
		return THEME.Warning
	elseif kind == "success" then
		return THEME.Success
	end
	return THEME.Accent
end

local function make(class: string, props: { [string]: any }?): any
	local instance: any = Instance.new(class)
	if props then
		for key, value in props do
			instance[key] = value
		end
	end
	return instance
end

local function corner(parent: Instance, radius: number)
	make("UICorner", { CornerRadius = UDim.new(0, radius), Parent = parent })
end

local function stroke(parent: Instance, color: Color3, thickness: number?, transparency: number?)
	make("UIStroke", {
		Color = color,
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		Parent = parent,
	})
end

local function label(parent: Instance, text: string, size: UDim2, position: UDim2, props: { [string]: any }?): TextLabel
	local properties: { [string]: any } = {
		Name = "Label",
		BackgroundTransparency = 1,
		Position = position,
		Size = size,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextColor3 = THEME.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = text,
		Parent = parent,
	}
	if props then
		for key, value in props do
			properties[key] = value
		end
	end
	return make("TextLabel", properties)
end

local function set_button_color(btn: TextButton, color: Color3)
	btn.BackgroundColor3 = color
	btn:SetAttribute("BaseColor", color)
end

local function button(
	parent: Instance,
	text: string,
	size: UDim2,
	position: UDim2,
	callback: () -> (),
	bg: Color3?,
	text_color: Color3?
): TextButton
	local btn = make("TextButton", {
		Name = text,
		BackgroundTransparency = 0,
		BackgroundColor3 = bg or THEME.Card,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Position = position,
		Size = size,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = text_color or THEME.Text,
		Text = text,
		Parent = parent,
	})
	set_button_color(btn, bg or THEME.Card)
	corner(btn, 8)
	stroke(btn, THEME.Stroke, 1, 0.35)
	btn.MouseEnter:Connect(function()
		btn.BackgroundColor3 = THEME.Hover
	end)
	btn.MouseLeave:Connect(function()
		btn.BackgroundColor3 = (btn:GetAttribute("BaseColor") :: Color3?) or THEME.Card
	end)
	btn.Activated:Connect(callback)
	return btn
end

return function()
	local player = Services.LocalPlayer

	local parent: Instance? = nil
	if type(gethui) == "function" then
		local ok, result = pcall(gethui)
		if ok and typeof(result) == "Instance" then
			parent = result
		end
	end
	if not parent then
		local ok, result = pcall(function()
			return Services.CoreGui
		end)
		if ok and typeof(result) == "Instance" then
			parent = result
		end
	end
	local target = parent or player:WaitForChild("PlayerGui")

	local old = target:FindFirstChild("KaitunFarmHud")
	if old then
		old:Destroy()
	end

	local gui = make("ScreenGui", {
		Name = "KaitunFarmHud",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 1000,
		Parent = target,
	})

	-- Main window
	local window = make("Frame", {
		Name = "Window",
		Position = UDim2.fromOffset(18, 18),
		Size = UDim2.fromOffset(390, 468),
		BackgroundColor3 = THEME.Background,
		BackgroundTransparency = 0.04,
		BorderSizePixel = 0,
		Active = true,
		Draggable = false,
		Parent = gui,
	})
	corner(window, 14)
	stroke(window, THEME.Stroke, 1.4, 0.15)

	local top_glow = make("Frame", {
		Name = "TopGlow",
		BackgroundColor3 = THEME.Accent,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 3),
		Parent = window,
	})
	corner(top_glow, 2)

	-- Header
	local header = make("Frame", {
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 56),
		Parent = window,
	})

	local badge = make("Frame", {
		Name = "Badge",
		Position = UDim2.fromOffset(14, 12),
		Size = UDim2.fromOffset(34, 34),
		BackgroundColor3 = THEME.Accent,
		BorderSizePixel = 0,
		Parent = header,
	})
	corner(badge, 10)
	label(badge, "K", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0), {
		Font = Enum.Font.GothamBlack,
		TextSize = 20,
		TextColor3 = THEME.Background,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
	})

	label(header, "KAITUN A-Z", UDim2.fromOffset(160, 20), UDim2.fromOffset(58, 11), {
		Font = Enum.Font.GothamBold,
		TextSize = 15,
	})
	label(header, "Blue Team Full Autopilot", UDim2.fromOffset(210, 16), UDim2.fromOffset(58, 31), {
		TextSize = 10,
		TextColor3 = THEME.Muted,
	})

	local status_pill = make("Frame", {
		Name = "StatusPill",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -76, 0, 16),
		Size = UDim2.fromOffset(60, 24),
		BackgroundColor3 = THEME.Card,
		BorderSizePixel = 0,
		Parent = header,
	})
	corner(status_pill, 12)
	local status_dot = make("Frame", {
		Name = "Dot",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromOffset(8, 0),
		Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = THEME.Success,
		BorderSizePixel = 0,
		Parent = status_pill,
	})
	corner(status_dot, 4)
	local status_text = label(status_pill, "LIVE", UDim2.new(1, -22, 1, 0), UDim2.fromOffset(18, 0), {
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = THEME.Success,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
	})

	local body: Frame
	local _collapse_btn = button(header, "-", UDim2.fromOffset(28, 28), UDim2.new(1, -36, 0, 14), function()
		window.Size = if window.Size.Y.Offset > 100 then UDim2.fromOffset(390, 56) else UDim2.fromOffset(390, 468)
		body.Visible = window.Size.Y.Offset > 100
	end, THEME.Card, THEME.Muted)

	-- Drag by header
	do
		local dragging = false
		local drag_start: Vector3? = nil
		local start_pos: UDim2? = nil
		local UserInputService = Services.UserInputService

		header.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			then
				dragging = true
				drag_start = input.Position
				start_pos = window.Position
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						dragging = false
					end
				end)
			end
		end)

		UserInputService.InputChanged:Connect(function(input)
			if
				dragging
				and start_pos
				and drag_start
				and (
					input.UserInputType == Enum.UserInputType.MouseMovement
					or input.UserInputType == Enum.UserInputType.Touch
				)
			then
				local delta = input.Position - drag_start
				window.Position = UDim2.new(
					start_pos.X.Scale,
					start_pos.X.Offset + delta.X,
					start_pos.Y.Scale,
					start_pos.Y.Offset + delta.Y
				)
			end
		end)
	end

	body = make("Frame", {
		Name = "Body",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 56),
		Size = UDim2.new(1, 0, 1, -56),
		Parent = window,
	})

	-- Tabs
	local tab_names = { "Home", "Quests", "Blue A-Z", "Move", "Perf", "Logs" }
	local tab_buttons: { [string]: TextButton } = {}
	local tab_frames: { [string]: Frame } = {}
	local tab_bar = make("Frame", {
		Name = "TabBar",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(12, 8),
		Size = UDim2.new(1, -24, 0, 30),
		Parent = body,
	})
	local _tab_layout = make("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 5),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = tab_bar,
	})

	local active_tab = "Home"
	local function select_tab(name: string)
		active_tab = name
		for tab_name, btn in tab_buttons do
			local selected = tab_name == name
			set_button_color(btn, if selected then THEME.Accent else THEME.Panel)
			btn.TextColor3 = if selected then THEME.Background else THEME.Muted
		end
		for tab_name, frame in tab_frames do
			frame.Visible = tab_name == name
		end
	end

	for index, name in tab_names do
		local btn = make("TextButton", {
			Name = name,
			BackgroundColor3 = THEME.Panel,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextColor3 = THEME.Muted,
			Text = name,
			LayoutOrder = index,
			Size = UDim2.new(0, 56, 0, 28),
			Parent = tab_bar,
		})
		corner(btn, 8)
		btn.Activated:Connect(function()
			select_tab(name)
		end)
		tab_buttons[name] = btn

		local page = make("ScrollingFrame", {
			Name = name .. "Page",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Position = UDim2.fromOffset(12, 46),
			Size = UDim2.new(1, -24, 1, -58),
			ScrollBarThickness = 4,
			ScrollBarImageColor3 = THEME.Stroke,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(),
			Visible = name == active_tab,
			Parent = body,
		})
		make("UIListLayout", {
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = page,
		})
		tab_frames[name] = page
	end
	select_tab(active_tab)

	local function card(parent: Instance, title: string, height: number): Frame
		local frame = make("Frame", {
			Name = title,
			BackgroundColor3 = THEME.Panel,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, height),
			Parent = parent,
		})
		corner(frame, 10)
		stroke(frame, THEME.Stroke, 1, 0.45)
		label(frame, title, UDim2.new(1, -20, 0, 18), UDim2.fromOffset(12, 9), {
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextColor3 = THEME.Accent2,
		})
		return frame
	end

	local function toggle_row(
		parent: Instance,
		text: string,
		key: string,
		on_change: ((boolean) -> ())?,
		layout_order: number?
	): Frame
		local row = make("Frame", {
			Name = key,
			BackgroundColor3 = THEME.Card,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 36),
			LayoutOrder = layout_order or 0,
			Parent = parent,
		})
		corner(row, 8)
		label(row, text, UDim2.new(1, -72, 1, 0), UDim2.fromOffset(12, 0), {
			TextSize = 12,
			TextYAlignment = Enum.TextYAlignment.Center,
		})

		local switch = make("TextButton", {
			Name = "Switch",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(48, 22),
			BackgroundColor3 = THEME.Stroke,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = THEME.Text,
			Parent = row,
		})
		corner(switch, 11)

		local function refresh()
			local enabled = Config.Values[key] == true
			switch.BackgroundColor3 = if enabled then THEME.Accent else THEME.Stroke
			switch.Text = if enabled then "ON" else "OFF"
		end

		switch.Activated:Connect(function()
			local state = Config.Values
			local enabled = state[key] == true
			local next_value = not enabled
			state[key] = next_value
			Config.RunAction(key, next_value, enabled)
			refresh()
			if on_change then
				on_change(next_value)
			end
		end)
		refresh()

		Config.Subscribe(key, function()
			refresh()
		end)
		return row
	end

	-- HOME PAGE
	local home = tab_frames.Home
	local overview = card(home, "LIVE OVERVIEW", 126)
	local stage_label = label(overview, "Stage 1: Starter", UDim2.new(1, -24, 0, 20), UDim2.fromOffset(12, 34), {
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextColor3 = THEME.Text,
	})
	local info_label = label(overview, "", UDim2.new(1, -24, 0, 64), UDim2.fromOffset(12, 58), {
		TextSize = 11,
		TextColor3 = THEME.Muted,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
	})

	local controls = card(home, "CONTROLS", 92)
	local pause_btn = button(controls, "PAUSE", UDim2.fromOffset(110, 32), UDim2.fromOffset(12, 36), function()
		local was_running = Config.State.autofarm == true
		local next_value = not was_running
		Config.State.autofarm = next_value
		Config.RunAction("autofarm", next_value, was_running)
		raw_print(`[KaitunFarm] autofarm = {next_value}`)
	end, THEME.Success, THEME.Background)

	button(controls, "RUN A-Z NOW", UDim2.fromOffset(110, 32), UDim2.fromOffset(132, 36), function()
		Quests.Tick()
		Progression.Tick()
	end, THEME.Accent, THEME.Background)

	button(controls, "STOP FLIGHT", UDim2.fromOffset(110, 32), UDim2.fromOffset(252, 36), function()
		Movement.Stop()
	end, THEME.Card, THEME.Text)

	toggle_row(home, "A-Z Autopilot Master", "az_enabled", nil, 3)

	-- QUESTS PAGE
	local quests_page = tab_frames.Quests
	toggle_row(quests_page, "Auto Quest Driver", "az_quests", nil, 1)
	toggle_row(quests_page, "Auto Accept / Turn In", "az_quest_claim", nil, 2)
	toggle_row(quests_page, "Auto Select Quest Field", "az_quest_field", nil, 3)
	toggle_row(quests_page, "Auto Field By Bee Count", "az_field_auto", nil, 4)
	toggle_row(quests_page, "Keep Polar Bear Quest", "az_polar", nil, 5)
	local quest_card = card(quests_page, "ACTIVE QUESTS", 150)
	local quest_info = label(quest_card, "", UDim2.new(1, -24, 1, -34), UDim2.fromOffset(12, 30), {
		TextSize = 11,
		TextColor3 = THEME.Muted,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
	})

	-- BLUE A-Z PAGE
	local az_page = tab_frames["Blue A-Z"]
	toggle_row(az_page, "Auto Buy & Equip Gear", "az_gear", nil, 1)
	toggle_row(az_page, "Redeem Starter Codes", "az_promo", nil, 2)
	toggle_row(az_page, "Auto Feed Basic Treats", "az_bee_level", nil, 3)
	local reserve_card = card(az_page, "RESOURCE PROTECTION", 160)
	local reserve_label = label(reserve_card, "", UDim2.new(1, -24, 1, -34), UDim2.fromOffset(12, 30), {
		TextSize = 11,
		TextColor3 = THEME.Muted,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
	})

	-- MOVE PAGE
	local move_page = tab_frames.Move
	toggle_row(move_page, "Fly Through Objects", "az_flight", function(enabled)
		if not enabled then
			Movement.Stop()
		end
	end, 1)
	toggle_row(move_page, "Noclip While Traveling", "az_noclip", nil, 2)
	toggle_row(move_page, "Always Fly (WASD)", "az_flight_always", function(enabled)
		Movement.SetFlight(enabled)
	end, 3)
	local move_card = card(move_page, "FLIGHT CONTROL", 96)
	button(move_card, "TOGGLE FLY", UDim2.fromOffset(108, 30), UDim2.fromOffset(12, 38), function()
		Movement.SetFlight(not Movement.IsFlying())
	end, THEME.Accent, THEME.Background)
	button(move_card, "TOGGLE NOCLIP", UDim2.fromOffset(120, 30), UDim2.fromOffset(130, 38), function()
		Movement.SetNoclip(not Movement.IsNoclipping())
	end, THEME.Card, THEME.Text)
	local move_hint = label(move_card, "", UDim2.new(1, -24, 0, 16), UDim2.fromOffset(12, 74), {
		TextSize = 10,
		TextColor3 = THEME.Muted,
	})

	-- PERF PAGE
	local perf_page = tab_frames.Perf
	local perf_card = card(perf_page, "PERFORMANCE PROFILE", 130)
	local perf_buttons: { [string]: TextButton } = {}
	for index, name in { "Off", "Balanced", "Max FPS" } do
		local btn = button(perf_card, name, UDim2.fromOffset(108, 32), UDim2.fromOffset(12 + (index - 1) * 116, 40), function()
			Perf.Apply(name)
			local notify = State.Notify
			if notify then
				notify("Kaitun A-Z", `Performance: {name}`, { Type = "success" })
			end
		end, THEME.Card, THEME.Text)
		perf_buttons[name] = btn
	end
	local perf_hint = label(perf_card, "Balanced hides decorations/balloons. Max FPS hides particles, tokens, bees & UI effects.", UDim2.new(1, -24, 0, 38), UDim2.fromOffset(12, 82), {
		TextSize = 10,
		TextColor3 = THEME.Muted,
		TextWrapped = true,
	})

	-- LOGS PAGE
	local logs_page = tab_frames.Logs
	local log_card = card(logs_page, "ACTIVITY LOG", 320)
	local log_label = label(log_card, "", UDim2.new(1, -24, 1, -36), UDim2.fromOffset(12, 30), {
		TextSize = 10,
		TextColor3 = THEME.Muted,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		Font = Enum.Font.Code,
	})

	local log_lines: { string } = {}
	local function push_log(text: string)
		table.insert(log_lines, 1, text)
		while #log_lines > 28 do
			table.remove(log_lines)
		end
	end

	-- Notifications (top right)
	local toast_frame = make("Frame", {
		Name = "Notifications",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -16, 0, 16),
		Size = UDim2.fromOffset(320, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = gui,
	})
	local _toast_layout = make("UIListLayout", {
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = toast_frame,
	})

	local toast_order = 0
	local toast_cards: { Frame } = {}
	local function remove_card(card: Frame)
		local index = table.find(toast_cards, card)
		if index then
			table.remove(toast_cards, index)
		end
	end

	local function notify(
		title_text: string,
		description_text: string,
		options: { Type: string?, Persistent: boolean? }?
	): (() -> ())?
		if not gui.Parent then
			return nil
		end
		local kind = if options and options.Type then options.Type else "info"
		local accent = accent_for(kind)
		toast_order += 1

		local card = make("Frame", {
			Name = `Toast{toast_order}`,
			LayoutOrder = toast_order,
			Size = UDim2.fromOffset(320, 64),
			BackgroundColor3 = THEME.Panel,
			BorderSizePixel = 0,
			Parent = toast_frame,
		})
		corner(card, 10)
		stroke(card, THEME.Stroke, 1, 0.4)

		local _bar = make("Frame", {
			Name = "Accent",
			Size = UDim2.new(0, 4, 1, 0),
			BackgroundColor3 = accent,
			BorderSizePixel = 0,
			Parent = card,
		})

		label(card, tostring(title_text), UDim2.new(1, -46, 0, 18), UDim2.fromOffset(14, 8), {
			Font = Enum.Font.GothamBold,
			TextSize = 12,
		})
		label(card, tostring(description_text), UDim2.new(1, -26, 0, 30), UDim2.fromOffset(14, 28), {
			TextSize = 11,
			TextColor3 = THEME.Muted,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
		})
		local close = make("TextButton", {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -6, 0, 4),
			Size = UDim2.fromOffset(24, 20),
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = THEME.Muted,
			Text = "x",
			Parent = card,
		})

		local dismissed = false
		local function dismiss()
			if dismissed then
				return
			end
			dismissed = true
			remove_card(card)
			card:Destroy()
		end
		close.Activated:Connect(dismiss)
		table.insert(toast_cards, card)
		while #toast_cards > 4 do
			local oldest = table.remove(toast_cards, 1)
			if oldest then
				oldest:Destroy()
			end
		end
		if not (options and options.Persistent) then
			task.delay(4, dismiss)
		end
		return dismiss
	end

	local console = {
		Status = function(_ignore: any, ...: any)
			local text = join_args(...)
			if text ~= "" then
				push_log(`[STATUS] {text}`)
			end
		end,
		Log = function(...: any)
			local text = join_args(...)
			push_log(text)
			raw_print("[KaitunFarm]", text)
		end,
		Warn = function(...: any)
			local text = join_args(...)
			push_log(`[WARN] {text}`)
			raw_warn("[KaitunFarm]", text)
		end,
		Error = function(...: any)
			local text = join_args(...)
			push_log(`[ERROR] {text}`)
			raw_warn("[KaitunFarm][ERROR]", text)
		end,
		Table = function(...: any)
			local text = join_args(...)
			push_log(text)
			raw_print("[KaitunFarm]", text)
		end,
		Toggle = function() end,
	}

	State.Console = console :: any
	State.Notify = notify :: any

	task.spawn(function()
		while gui.Parent do
			local state = Progression.GetStatus()
			local field_name = tostring(Config.State.field or "?")
			local next_gear = state.NextGear or "All guide gear owned"
			local running = State.Active ~= false and Config.State.autofarm == true

			stage_label.Text = tostring(state.StageLabel)
			info_label.Text = `Bees: {state.Bees}  |  Active Quests: {#state.ActiveQuests}\nField: {field_name}\nNext Gear: {next_gear}\nCodes: {state.PromoRedeemed}/{#Progression.PromoCodes}`

			status_pill.BackgroundColor3 = if running then THEME.Card else THEME.Panel
			status_dot.BackgroundColor3 = if running then THEME.Success else THEME.AccentOff
			status_text.TextColor3 = if running then THEME.Success else THEME.AccentOff
			status_text.Text = if running then "LIVE" else "PAUSED"
			pause_btn.Text = if running then "PAUSE" else "RESUME"
			set_button_color(pause_btn, if running then THEME.Success else THEME.AccentOff)

			local npc, quest, action = Quests.NextAction()
			quest_info.Text = if npc
				then `Next: {action} "{quest or "?"}"\nNPC: {npc}\n\nActive:\n` .. table.concat(
					(function()
						local names = {}
						for _, active in state.ActiveQuests do
							table.insert(names, "* " .. tostring(active.Name))
						end
						return names
					end)(),
					"\n"
				)
				else "No pending quest actions. Farming automatically."

			reserve_label.Text = "Never spent on gear/tickets:\n" .. table.concat(Progression.ProtectedResources, ", ")
				.. "\n\nGear: Diamond Mask -> Petal Belt/Wand -> Tide Popper.\nNectar: Comforting + Motivating. Never buy tickets/gumdrops/stingers with tickets."

			move_hint.Text = if Movement.IsFlying()
				then "Flying (noclip active while traveling)"
				else "Flight engages automatically for NPC/shop travel."

			for name, btn in perf_buttons do
				local selected = Config.Values.az_performance == name
				set_button_color(btn, if selected then THEME.Accent else THEME.Card)
				btn.TextColor3 = if selected then THEME.Background else THEME.Text
			end
			perf_hint.Text = "Current: " .. tostring(Config.Values.az_performance or "Off") .. "\n"
				.. "Balanced hides decorations/balloons. Max FPS hides particles, tokens, bees & UI effects."

			log_label.Text = table.concat(log_lines, "\n")

			task.wait((Config.Values.az_ui_refresh :: number?) or 0.25)
		end
	end)

	return {
		Gui = gui,
		Notify = notify,
		Console = console,
	}
end
