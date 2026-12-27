-- Flight / noclip travel helper for Kaitun A-Z.
-- Lets the autopilot move through walls, gates and terrain to reach NPC quest
-- givers and shops, then restores normal Atlas walking before resuming farming.

local Services = require("@s/services")
local State = require("@s/state")
local Config = require("@s/core/config")

local RunService = Services.RunService

local FLY_SPEED = 90
local ARRIVE_DISTANCE = 9
local DEFAULT_TIMEOUT = 14

local flying = false
local noclipping = false
local saved_collide: { [BasePart]: boolean } = {}
local mover: BodyVelocity? = nil

local function restore_collision()
	for part, collide in saved_collide do
		if part.Parent then
			part.CanCollide = collide
		end
	end
	table.clear(saved_collide)
end

local function apply_noclip(character: Model)
	for _, part in character:GetDescendants() do
		if part:IsA("BasePart") and not saved_collide[part] then
			saved_collide[part] = part.CanCollide
			part.CanCollide = false
		end
	end
end

local function clear_mover()
	if mover then
		mover:Destroy()
		mover = nil
	end
end

local function create_mover(root: BasePart)
	clear_mover()
	local velocity = Instance.new("BodyVelocity")
	velocity.Name = "KaitunFlightVelocity"
	velocity.Velocity = Vector3.zero
	velocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
	velocity.Parent = root
	mover = velocity
end

local function set_noclip(enabled: boolean)
	if enabled == noclipping then
		return
	end

	local character = State.Character
	if enabled then
		noclipping = true
		apply_noclip(character)
	else
		noclipping = false
		restore_collision()
	end
end

local function set_flight(enabled: boolean)
	if enabled == flying then
		return
	end

	local humanoid = State.Humanoid
	local root = State.Root
	if not humanoid or not root or humanoid.Health <= 0 then
		return
	end

	flying = enabled
	if enabled then
		if Config.Values.az_noclip ~= false then
			set_noclip(true)
		end
		humanoid.PlatformStand = true
		pcall(create_mover, root)
	else
		clear_mover()
		humanoid.PlatformStand = false
		root.AssemblyLinearVelocity = Vector3.zero
		if Config.Values.az_flight_always ~= true then
			set_noclip(false)
		end
	end
end

local function fly_to(target: Vector3, timeout: number?, arrive_distance: number?): boolean
	local StateConfig = Config.Values
	local use_flight = StateConfig.az_flight == true and StateConfig.az_enabled == true

	if not use_flight then
		return false
	end

	local root = State.Root
	local humanoid = State.Humanoid
	local threshold = arrive_distance or ARRIVE_DISTANCE
	local deadline = os.clock() + (timeout or DEFAULT_TIMEOUT)

	if (root.Position - target).Magnitude <= threshold then
		return true
	end

	set_flight(true)
	local was_flying = flying

	while os.clock() < deadline and flying do
		RunService.Heartbeat:Wait()

		if humanoid.Health <= 0 or Config.Values.az_enabled ~= true then
			break
		end

		local delta = target - root.Position
		if delta.Magnitude <= threshold then
			root.AssemblyLinearVelocity = Vector3.zero
			local force = mover
			if force then
				force.Velocity = Vector3.zero
			end
			break
		end

		local horizontal = Vector3.new(delta.X, 0, delta.Z)
		local velocity = if horizontal.Magnitude > 1 then horizontal.Unit * FLY_SPEED else Vector3.new(0, 0, 0)
		velocity = Vector3.new(velocity.X, math.clamp(delta.Y * 2.5, -FLY_SPEED, FLY_SPEED), velocity.Z)

		root.AssemblyLinearVelocity = velocity
		local force = mover
		if force then
			force.Velocity = velocity
		end

		if horizontal.Magnitude > 1 then
			root.CFrame = CFrame.lookAt(root.Position, root.Position + horizontal)
		end
	end

	local arrived = (root.Position - target).Magnitude <= threshold
	if Config.Values.az_flight_always ~= true and was_flying then
		set_flight(false)
	end

	return arrived
end

local function stop()
	set_flight(false)
	set_noclip(false)
end

Services.LocalPlayer.CharacterAdded:Connect(function()
	saved_collide = {}
	mover = nil
	flying = false
	noclipping = false
end)

return {
	FlyTo = fly_to,
	SetFlight = set_flight,
	SetNoclip = set_noclip,
	Stop = stop,
	IsFlying = function(): boolean
		return flying
	end,
	IsNoclipping = function(): boolean
		return noclipping
	end,
}
