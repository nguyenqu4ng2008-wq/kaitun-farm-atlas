-- Minimal HUD, console and notification stubs for the standalone kaitun farm script.
-- Derived from the Atlas BSS UI interfaces (AGPL-3.0-only).

local Services = require("@s/services")
local State = require("@s/state")
local Config = require("@s/core/config")

local raw_print = print
local raw_warn = warn

local COLORS = {
	Background = Color3.fromRGB(17, 21, 27),
	Panel = Color3.fromRGB(30, 37, 47),
	Accent = Color3.fromRGB(74, 190, 120),
	AccentOff = Color3.fromRGB(232, 178, 62),
	Text = Color3.fromRGB(240, 244, 248),
	Muted = Color3.fromRGB(158, 172, 188),
	Error = Color3.fromRGB(236, 92, 92),
	Warning = Color3.fromRGB(240, 192, 72),
	Success = Color3.fromRGB(86, 204, 134),
	Info = Color3.fromRGB(96, 165, 250),
}

local function join_args(...)
	local parts = {}
	for i = 1, select("#", ...) do
		parts[i] = tostring(select(i, ...))
	end
	return table.concat(parts, " ")
end

local function accent_for(kind: string?): Color3
	if kind == "error" then
		return COLORS.Error
	elseif kind == "warning" then
		return COLORS.Warning
	elseif kind == "success" then
		return COLORS.Success
	end
	return COLORS.Info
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

	local gui = Instance.new("ScreenGui")
	gui.Name = "KaitunFarmHud"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 1000
	gui.Parent = target

	local hud = Instance.new("Frame")
	hud.Name = "Hud"
	hud.Position = UDim2.fromOffset(16, 16)
	hud.Size = UDim2.fromOffset(310, 88)
	hud.BackgroundColor3 = COLORS.Background
	hud.BackgroundTransparency = 0.06
	hud.BorderSizePixel = 0
	hud.Active = true
	hud.Parent = gui

	local hud_corner = Instance.new("UICorner")
	hud_corner.CornerRadius = UDim.new(0, 10)
	hud_corner.Parent = hud

	local hud_stroke = Instance.new("UIStroke")
	hud_stroke.Color = COLORS.Panel
	hud_stroke.Thickness = 1.2
	hud_stroke.Parent = hud

	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Position = UDim2.fromOffset(12, 8)
	title.Size = UDim2.new(1, -90, 0, 20)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 13
	title.TextColor3 = COLORS.Text
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "KAITUN FARM"
	title.Parent = hud

	local pause_button = Instance.new("TextButton")
	pause_button.Name = "Pause"
	pause_button.AnchorPoint = Vector2.new(1, 0)
	pause_button.Position = UDim2.new(1, -10, 0, 7)
	pause_button.Size = UDim2.fromOffset(66, 22)
	pause_button.BackgroundColor3 = COLORS.Accent
	pause_button.BorderSizePixel = 0
	pause_button.AutoButtonColor = true
	pause_button.Font = Enum.Font.GothamBold
	pause_button.TextSize = 11
	pause_button.TextColor3 = COLORS.Background
	pause_button.Text = "Pause"
	pause_button.Parent = hud

	local pause_corner = Instance.new("UICorner")
	pause_corner.CornerRadius = UDim.new(0, 6)
	pause_corner.Parent = pause_button

	local status_label = Instance.new("TextLabel")
	status_label.Name = "Status"
	status_label.BackgroundTransparency = 1
	status_label.Position = UDim2.fromOffset(12, 31)
	status_label.Size = UDim2.new(1, -24, 0, 20)
	status_label.Font = Enum.Font.GothamMedium
	status_label.TextSize = 13
	status_label.TextColor3 = COLORS.Text
	status_label.TextXAlignment = Enum.TextXAlignment.Left
	status_label.TextTruncate = Enum.TextTruncate.AtEnd
	status_label.Text = "Starting..."
	status_label.Parent = hud

	local detail_label = Instance.new("TextLabel")
	detail_label.Name = "Detail"
	detail_label.BackgroundTransparency = 1
	detail_label.Position = UDim2.fromOffset(12, 54)
	detail_label.Size = UDim2.new(1, -24, 0, 26)
	detail_label.Font = Enum.Font.Gotham
	detail_label.TextSize = 11
	detail_label.TextColor3 = COLORS.Muted
	detail_label.TextXAlignment = Enum.TextXAlignment.Left
	detail_label.TextYAlignment = Enum.TextYAlignment.Top
	detail_label.TextWrapped = true
	detail_label.TextTruncate = Enum.TextTruncate.AtEnd
	detail_label.Text = ""
	detail_label.Parent = hud

	-- Dragging by the title area.
	do
		local dragging = false
		local drag_start: Vector3? = nil
		local start_pos: UDim2? = nil
		local UserInputService = Services.UserInputService

		title.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			then
				dragging = true
				drag_start = input.Position
				start_pos = hud.Position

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
				hud.Position = UDim2.new(
					start_pos.X.Scale,
					start_pos.X.Offset + delta.X,
					start_pos.Y.Scale,
					start_pos.Y.Offset + delta.Y
				)
			end
		end)
	end

	local last_status = "Starting..."
	local last_detail = ""
	local last_detail_kind = "log"
	local last_detail_at = 0

	local function set_detail(text: string, kind: string)
		last_detail = text
		last_detail_kind = kind
		last_detail_at = os.clock()
	end

	local function is_running(): boolean
		return State.Active ~= false and Config.State.autofarm == true
	end

	pause_button.Activated:Connect(function()
		local was_running = Config.State.autofarm == true
		local next_value = not was_running
		Config.State.autofarm = next_value
		Config.RunAction("autofarm", next_value, was_running)

		last_status = if next_value then "Resuming farm..." else "Paused"
		raw_print(`[KaitunFarm] autofarm = {next_value}`)
	end)

	-- Notifications (top right).
	local toast_frame = Instance.new("Frame")
	toast_frame.Name = "Notifications"
	toast_frame.AnchorPoint = Vector2.new(1, 0)
	toast_frame.Position = UDim2.new(1, -16, 0, 16)
	toast_frame.Size = UDim2.fromOffset(320, 0)
	toast_frame.AutomaticSize = Enum.AutomaticSize.Y
	toast_frame.BackgroundTransparency = 1
	toast_frame.Parent = gui

	local toast_layout = Instance.new("UIListLayout")
	toast_layout.Padding = UDim.new(0, 8)
	toast_layout.SortOrder = Enum.SortOrder.LayoutOrder
	toast_layout.Parent = toast_frame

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

		local card = Instance.new("Frame")
		card.Name = `Toast{toast_order}`
		card.LayoutOrder = toast_order
		card.Size = UDim2.fromOffset(320, 62)
		card.BackgroundColor3 = COLORS.Panel
		card.BorderSizePixel = 0
		card.Parent = toast_frame

		local card_corner = Instance.new("UICorner")
		card_corner.CornerRadius = UDim.new(0, 8)
		card_corner.Parent = card

		local bar = Instance.new("Frame")
		bar.Name = "Accent"
		bar.Size = UDim2.new(0, 4, 1, 0)
		bar.BackgroundColor3 = accent
		bar.BorderSizePixel = 0
		bar.Parent = card

		local toast_title = Instance.new("TextLabel")
		toast_title.BackgroundTransparency = 1
		toast_title.Position = UDim2.fromOffset(14, 7)
		toast_title.Size = UDim2.new(1, -48, 0, 18)
		toast_title.Font = Enum.Font.GothamBold
		toast_title.TextSize = 12
		toast_title.TextColor3 = COLORS.Text
		toast_title.TextXAlignment = Enum.TextXAlignment.Left
		toast_title.TextTruncate = Enum.TextTruncate.AtEnd
		toast_title.Text = tostring(title_text)
		toast_title.Parent = card

		local toast_desc = Instance.new("TextLabel")
		toast_desc.BackgroundTransparency = 1
		toast_desc.Position = UDim2.fromOffset(14, 27)
		toast_desc.Size = UDim2.new(1, -24, 0, 28)
		toast_desc.Font = Enum.Font.Gotham
		toast_desc.TextSize = 11
		toast_desc.TextColor3 = COLORS.Muted
		toast_desc.TextXAlignment = Enum.TextXAlignment.Left
		toast_desc.TextYAlignment = Enum.TextYAlignment.Top
		toast_desc.TextWrapped = true
		toast_desc.TextTruncate = Enum.TextTruncate.AtEnd
		toast_desc.Text = tostring(description_text)
		toast_desc.Parent = card

		local close = Instance.new("TextButton")
		close.BackgroundTransparency = 1
		close.AnchorPoint = Vector2.new(1, 0)
		close.Position = UDim2.new(1, -6, 0, 4)
		close.Size = UDim2.fromOffset(24, 20)
		close.Font = Enum.Font.GothamBold
		close.TextSize = 12
		close.TextColor3 = COLORS.Muted
		close.Text = "x"
		close.Parent = card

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
		Status = function(_ignore: unknown, ...: unknown)
			local text = join_args(...)
			if text ~= "" then
				last_status = text
			end
		end,
		Log = function(...: unknown)
			local text = join_args(...)
			set_detail(text, "log")
			raw_print("[KaitunFarm]", text)
		end,
		Warn = function(...: unknown)
			local text = join_args(...)
			set_detail(text, "warn")
			raw_warn("[KaitunFarm]", text)
		end,
		Error = function(...: unknown)
			local text = join_args(...)
			set_detail(text, "error")
			raw_warn("[KaitunFarm][ERROR]", text)
		end,
		Table = function(...: unknown)
			local text = join_args(...)
			set_detail(text, "log")
			raw_print("[KaitunFarm]", text)
		end,
		Toggle = function() end,
	}

	State.Console = console :: any
	State.Notify = notify :: any

	task.spawn(function()
		while gui.Parent do
			local field_name = tostring(Config.State.field or "?")
			if is_running() then
				status_label.Text = if last_status ~= "" then last_status else `Farming {field_name}`
				status_label.TextColor3 = COLORS.Text
				pause_button.Text = "Pause"
				pause_button.BackgroundColor3 = COLORS.Accent
			else
				status_label.Text = "Paused - pressing Pause resumes farming"
				status_label.TextColor3 = COLORS.Warning
				pause_button.Text = "Resume"
				pause_button.BackgroundColor3 = COLORS.AccentOff
			end

			if last_detail ~= "" and os.clock() - last_detail_at < 6 then
				detail_label.Text = last_detail
				if last_detail_kind == "error" then
					detail_label.TextColor3 = COLORS.Error
				elseif last_detail_kind == "warn" then
					detail_label.TextColor3 = COLORS.Warning
				else
					detail_label.TextColor3 = COLORS.Muted
				end
			else
				detail_label.Text = `Field: {field_name}  |  Powered by Atlas BSS source`
				detail_label.TextColor3 = COLORS.Muted
			end

			task.wait(0.2)
		end
	end)

	return {
		Gui = gui,
		Notify = notify,
		Console = console,
	}
end
