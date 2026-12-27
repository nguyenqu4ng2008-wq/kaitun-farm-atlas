--[[
Copyright (C) 2026 Chris12089
SPDX-License-Identifier: AGPL-3.0-only
Licensed strictly under GNU AGPL version 3 (no later version).
Provided without warranty; see LICENSE.
]]
local a={cache={}}do do local function b()


















































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































return true end a.a=function()local c=a.cache.a if not c then c={c=b()}a.cache.a=c end return c.c end end do local function b()












const function c(d)
	const e = game:GetService(d)
	return if cloneref then cloneref(e) else e
end

const d = (c"Players")
const e = (c"RunService")

const function f(g, h)	
const i = h or 2
	const j = os.clock() + i

	while g() do
		
		if os.clock() >= j then return false end
		e.Heartbeat:Wait()
	end

	return true
end

return {
	WaitWhile = f,
	Players = d,
	RunService = e,

	LocalPlayer = (d.LocalPlayer ) ,
	ReplicatedStorage = (c"ReplicatedStorage"),
	ReplicatedFirst = (c"ReplicatedFirst"),

	CoreGui = (c"CoreGui"),
	TweenService = (c"TweenService"),
	TextService = (c"TextService"),

	StarterGui = (c"StarterGui"),
	GuiService = (c"GuiService"),

	VirtualUser = (c"VirtualUser"),
	UserInputService = (c"UserInputService"),
	HttpService = (c"HttpService"),
	TeleportService = (c"TeleportService"),
	Lighting = (c"Lighting"),
}
end a.b=function()local c=a.cache.b if not c then c={c=b()}a.cache.b=c end return c.c end end do local function b()




const c = 2
const d= {
	"return function(__renv, __func, ...)",
	"\tsetfenv(0, __renv)",
	`\tlocal function l{c}(...) return __func(...) end`,
}
for e = c - 1, 1, -1 do
	d[#d + 1] = `\tlocal function l{e}(...) return l{e + 1}(...) end`
end
d[#d + 1] = "\treturn l1(...)"
d[#d + 1] = "end"

const e = table.concat(d, "\n")
local f = setmetatable({}, { __mode = "k" })

local function g(h, i)
	local j = h:GetFullName()
	local k, l= pcall(getsenv, h)

	if not k or type(l) ~= "table" then
		l = setmetatable({ script = h }, { __index = i, __newindex = i })
	end

	local m, n = loadstring(e, `={j}`)
	if not m then
		error(`synthetic sentinel build failed: {n}`, 2)
	end

	setfenv(m, l)
	return (m )()
end

return function(h, i, ...)local _=
type(h) == "function", `invalid argument #1 to 'secure_call' (function expected, got {typeof(h)})`local _=		

debug.info(h, "s") ~= "[C]"local _=		



typeof(i) == "Instance" and i:IsA"LuaSourceContainer", 		
`invalid argument #2 to 'secure_call' (LuaSourceContainer expected, got {typeof(i)})`

	
local j= getthreadidentity()
	local k= getrenv()
	local l = f[i]

	if not l then
		l = g(i, k)
		f[i] = l
	end

	local m = l
	local n= debug.getupvalues(h)

	for o = 1, #n do
		local p = n[o]
		if typeof(p) == "Instance" and p:IsA"LuaSourceContainer"then
			debug.setupvalue(h, o, i)
		end
	end

	local o, p = pcall(getfenv, 0)
	setthreadidentity(2)

	local q = table.pack(...)
	local r = table.pack(pcall(m, k, h, table.unpack(q, 1, q.n)))
	setthreadidentity(j)

	if o then
		pcall(setfenv, 0, p)
	end

	for s = 1, #n do
		debug.setupvalue(h, s, n[s])
	end

	if not r[1] then
		error(r[2], 2)
	end
	return table.unpack(r, 2, r.n)
end
end a.c=function()local c=a.cache.c if not c then c={c=b()}a.cache.c=c end return c.c end end do local function b()a.a()

const d = a.b()
const e = a.c()

const f = game:GetService"ReplicatedStorage"
const g = f.Activatables

const h = f.Events
const i = require(h).ClientCall

const j = require(f.ClientStatCache)
const k = require(f.StatTools)

const l = require(f.Gui.TileDisplay.BuffTile)
const m = require(f.ClientMonsterTools)
const n = require(f.LocalPlanters).CheckForNearbyHarvestablePlanters
const o = d.ReplicatedFirst.IsBeesmas.Value

const p = require(f.CameraTools)
const q = require(f.LocalFlyingEntity).new

const r = require(f.Quests)
const s = {}

const t = {
	Hives = require(g.Hives),
	NPCs = require(g.NPCs),
	Shops = require(g.Shops),
	Toys = require(g.Toys),
}

const u= function(u, v, ...)	
const w = if v then "ButtonText" else "ButtonEffect"
	return e(t[u][w], g, ...)
end 

const function v()	
return debug.getupvalue(j.Get, 1)
end

const w= (setmetatable({}, {
	__index = function(w, x)
		return function(y, ...)			
const z = (k )[x]
			return e(z, f.ClientStatCache, y or v(), ...)
		end
	end,
}) )

const x= (setmetatable({}, {
	__index = function(x, y)
		return function(...)			
return e(i, f.ClientStatTools, y, ...)
		end
	end,
}) )

const y = debug.getupvalue(l.GetBuffTile, 1).TilesByTag
const z = debug.getupvalue(l.GetBuffTile, 2).TilesByTag

const function A(B, C)	
if C then
		const D = z[B]
		if D then
			return D.TimerStart, D.Combo
		end
	else
		const D = y[B]
		if D then
			return D.TimerStart, D.Combo
		end
	end
	return nil, nil
end

const function B(C)	
return y[C]
end

const function C()	
return p.PlayerFrozen
end

const function D(E, F)	
local G = s[E]
	if not G then
		const H = workspace.Gates:FindFirstChild(E)
		const I = if H then H:FindFirstChild"HideRequirements"else nil

		if I then
			const J = (require(I) )
			
G = J
			s[E] = J
		end
	end

	if G then
		return w.CheckReqs(F, G)
	end
	return false
end

const function E(F)	
const G = e(
		m.GetSpawnerCooldown,
		f.ClientScripts.Listeners.MonsterListener,
		F
	)

	if not G then
		return false
	end

	const H = v().MonsterTimes[F]
	const I = workspace:GetServerTimeNow()
	return type(H) ~= "number" or I - H > G
end

const function F(
	G,
	H,
	I,
	J
)	
return e(
		r.GetProgression,
		f.Quests,
		r.GetProgression,
		G,
		H,
		I,
		J
	)
end

const function G(
	H,
	I,
	J,
	K
)	
return e(q, f.LocalFlyingEntity, H, I, J, K)
end

return {
	SecureCall = e,
	IsBeesmas = o,
	Events = h,

	Button = u,
	Cache = v,
	StatTools = w,
	Event = x,

	GetBuffInfo = A,
	GetBuffTile = B,

	IsPlayerFrozen = C,
	IsGateOpen = D,
	IsMobReady = E,

	
	LocalAnimation = f.LocalAnimation,
	CreateLocalFlyingEntity = G,
	FlyingEntitiesByID = debug.getupvalue(require(f.LocalFlyingEntity).new, 1),

	
	LocalPlanters = n,

	
	ClickManager = f.ClickManager,
	LocalCollect = require(f.Collectors.LocalCollect),

	
	CameraTools = require(f.CameraTools),

	
	CameraCutScenes = require(f.CameraTools.CameraCutScenes).ZoomDisplay,

	
	MemoryMatchManager = require(f.MemoryMatchManager).SetActiveGame,
	MemoryMatchGameTypes = require(f.MemoryMatchGameTypes),

	
	StickerTypes = (debug.getupvalue(require(f.Stickers.StickerTypes).GetTypes, 1) ),

	
	StickerPrinterAnimator = require(f.Stickers.StickerPrinters.StickerPrinterAnimator),

	
	

	
	Collectors = (debug.getupvalue(require(f.Collectors).SyncStats, 1) ),
	NPCData = (debug.getupvalue(require(f.NPCs).Get, 1) ),
	QuestData = (debug.getupvalue(r.Get, 1) ),
	QuestProgress = F,
}
end a.d=function()local c=a.cache.d if not c then c={c=b()}a.cache.d=c end return c.c end end do local function b()
const c= {}

const function d(e, f)
	const g = c[e]
	c[e] = f

	if g then
		pcall(g.Disconnect, g)
	end
end

const function e(f)	
return c[f]
end

const function f(g)
	const h = c[g]
	if h then
		pcall(h.Disconnect, h)
		c[g] = nil
	end
end

const function g()
	for h in c do
		f(h)
	end
end

return {
	Add = d,
	Get = e,
	Disconnect = f,
	DisconnectAll = g,
}
end a.e=function()local c=a.cache.e if not c then c={c=b()}a.cache.e=c end return c.c end end do local function b()a.a()

const d = a.b()
.LocalPlayer
const e = a.e()




















































































































const f = d.Character or (d.CharacterAdded:Wait() )
const g = (f:WaitForChild"Humanoid")
const h = (f:WaitForChild"HumanoidRootPart")

const i= {
	Context = {},
	Active = true,
	Bees = 0,

	Character = f,
	Humanoid = g,
	Root = h,

	ActiveConfig = "default",
	SelectedConfig = "default",
	SelectedProfile = {
		UserId = tostring(d.UserId),
		Username = d.Name,
		Autoload = "default",
	},
}

const function j()
	i.SprinklersField = nil
	i.Context.Cancelled = true
end

const function k(l)
	const m = (l:WaitForChild"Humanoid")	
const n = (l:WaitForChild"HumanoidRootPart")	
e.Add("died", m.Died:Connect(j))

	i.Character = l
	i.Humanoid = m
	i.Root = n
end

e.Add("died", g.Died:Connect(j))
e.Add("character", d.CharacterAdded:Connect(k))
return i
end a.f=function()local c=a.cache.f if not c then c={c=b()}a.cache.f=c end return c.c end end do local function b()a.a()

const d = a.f()
const e = d.Context








const f= {}
const g= {}
const h= {}

const i= {}
local j = 0

const function k(l, m, n, o)	
local p = 1

	while p <= n do
		const q = bit32.rshift(p + n, 1)
		const r = l[q].Priority

		if r < m or (o and r == m) then
			p = q + 1
		else
			n = q - 1
		end
	end

	return p
end

const function l(
	m,
	n,
	o,
	p,
	q
)
	const r = if o then g else f
	const s = q or (j + 2)

	i[m] = s
	j = s

	const t = {
		Name = m,
		SkipConditions = p,
		Priority = s,
		FN = n,
	}

	const u = #r
	if u == 0 or r[u].Priority <= s then
		r[u + 1] = t
		return
	end

	const v = k(r, s, u - 1, true)
	table.insert(r, v, t)
end

const function m(n, o)
	
	const p = i[n]
	if not p then return end
	

	i[n] = nil
	const q= if o then g else f
	const r = k(q, p, #q, false)

	for s = r, #q do
		const t = q[s]
		if t.Priority ~= p then
			break
		end

		if t.Name == n then
			table.remove(q, s)
			break
		end
	end
end

const function n(o, p, q, r, s)
	if s then
		h[o] = p or nil
	end

	if not q or e[r] then
		return
	end

	local t	
if p then
		const u = i[o]
		t = if u then u <= q.Priority else nil
	else
		t = q.Name == o and i[o] == q.Priority
	end

	if t then
		e[r] = true
	end
end

const function o(p)
	const q = d.Task1
	const r = i[p]

	if q and r and r < q.Priority then
		e.Cancelled = true
	end
end

const function p(q)
	const r = d.Task2
	const s = i[q]

	if r and s and not e.Avoid and s < (e.Priority or r.Priority) then
		e.Cancelled2 = true
	end
end

return {
	Queue = f,
	Fallback = g,
	EnabledTasks = h,
	Priorities = i,

	Add = l,
	Remove = m,
	Cancel = n,
	CancelTask1 = o,
	CancelTask2 = p,
}
end a.g=function()local c=a.cache.g if not c then c={c=b()}a.cache.g=c end return c.c end end do local function b()a.a()

const d = a.f()
const e = a.b()
.HttpService









const f= {}
const g= {}
const h= {}
const i= {}
const j= {}

const function k(l, m)	
if l == m then
		return true
	end

	if type(l) ~= "table" or type(m) ~= "table" then
		return false
	end

	for n, o in l do
		if m[n] ~= o then
			return false
		end
	end

	for n in m do
		if l[n] == nil then
			return false
		end
	end
	return true
end

const function l(m, n, o, p)	
const q = math.clamp(m, n, o)
	const r = if p then math.floor(q / p + 0.5) * p else math.floor(q)
	return math.clamp(r, n, o)
end

const function m(n)
	for o, p in n do
		const q= {}

		for r, s in p.Children do
			if s.Kind == "navbar" then
				for t, u in s.Children do
					table.insert(q, u)
				end
			else
				table.insert(q, s)
			end
		end

		for r, s in q do
			if not s.Children then
				continue
			end

			for t, u in s.Children do
				local v				
local w
				
if u.Kind == "slider" then
					v = u.ID
					h[v] = u

					const x = u.Default or u.Min
					const y = if u.Options then u.Options.Step else nil
					w = l(x, u.Min, u.Max, y)
				elseif u.Kind == "dropdown" then
					v = u.ID
					w = u.Default

					if w == nil and u.Options and (u.Options.Multiple or u.Options.Blacklist) then
						w = {}
					end
				elseif u.Kind == "switch" or u.Kind == "textbox" or u.Kind == "colorpicker" then
					v = u.ID
					w = u.Default
				else
					continue
				end

				if w ~= nil then
local _=g[v] == nil					
f[v] = w
					g[v] = w
				end
			end
		end
	end
end

const function n()
	const o = {}

	for p, q in g do
		const r = f[p]

		if not k(r, q) then
			o[p] = r
		end
	end

	return e:JSONEncode(o)
end

const function o(p, q)	
const r, s = pcall(function()
		
		if not isfolder"atlas"then makefolder"atlas"end
		writefile(`atlas/{p}.json`, q or n())
	end)

	return r, if r then nil else tostring(s)
end

local p
local q = false

const function r(s, t)	
if p then
		task.cancel(p)
		p = nil
	end

	if s then
		
		q = q or t == true
		if not q then return true, nil end

		const u, v = o(d.ActiveConfig)
		if not u then return false, v end
		q = false
	else
		q = true
		p = task.delay(1, function()
			p = nil
			const u, v = r(true)

			if not u and v then
				const w = d.Notify
				if w then
					w("Failed to save config", v, { Type = "error" })
				else
					warn(`Failed to save config: {v}`)
				end
			end
		end)
	end

	return true, nil
end

const function s(t, u, v)
	
	const w = i[t]
	if not w then return end
	

	const x, y = pcall(w, u, v)

	if not x then
		const z = d.Notify
		if z then
			z(`Action Failed: {t}`, tostring(y), { Type = "error" })
		else
			warn(`Config action failed for {t}: {y}`)
		end
	end
end


const function t(u, v, w)	
const x = f[u]
	if k(x, v) then
		return false
	end

	f[u] = v
	const y = j[u]

	if y then
		
		const z = y.Update
		if z then z(v) end
		

		for A, B in y.Listeners do
			B(v)
		end
	end

	if not w then
		s(u, v, x)

		if g[u] ~= nil then
			r()
		end
	end
	return true
end

const function u(v)	
const w = j[v]
	return w and w.Update
end

const function v(w)	
local x = j[w]
	if x then
		return x
	else
		const y= { Listeners = {} }
		j[w] = y
		return y
	end
end

const function w(x, y, z)
	const A = v(y)
	A.Update = z

	x.Destroying:Once(function()
		A.Update = nil
	end)
end

const function x(y, z)
	i[y] = z
end

const function y(z, A)
	const B = v(z).Listeners
	table.insert(B, A)

	return function()
		const C = table.find(B, A)
		if C then
			table.remove(B, C)
		end
	end
end

return {
	State = f ,
	Values = f,
	Defaults = g,
	Sliders = h,
	Events = j,

	GenerateDefaults = m,
	GetSliderValue = l,
	SaveConfig = r,
	WriteConfig = o,
	Export = n,

	RunAction = s,
	Set = t,

	GetUpdateEvent = u,
	GetEvents = v,
	BindUpdate = w,
	OnChange = x,
	Subscribe = y,
}
end a.h=function()local c=a.cache.h if not c then c={c=b()}a.cache.h=c end return c.c end end do local function b()
const c = a.f()
const d = a.d()

const e = workspace.FlowerZones 
const f= {}

const g





= {}

const h= {}
const i= {}
const j= {}
const k= {}

const l = Vector3.new(-5, 0, -5)
const m= {
	["Ant Field"] = Vector3.new(1, 0, 9),
	["Bamboo Field"] = Vector3.new(-11, 0, -13),
	["Clover Field"] = Vector3.new(-10, 0, -10),
	["Coconut Field"] = Vector3.new(-10, 0, -10),
	["Dandelion Field"] = Vector3.new(-10, 0, -10),
	["Mountain Top Field"] = Vector3.new(-10, 0, -10),
	["Mushroom Field"] = Vector3.new(-10, 0, -10),
	["Pine Tree Forest"] = Vector3.new(-10, 0, -10),
	["Pineapple Patch"] = Vector3.new(-10, 0, -10),
	["Pumpkin Patch"] = Vector3.new(-10, 0, -10),
	["Rose Field"] = Vector3.new(-10, 0, -10),
	["Spider Field"] = Vector3.new(-10, 0, -10),
	["Strawberry Field"] = Vector3.new(-10, 0, -10),
	["Stump Field"] = Vector3.new(-25, 0, -25),
	["Sunflower Field"] = Vector3.new(-10, 0, -10),
}

const n = Vector3.new(5, 100, 5)
const o= {
	["Clover Field"] = Vector3.new(0, 100, 5),
	["Blue Flower Field"] = Vector3.new(5, 100, 0),
	["Stump Field"] = Vector3.new(-5, 100, -5),
	["Pepper Patch"] = Vector3.new(5, 100, 15),
}

const p= {
	["Clover Field"] = true,
	["Cactus Field"] = true,
	["Mountain Top Field"] = true,
}


const q = {
	{ req = 0, fields = { "Blue Flower Field", "Clover Field", "Dandelion Field", "Sunflower Field", "Mushroom Field" } },
	{ req = 5, fields = { "Bamboo Field", "Spider Field", "Strawberry Field" } },
	{ req = 10, fields = { "Pineapple Patch", "Stump Field" } },
	{ req = 15, fields = { "Pine Tree Forest", "Rose Field", "Cactus Field", "Pumpkin Patch" } },
	{ req = 25, fields = { "Mountain Top Field" } },
	{ req = 35, fields = { "Coconut Field", "Pepper Patch" } },
}

const function r(s, t, u)
	const v = m[s] or l
	const w = e[s]
	const x = w.Size

	c.Field = w
	c.FieldPosition = w.Position
	c.FieldName = s
	c.FieldSize = Vector3.new(x.X + v.X, 0, x.Z + v.Z)

	if t then
		c.FarmingField = w
		c.FarmingFieldName = s
	end
end

const function s(t)	
const u, v, w = t.X, t.Y, t.Z
	for x, y in g do
		const z, A = y.min, y.max
		if u >= z.X and u <= A.X and v >= z.Y and v <= A.Y and w >= z.Z and w <= A.Z then
			return y.name
		end
	end
	return nil
end

const function t()
	table.clear(g)
	table.clear(h)

	table.clear(i)
	table.clear(j)
	table.clear(k)

	const u = d.StatTools.CountBees() or 0
	c.Bees = u

	for v, w in q do
		table.move(w.fields, 1, #w.fields, #h + 1, h)
		const x = w.req

		if u < x then
			break
		end

		for y, z in w.fields do
			f[z] = true

			if not p[z] then
				const A= e[z]:FindFirstChild"ColorGroup"				
const B = if A then A.Value else nil

				if B == "Blue" then
					table.insert(i, z)
				elseif B == "Red" then
					table.insert(j, z)
				else
					table.insert(k, z)
				end
			end
		end
	end

	for v in f do
		const w = e[v]
		const x = w.Size * 0.5 + (o[v] or n)
		const y = w.Position

		
		table.insert(g, {
			name = v,
			min = y - x,
			max = y + x,
		})
	end
end

return {
	FieldSearch = g,
	FieldNames = f,
	AllFields = h,

	Set = r,
	Find = s,
	Load = t,

	
	List = function() return f end,
	ListBlue = function() return i end,
	ListRed = function() return j end,
	ListWhite = function() return k end,
}
end a.i=function()local c=a.cache.i if not c then c={c=b()}a.cache.i=c end return c.c end end do local function b()





return nil
end a.j=function()local c=a.cache.j if not c then c={c=b()}a.cache.j=c end return c.c end end do local function b()a.a()











return function(d)
	d.Balloon = {}
end
end a.k=function()local c=a.cache.k if not c then c={c=b()}a.cache.k=c end return c.c end end do local function b()a.a()
















return function(d)
	d.Bloom = {}
end
end a.l=function()local c=a.cache.l if not c then c={c=b()}a.cache.l=c end return c.c end end do local function b()a.a()











return function(d)
	d.Cloud = {}
end
end a.m=function()local c=a.cache.m if not c then c={c=b()}a.cache.m=c end return c.c end end do local function b()a.a()
































return function(d)
	d.DupedIdMap = {}
	d.DupedTokens = {}
	d.DupedBear = {}
	d.DupedSmiley = {}
end
end a.n=function()local c=a.cache.n if not c then c={c=b()}a.cache.n=c end return c.c end end do local function b()a.a()












return function(d)
	d.Leaves = {}
	d.Sparkles = {}
	d.AntFire = {}
end
end a.o=function()local c=a.cache.o if not c then c={c=b()}a.cache.o=c end return c.c end end do local function b()a.a()






























return function(d)
	d.Mark = {}
	d.PreciseMark = {}
end
end a.p=function()local c=a.cache.p if not c then c={c=b()}a.cache.p=c end return c.c end end do local function b()a.a()














































return function(d)
	d.KillTime = {}
	d.Mob = {}

	d.Aphid = {}
	d.StickBug = {}
	d.Snowbear = {}
	d.WindyMob = {}
	d.Commando = {}
end
end a.q=function()local c=a.cache.q if not c then c={c=b()}a.cache.q=c end return c.c end end do local function b()a.a()



































































































































return function(d)
	d.Avoid = {}

	
	d.Shower = {}
	d.Bubble = {}
	d.CogSaw = {}
	d.Flame = {}

	d.CrabCoconut = {}
	d.ComboCoconut = {}
	d.Coconut = {}

	d.Precise = {}
	d.PreciseGroup = {}
	d.PreciseCollected = {}

	
	d.Guiding = {}
	d.Fuzzbomb = {}
end
end a.r=function()local c=a.cache.r if not c then c={c=b()}a.cache.r=c end return c.c end end do local function b()a.a()




























const function d()	
return (setmetatable({}, { __mode = "v" }) )
end

return function(e)
	e.RbcMobsIdToBucket = d()
	e.GoldCog = d()

	e.Cog = d()
	e.CogTurret = d()
	e.Mech = d()
	e.MegaMech = d()

	e.PartyCog = d()
	e.PartyCogTurret = d()
	e.PartyMech = d()
	e.PartyMegaMech = d()
end
end a.s=function()local c=a.cache.s if not c then c={c=b()}a.cache.s=c end return c.c end end do local function b()a.a()
















return function(d)
	d.Sprout = {}
end
end a.t=function()local c=a.cache.t if not c then c={c=b()}a.cache.t=c end return c.c end end do local function b()a.a()










































const function d()	
return {
		Token = {},
		PriorityToken = {},
		PriorityTokenLoot = {},
		TreatToken = {},
		TokenLink = {},

		BuffToken = {},
		Petal = {},
	}
end

return function(e)
	const f = { None = d() }
	for g, h in workspace.FlowerZones:GetChildren() do
		f[h.Name] = d()
	end

	e.Field = f
	e.TokensIdMap = {}
	e.Rare = {}
end
end a.u=function()local c=a.cache.u if not c then c={c=b()}a.cache.u=c end return c.c end end do local function b()a.a()

const d= (setmetatable({}, { __mode = "k" }) )
















const e= {} 


const f = {
a.j(),
a.k(),
a.l(),
a.m(),
a.n(),
a.o(),
a.p(),
a.q(),
a.r(),
a.s(),
a.t(),
a.u(),
}

for g, h in f do
	h(e)
end

return {
	Items = e,
	List = d,
}
end a.v=function()local c=a.cache.v if not c then c={c=b()}a.cache.v=c end return c.c end end do local function b()a.a()

const d = a.h().State
const e = a.i().FieldNames
const f = a.v().Items

const g = a.c()
const h = a.b()
.ReplicatedStorage

const i = a.d()
const j = i.Cache



























const k= {
	List = {},
	Priority = {},
	Planters = {},
	Puffshrooms = {},
}

const function l(m, n)
	return m == "Black Bear" and not n and d.quest_blackbear
		or m == "Mother Bear" and d.quest_motherbear
		or m == "Panda Bear" and d.quest_pandabear
		or m == "Science Bear" and d.quest_sciencebear
		or m == "Dapper Bear" and d.quest_dapperbear
		or m == "Onett" and d.quest_onett
		or m == "Spirit Bear" and d.quest_spiritbear
		or m == "Black Bear" and n and d.quest_blackbear2
		or m == "Brown Bear" and d.quest_brownbear
		or m == "Bucko Bee" and d.quest_buckobee
		or m == "Riley Bee" and d.quest_rileybee
		or m == "Honey Bee" and d.quest_honeybee
		or m == "Polar Bear" and d.quest_polarbear
		
		or string.find(m, "Gummy Bear", 1, true) and d.quest_gummybear
		or string.find(m, "Bee Bear", 1, true) and d.quest_beebear
end

const function m(n)	
if n.Type == "Collect Pollen" then
		if n.Zone == "Ant Field" then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_pollen then "Farm" else nil
		end
	elseif n.Type == "Collect Goo" then
		if n.Zone == "Ant Field" then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_goo then "Goo" else nil
		end
	elseif n.Type == "Defeat Monsters" then
		if string.find(n.MonsterType, "Ant", 1, true) then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_mobs then "Mob" else nil
		end
	elseif n.Type == "Collect Tokens" then
		if d.quest_duped_tokens and n.Tag == "Duped Ability" then
			return "Duped"
		elseif d.quest_rage_tokens and n.Tag == "Rage" then
			return "Rage"
		elseif d.quest_planters and n.Tag and string.find(n.Tag, "Planter", 1, true) then
			return "Planter Tokens"
		end
	elseif n.Type == "Use Toy" then
		return if d.quest_toys then "Toy" else nil
	elseif n.Type == "Match Pairs" then
		return if d.quest_memory_match then "Match" else nil
	elseif n.Type == "Donate To Wind Shrine" then
		return if d.quest_windshrine then "Donate" else nil
	elseif n.Type == "Craft Ingredients" then
		return if d.quest_craft then "Craft" else nil
	elseif n.Type == "Share Jelly Beans" then
		return if d.quest_share_beans then "Share" else nil
	elseif n.Type == "Defeat Puffshrooms" then
		return if d.quest_puffs then "Puffshrooms" else nil
	elseif n.Type == "Have Total" then
		const o = n.Tag
		if d.quest_near_blooms and type(o) == "table" and o[1] == "Petals" then
			return "Blooms"
		end
	elseif n.Type == "Use Items" then
		if n.Item == "RoyalJelly" then
			return if d.quest_rj then "RJ" else nil
		else
			return if d.quest_items then "Items" else nil
		end
	elseif n.Type == "Have Bees" then
		return if d.quest_level_bees and n.Level then "Level" else nil
	elseif n.Type == "Collect Items" then
		return if d.quest_planters and n.Source == "Planter" then "Planter Items" else nil
	elseif n.Type == "Collect Nectar" then
		return if d.quest_planters and n.NectarType then "Planter Nectar" else nil
	end

	return nil
end

const function n()
	const o = j()
	const p, q = k.List, k.Priority
	const r, s = k.Planters, k.Puffshrooms

	table.clear(p)
	table.clear(q)
	table.clear(r)
	table.clear(s)

	for t, u in o.Quests.Active do
		const v = i.QuestData[u.Name]

		if
			v
			and v.NPC
			and not v.Hidden
			and (d.quest_xmas and v.Theme == "Xmas" or v.Theme ~= "Xmas")
			and l(v.NPC, v.Repeatable)
		then
			local w = v.Tasks
			const x = i.QuestProgress(w, o, u.StartValues, v.Name)

			if type(w) == "function" then
				w = g(w, h.Quests, o)
			end

			if type(w) == "table" then
				for y, z in x do
					if z[1] >= 1 then
						continue
					end

					const A = w[y]
					const B = m(A)

					if not B then
						continue
					end

					local C = A.Description
					if type(C) == "function" then
						C = g(C, h.Gui.QuestMenu.QuestMenuData, o)
					end
					if type(C) ~= "string" then
						continue
					end

					local D = v.DisplayName
					if D then
						if type(D) == "function" then
							D = g(D, h.Gui.QuestMenu.QuestMenuData, o)
						end
						if type(D) ~= "string" then
							continue
						end
					end

					const E= {
						Type = B,
						Title = D or v.Name,
						Description = C,
						Theme = v.Theme,
					}

					if B == "Farm" or B == "Goo" then
						if d.quest_tools and A.Tag then
							const F = i.Collectors[A.Tag]
							if not F or F.Restricted then
								continue
							end

							E.Type = "Tool"
							E.Tool = A.Tag
							table.insert(q, E)
							continue
						end

						const F = A.Zone and e[A.Zone] ~= nil
						const G = A.Color

						if not F and not G then
							continue
						end

						local H = A.Amount
						if type(H) == "function" then
							H = g(H, h.Quests, o)
						end
						if type(H) ~= "number" then
							continue
						end

						E.Amount = H
						E.NPC = v.NPC

						if F then
							E.Type2 = "Field"
							E.Field = A.Zone
						elseif G then
							E.Type2 = "Color"
							E.Color = G
						end

						table.insert(p, E)
					elseif B == "Duped" then
						const F = f.CorruptedField
						if not F then
							continue
						end

						E.NPC = v.NPC
						E.Field = F
						table.insert(p, E)
					elseif B == "Blooms" then
						const F = if (A.Tag[3] == "InByColor" or A.Tag[3] == "In")
							then A.Tag[4]
							else nil

						const G = if F then A.Tag[5] else A.Tag[3]

						if F and e[F] then
							E.Field = F
							E.NPC = v.NPC
							table.insert(p, E)
						elseif not F and G then
							E.Color = G
							E.NPC = v.NPC
							table.insert(p, E)
						end
					elseif B == "Items" and string.find(E.Description, "Feed", 1, true) then
						E.Type = "Feed"
						E.Progress = z
						table.insert(q, E)
					elseif
						B == "Craft"
						or B == "Share"
						or B == "RJ"
						or B == "Donate"
					then
						E.Progress = z
						table.insert(q, E)
					elseif B == "Puffshrooms" then
						E.Field = A.Zone
						table.insert(s, E)
					elseif B == "Ant" or B == "Rage" or B == "Match" then
						table.insert(q, E)
					elseif B == "Mob" then
						E.MonsterType = A.MonsterType
						table.insert(q, E)
					elseif B == "Toy" then
						E.Toy = A.Toy
						table.insert(q, E)
					elseif B == "Planter Tokens" then
						const F, G = string.gsub(A.Tag, "Planter In ", "")
						if e[F] then
							E.Field = F
						elseif G == 0 then
							E.Planter = A.Tag
						end

						if E.Field or E.Planter then
							table.insert(r, E)
						end
					elseif B == "Planter Items" then
						E.Item = A.Item
						table.insert(r, E)
					elseif B == "Planter Nectar" then
						E.NectarType = A.NectarType
						E.Progress = z
						table.insert(r, E)
					end
				end
			end
		end
	end
end

return {
	State = k,
	Refresh = n,
}
end a.w=function()local c=a.cache.w if not c then c={c=b()}a.cache.w=c end return c.c end end do local function b()a.a()

const d = a.h().Values

const e = a.f()
const f = e.Context

const g = a.b()
const h = g.WaitWhile

const i = a.d()
const j = a.c()
const k = g.ReplicatedStorage.Gui.MemoryMatchGui.MemoryMatchGuiTile

const l = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}





const function m(n)	
const o = n.Grid.SlotArray
	const p = n.MatchedTiles
	const q = n.RevealedTiles

	for r, s in o do
		if p[r] then
			continue
		end

		const t = q[r]
		if not t then
			continue
		end

		const u = d[`memorymatch_bl_{n.GameType.Name}`]
local _=type(u) == "table"
		
if u[t] then
			continue
		end

		for v, w in o do
			if r == v or p[v] then
				continue
			end

			const x = q[v]
			if not x then
				continue
			end

			if t == x then
				const y = (table.create(2) )
				
if s.Tile.Flipped then
					table.insert(y, s)
				elseif w.Tile.Flipped then
					table.insert(y, w)
				end

				return y
			end
		end
	end

	return nil
end

return function()	
const n = e.Console	
const o = (debug.getupvalue(i.MemoryMatchManager, 2) )	
const p = if o then o.Grid else nil

	if not o or not p then
		n.Error"No active memory match game found"		
return false
	end

	n.Status(true, `Doing {l[o.GameType.Name]}: {o.Chances} chances remaining`)

	h(function()
		return not f.Cancelled and not p.InputActive
	end, 4)

	if f.Cancelled then
		return false
	end

	const q = o.NumTiles
	const r = p.SlotArray

	while not f.Cancelled and o.Chances > 0 and p.Alive do
		n.Status(true, `Doing {l[o.GameType.Name]}: {o.Chances} chances remaining`)
		const s = m(o)

		if s then
			for t, u in s do
				const v = u.Tile.Button

				if not v:IsA"ImageButton"then
					n.Error"Invalid slot button"					
return false
				end

				const w = getconnections(v.Activated)
				for x, y in w do
					const z = y.Function
					if z then
						j(z, k)
					end
				end

				h(function()
					return not f.Cancelled and not p.InputActive and not o.Finished
				end, 4)

				if f.Cancelled then
					return false
				end

				task.wait(0.15)
			end
		else
			const t = o.MatchedTiles
			const u = o.RevealedTiles
			local v = math.random(q)

			while t[v] or u[v] do
				v = math.random(q)
			end

			const w = r[v]
			const x = w.Tile.Button

			if not x:IsA"ImageButton"then
				n.Error"Invalid slot button"				
return false
			end

			const y = getconnections(x.Activated)
			for z, A in y do
				const B = A.Function
				if B then
					j(B, k)
				end
			end

			h(function()
				return not f.Cancelled and not p.InputActive and not o.Finished
			end, 4)

			if f.Cancelled then
				return false
			end

			task.wait(0.15)
		end
	end

	if f.Cancelled then
		return false
	end

	const s = {}
	const t = table.create(#o.MatchedTiles / 2)

	for u in o.MatchedTiles do
		const v = o.RevealedTiles[u]
		s[v] = true
	end

	for u in s do
		table.insert(t, u)
	end

	n.Status(true, `{l[o.GameType.Name]} Rewards: {table.concat(t, ", ")}`)
	return true
end
end a.x=function()local c=a.cache.x if not c then c={c=b()}a.cache.x=c end return c.c end end do local function b()a.a()

const d = a.g()
local _=a.h().State
local _=a.w().State
a.i()

const h = a.f()
const i = h.Context

const j = a.b()
const k = j.RunService
const l = j.LocalPlayer

const m = a.x()
const n = l.PlayerGui.ScreenGui.MinigameLayer

const o = l.PlayerGui.ScreenGui.NPC
const p = o.OptionFrame

const q = a.c()
const r = l.PlayerGui.Camera.Controllers.NPC

const function s()	
	
const t = false 
	local u = not t
	local v = t

	

	







while o.Visible and k.Heartbeat:Wait() do
		if i.Cancelled then
			return false
		end

		if p.Visible then
			local w = p.Option1
			local x = false

			if u then
				for y, z in p:GetChildren() do
					if z:IsA"TextButton"and z.Visible and string.find(z.Text, "Cancel", 1, true) then
						x = true
						w = z
						break
					end
				end
			elseif v and string.find(w.Text, "Present", 1, true) and p.Option2.Visible then
				w = p.Option2
			end

			if not v or not x then
				const y = if p.Option3.Visible
					then p.Option3
					elseif p.Option2.Visible then p.Option2
					else nil

				if y then
					w = y
				end
			end

			const y = getconnections(w.MouseButton1Click)
			for z, A in y do
				const B = A.Function
				if B then
					q(B, r)
				end
			end
		else
			const w = getconnections(o.ButtonOverlay.MouseButton1Click)
			for x, y in w do
				const z = y.Function
				if z then
					q(z, r)
				end
			end
		end
	end

	return true
end

d.Add("menus", function(t)
	

	












if o.Visible then
		
		

		const u = s()
		task.wait(0.25)

		if not u then
			return false
		end
	end

	if n.Visible then
		for u, v in n:GetChildren() do
			if not v:IsA"ImageLabel"then
				continue
			end

			const w = v:FindFirstChild"GuiGrid"			
const x = v:FindFirstChild"ChancesFrame"			
const y = if x then x:FindFirstChild"CountLabel"else nil

			if
				w
				and y
				and v.Position.Y.Scale ~= 1
				and y:IsA"TextLabel"				
and y.Text ~= "0"
			then
				for z, A in ipairs(w:GetChildren()) do
					if A:FindFirstChild"MemoryMatchGuiSlot"then
						m()

						
						return false
					end
				end
			end
		end
	end

	return true
end)
d.EnabledTasks.menus = true

return {
	Dialog = o,
	DoDialog = s,
}
end a.y=function()local c=a.cache.y if not c then c={c=b()}a.cache.y=c end return c.c end end do local function b()
const c = a.d()
const d = a.b()
.StarterGui
const e = a.y().Dialog

return function()	if
		not c.Cache()
		or type(debug.getupvalue(c.LocalPlanters, 1)) ~= "table"
		or not getconnections(e.ButtonOverlay.MouseButton1Click)[1].Function
	then
		d:SetCore("SendNotification", {
			Title = "Warning",
			Text = "Your executor is not supported.",
			Duration = 10,
		})
		return false
	end

	return true
end
end a.z=function()local c=a.cache.z if not c then c={c=b()}a.cache.z=c end return c.c end end do local function b()a.a()


const function d(
	e,
	f,
	g
)	
return {
		Kind = "tab",
		Title = e,
		Icon = f,
		Children = g,
	}
end

const function e(f, g)	
return {
		Kind = "navbar",
		Title = f,
		Children = g,
	}
end



const function f(
	g,
	h,
	i
)	
return {
		Kind = "folder",
		Title = g,
		Children = h,
		Options = i,
	}
end

const function g(h)	
return {
		Kind = "space",
		Height = h,
	}
end


const function h(i, j, k)	
return {
		Kind = "label",
		Text = i,
		ID = j,
		Options = k,
	}
end



const function i(j, k, l)	
return {
		Kind = "button",
		Title = j,
		ID = k,
		Options = l,
	}
end




const function j(k, l, m, n)	
return {
		Kind = "switch",
		Title = k,
		ID = l,
		Default = m,
		Options = n,
	}
end




const function k(
	l,
	m,
	n,
	o,
	p
)	
return {
		Kind = "dropdown",
		Title = l,
		ID = m,
		Values = n,
		Default = o,
		Options = p,
	}
end



const function l(
	m,
	n,
	o,
	p,
	q,
	r
)	
return {
		Kind = "slider",
		Title = m,
		ID = n,
		Min = o,
		Max = p,
		Default = q,
		Options = r,
	}
end


const function m(
	n,
	o,
	p,
	q
)	
return {
		Kind = "textbox",
		Title = n,
		ID = o,
		Default = p,
		Options = q,
	}
end


const function n(
	o,
	p,
	q,
	r
)	
return {
		Kind = "colorpicker",
		Title = o,
		ID = p,
		Default = q,
		Options = r,
	}
end

return {
	Tab = d,
	NavBar = e,
	Folder = f,
	Space = g,
	Label = h,
	Button = i,
	Switch = j,
	Dropdown = k,
	Slider = l,
	TextBox = m,
	ColorPicker = n,
}
end a.A=function()local c=a.cache.A if not c then c={c=b()}a.cache.A=c end return c.c end end do local function b()
const c = a.A()

return c.Tab("Home", "rbxassetid://10723415903", {
	c.Folder("Home", {
		c.Label("Uptime: 00:00:00", "uptime"),
		c.Label("Server Uptime: 00:00:00", "server_uptime"),
		c.Label("Session Honey: 0?", "session_honey"),
		c.Label("Honey Per Hour: 0?", "honey_per_hour"),
		c.Button("Reset stats", "reset_stats"),
	}, { Enabled = true }),

	c.Folder("Credits", {
		c.Label"Script by chris12089",
		c.Label"Dashboard by rosegoldisntgay",
		c.Label"Thanks to everyone who donated!",
		c.Button("Copy Discord", "discord_copy"),
	}, { Right = true, Enabled_D = true }),
})
end a.B=function()local c=a.cache.B if not c then c={c=b()}a.cache.B=c end return c.c end end do local function b()
const c = a.A()
const d = a.i()
const e = a.d()
.IsBeesmas

return c.Tab("Farming", "rbxassetid://10723407389", {
	c.NavBar("Features", {
		c.Folder("Farming", {
			c.Dropdown("Field", "field", nil, "Dandelion Field", {
				Field = true,
				Values = d.List,
			}),
			c.Switch("Autofarm", "autofarm", false),
		}, { Enabled = true }),

		c.Folder("Face Settings", {
			c.Switch("Face Balloons During Tidal Surge", "face_balloons", false),
			c.Switch("Face Golden Balloons During Tidal Surge", "face_gballoons", false),

			c.Switch("Face Bubbles", "face_bubbles", false),
			c.Switch("Face Golden Bubbles", "face_gbubbles", false),

			c.Switch("Face Blooms", "face_blooms", false),
			c.Switch("Face Center", "face_center", false),

			c.Switch("Face Direction", "face_direction", false),
			c.Dropdown("Direction To Face", "face_direction_dir", { "North", "West", "South", "East" }, "North", {
				ShowIf = { Id = "face_direction" },
			}),

			c.Switch("Face Fires", "face_fires", false),
			c.Switch("Refresh Flames", "face_refresh", false, { Indent = true }),
			c.Dropdown("Face Method", "face_method", { "Shift Lock", "BodyGyro" }, "Shift Lock"),
		}, { Right = true, Enabled_D = true }),

		c.Folder("Guiding Star Settings", {
			c.Switch("Farm Guiding Star", "guiding", false),
			c.Dropdown(
				"Allowed Fields",
				"guidingfieldsbl",
				d.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true, Width = 250 }
			),
		}, { Enabled_D = true }),

		c.Folder("Follow Player", {
			c.Label"This will not work if both are true:", 
			c.Label"- Hide other players is enabled",
			c.Label"- Websocket is disabled",

			c.Dropdown("Follow Player", "follow", nil, "None", { Start = "None" }),
			c.Dropdown(
				"Allowed Fields",
				"follow_fields_bl",
				d.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			c.Switch("Place Sprinkler Only", "follow_sprinkler_only", false),
		}),

		c.Folder("Badges", {
			c.Switch("Farm Badges", "badges", false),
			c.Dropdown(
				"Allowed Badges",
				"badges_bl",
				d.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			c.Dropdown("Priority", "badges_prio", {
				"Highest Level",
				"Lowest Level",
				"Lowest Pollen Needed",
			}, "Lowest Pollen Needed"),
			c.Switch("Auto Claim Badges", "badges_claim", false),
		}),
	}),
	c.NavBar("Tokens", {
		c.Folder("Tokens", {
			c.Switch("Farm Digital Smiley", "smiley", true, { Settings = "smiley_open" }),
			c.Switch("Farm Digital Duped Tokens", "duped_tokens", false, { Settings = "duped_tokens_open" }),

			c.Switch("Farm Honey Tokens", "honey_tokens", false),
			c.Button("Configure Token Priority", "priority_tokens_open"),
		}, { Enabled = true }),

		c.Folder("Farm Settings", {
			c.Switch("Auto Gummy Star", "gummy_star", true),

			c.Switch("Farm Blooms", "blooms", false),
			c.Switch("Farm Petals", "petals", true),

			c.Switch("Farm Fuzz Bombs", "fuzzbombs", false),
			c.Switch("Farm Leaves", "leaves", false),
			c.Switch("Farm Marks", "marks", false),

			c.Switch("Farm Under Clouds", "clouds", true),
			c.Switch("Farm Under Balloons", "balloons", false),
		}, { Right = true, Enabled_D = true }),

		c.Folder("Red", {
			c.Switch("Auto Scorching Star (0 = no limit)", "scorching", true),
			c.Slider("Maximum Scorching Score", "scorching_score", 0, 250, 250, {
				Indent = true,
				ShowIf = { Id = "scorching" },
			}),

			c.Switch("Auto Line Up X-Flame (When >= 18)", "xflame", false),
			c.Slider("Minimum Scorching Tokens To Line Up", "xflame_tokens", 0, 29, 25, {
				Indent = true,
				ShowIf = { Id = "xflame" },
			}),

			c.Switch("Farm Fires", "flames", false),
			c.Switch("Farm Precise", "precise", true),

			c.Switch("Farm Precise Mark", "precise_mark", true, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
			c.Switch("Stand In Mark To Build Scorching Boost Tokens", "precise_mark_stand", false, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
		}, { Enabled_D = true }),

		c.Folder("Blue", {
			c.Switch("Auto Pop Star", "pop_star", true),
			c.Switch("Farm Bubbles", "bubbles", false),
		}, { Enabled_D = true }),

		c.Folder("Coconuts & Showers", {
			c.Switch("Farm Combo Coconuts", "combo", true),
			c.Switch("Change Field (Alt)", "combo_field", false, { Indent = true }),
			c.Slider("Maximum Combo Amount", "combo_amount", 1, 100, 100),
			c.Label"Set this to 100 to always farm",

			c.Switch("Farm Coconuts", "coconuts", true),
			c.Switch("Farm Showers", "showers", true),
		}, { Right = true, Enabled_D = true }),
	}),

	c.NavBar("Convert", {
		c.Folder("Convert Settings", {
			c.Switch("Convert Honey", "convert_honey", true),
			c.Slider("Convert Honey At", "convert_honey_at", 1, 100, 100, {
				Indent = true,
				ShowIf = { Id = "convert_honey" },
			}),

			c.Switch("Wait Before Converting", "convert_wait", false),
			c.Slider("Time To Wait (seconds)", "convert_wait_time", 1, 60, 15, {
				Indent = true,
				ShowIf = { Id = "convert_wait" },
			}),

			c.Switch("Stand In Precise Crosshair", "convert_precise_stand", true),
			c.Slider("Stand In Precise Crosshair At", "convert_precise_stand_at", 1, 100, 75, {
				Indent = true,
				ShowIf = { Id = "convert_precise_stand" },
			}),

			c.Switch("Stand In Coconut To Convert", "convert_coconut_stand", false),
			c.Slider("Stand In Coconut At", "convert_coconut_stand_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			c.Switch("Use Coconuts", "convert_coconut_use", false, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			c.Slider("Use Coconut At", "convert_coconut_use_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),

			c.Switch("Instant Convert", "convert_instant", false),
			c.Dropdown("Instant Convert Type", "convert_allowed_instants", {
				"Honey Wreath",
				"Micro Converter",
				"Ticket Converters",
				"Whirligig",
			}, nil, { Multiple = true, Width = 250, ShowIf = { Id = "convert_instant" } }),

			c.Switch("Collect Festive Blessing", "convert_festive_gift", false),
			c.Switch("Convert Only When In Field", "convert_field", false),
			c.Switch("Reset When Converting", "convert_reset", false),
		}, { Enabled = true }),

		c.Folder("Balloon Settings", {
			c.Switch("Convert Hive Balloon", "convert_balloon", false),
			c.Slider("Convert Balloon At (blessing minutes)", "convert_balloon_at", 5, 55, 30),
			c.Switch("Use Enzymes For Converting Balloon", "convert_enzymes", false),

			c.Switch("Convert Balloon When Bag Full", "convert_balloon_bag", false),
			c.Switch("Require Max Bubble Bloat", "convert_balloon_bloat", false, {
				Indent = true,
				ShowIf = { Id = "convert_balloon_bag" },
			}),

			c.Switch("Auto Honey Mask For Balloon", "convert_honey_mask", false),
			c.Switch("Auto Honey Mask For Honey Wreath", "convert_honey_mask_wreath", false, {
				ShowIf = { Id = e },
			}),

			
			
			c.Dropdown("Default Mask", "convert_default_mask", {
				"Demon Mask",
				"Diamond Mask",
				"Gummy Mask",
				"Bubble Mask",
				"Fire Mask",
			}, "Diamond Mask", { Width = 250 }),
		}, { Right = true, Enabled_D = true }),

		c.Folder("Beesmas Settings", {
			c.Switch("Maintain Cool Breeze When Converting", "convert_cool_breeze", false),
			c.Switch("Use Snowflake To Convert", "convert_snowflake", false),
			c.Slider("Use Snowflake At", "convert_snowflake_at", 1, 100, 95, {
				Indent = true,
				ShowIf = { Id = "convert_snowflake" },
			}),
		}, { Right = true, Enabled_D = true, ShowIf = { Id = e } }),
	}),

	c.NavBar("Sprouts & Puffs", {
		c.Folder("Sprout Settings", {
			c.Switch("Farm Sprouts", "sprouts_enabled", false),
			c.Dropdown(
				"Allowed Fields",
				"sprouts_fields_bl",
				d.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			c.Dropdown("Sprout Rarity", "sprouts_rarity_bl", {
				"Basic",
				"Rare",
				"Moon",
				"Gummy",
				"Epic+",
			}, nil, { Multiple = true, Blacklist = true }),

			c.Switch("Auto Plant Sprouts", "sprouts_plant", false),
			c.Switch("Day Only", "sprouts_plant_day", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			c.Switch("Night Only", "sprouts_plant_night", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			c.Switch("Collect Tokens", "sprouts_collect", true, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			c.TextBox("Amount To Plant", "sprouts_amount", nil, {
				Number = true,
				Width = 178,
				Indent = true,
				ShowIf = { Id = "sprouts_plant" },
			}),
			c.Label("Amount Left: 0?", "sprouts_left", { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
		}, { Enabled = true }),

		c.Folder("Puffshrooms", {
			c.Switch("Farm Puffshrooms", "puffs_enabled", false),
			c.Switch("High Level Priority", "puffs_high_lvl_priority", false),
			c.Switch("Maintain 100x Blessing", "puffs_maintain", false),
			c.Slider("Minimum Level", "puffs_min_lvl", 1, 30, 1),
			c.Slider("Maximum Level", "puffs_max_lvl", 1, 30, 15),
			c.Slider("Minimum Time (seconds)", "puffs_min_time", 1, 60, 30),

			c.Dropdown("Minimum Rarity", "puffs_min_rarity", {
				"Common",
				"Rare",
				"Epic",
			}, "Common"),

			c.Dropdown(
				"Allowed Fields",
				"puffs_fields_bl",
				d.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			c.Dropdown(
				"Priority Fields",
				"puffs_priority_fields",
				d.AllFields,
				nil,
				{ Field = true, Multiple = true }
			),
		}, { Right = true, Enabled_D = true }),
	}),
})
end a.C=function()local c=a.cache.C if not c then c={c=b()}a.cache.C=c end return c.c end end do local function b()const c = a.A()
const d = a.d()
.IsBeesmas

return c.Tab("Combat", "rbxassetid://10734975692", {
	c.Folder("Combat", {
		
		

		










c.Switch("Auto Stingers", "stingers", false),
		c.Dropdown("Stingers Whitelist", "stingers_wl", {
			"Ant Challenge",
			"Coconut Crab",
			"Commando Chick",
			"King Beetle",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
			"Tunnel Bear",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "stingers" } }),

		c.Switch("Auto Star Saw", "starsaw", false),
		c.Dropdown("Star Saw Whitelist", "starsaw_wl", {
			"Ant Challenge",
			"Commando Chick",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "starsaw" } }),
	}, { Enabled = true }),

	c.Folder("Boss Timers", {
		c.Label"Commando Chick: 0?",
		c.Label"Coconut Crab: 0?",
		c.Label"Tunnel Bear: 0?",
		c.Label"King Beetle: 0?",
		c.Label"Stump Snail: 0?",
	}, { Right = true, Enabled_D = true }),

	c.Folder("Bosses", {
		c.Switch("Wait For Baby Love", "baby_love", false),
		c.Switch("Farm Baby Love", "baby_love_farm", false, { Indent = true }),
		c.Switch("Auto Kill Tunnel Bear", "tunnel_bear", false),
		c.Switch("Auto Kill King Beetle", "king_beetle", false),
		c.Switch("Auto King Beetle Amulet", "amulet_kb", false),
		c.Switch("Auto Keep Old", "amulet_kb_old", false),
		c.Button("Configure Amulet", "amulet_kb_open"),
	}),

	c.Folder("Monsters", {
		c.Switch("Auto Avoid Mobs", "avoid_mobs", true),
		c.Switch("Auto Kill Aphid", "aphid", true),
		c.Switch("Auto Kill Ladybug", "ladybug", false),
		c.Switch("Auto Kill Rhino Beetle", "beetle", false),
		c.Switch("Auto Kill Spider", "spider", false),
		c.Switch("Auto Kill Mantis", "mantis", false),
		c.Switch("Auto Kill Scorpion", "scorpion", false),
		c.Switch("Auto Kill Werewolf", "werewolf", false),
	}),

	c.Folder("Vicious Bee", {
		c.Switch("Auto Kill Vicious Bee", "vicious", false),
		c.Switch("Daily Reward Only", "vicious_daily", false, { Indent = true }),
		c.Switch("Gifted Vicious Only", "vicious_gifted", false, { Indent = true }),
		c.Switch("Ignore Daily If Gifted", "vicious_ignore", false, { Indent = true }),
		c.Slider("Min Level", "vicious_min", 1, 12, 1),
		c.Slider("Max Level", "vicious_max", 1, 12, 12),
	}),

	c.Folder("Windy Bee", {
		c.Label"This is not done yet",
		c.Switch("Auto Kill Windy Bee", "windy", false),
		c.Slider("Min Level", "windy_min", 1, 25, 1),
		c.Slider("Max Level", "windy_max", 1, 25, 25),
		c.Switch("Stop Farming Degraded Loot", "windy_degrade", false),
		c.Slider("Max Daily Kills", "windy_max_kills", 1, 20, 5),
		c.Switch("Auto Donate Cloud Vials", "vials_donate", false, { Tooltip = "Auto toys also needs to be enabled" }),
		c.Slider("Min Amount To Donate", "vials_min", 1, 10, 5),
	}, { Right = true }),

	c.Folder("Coconut Crab", {
		c.Switch("Auto Kill Coconut Crab", "crab", false),
		c.Switch("Auto Oil", "crab_oil", false),
	}),

	
	

	




c.Folder("Mondo Chick", {
		c.Switch("Auto Kill Mondo Chick", "mondo", false),
		c.Switch("Collect Mondo Chick Loot", "mondo_loot", false),
		c.Slider("Time To Kill Mondo Chick At (minutes)", "mondo_time", 1, 15, 15),
		c.Switch("Prepare To Kill Mondo Chick", "mondo_prep", false),
		c.Slider("Time Before Spawning (seconds)", "mondo_prep_time", 1, 60, 20),
	}),

	c.Folder("Stump Snail", {
		c.Switch("Train Stump Snail", "snail", false),
		c.Switch("Auto Shell Amulet", "amulet_snail", false),
		c.Switch("Auto Keep Old", "amulet_snail_old", false),
		c.Button("Configure Amulet", "amulet_snail_open"),
	}, { Right = true }),

	c.Folder("Ant Challenge", {
		c.Switch("Auto Ant Challenge", "ant", false),
		c.Switch("Auto Buy Ant Pass", "ant_buy_pass", false),
		c.Switch("Auto Ant Amulet", "amulet_ant", false),
		c.Switch("Auto Keep Old", "amulet_ant_old", false),
		c.Button("Configure Amulet", "amulet_ant_open"),
	}, { Right = true }),

	c.Folder("Beesmas", {
		c.Switch("Auto Snowbear", "snowbear", false),
		c.Switch("Auto Robo Party", "roboparty", false),
		c.Switch("Auto Spawn Robo Party", "roboparty_spawn", false),
		c.Dropdown("Mobs To Kill", "roboparty_mobs_bl", {
			"Party Cogmower",
			"Party Cogturret",
			"Party Mechsquito",
			"Party Mega Mechsquito",
		}, nil, { Multiple = true, Blacklist = true }),
	}, { Right = true, ShowIf = { Id = d } }),
})
end a.D=function()local c=a.cache.D if not c then c={c=b()}a.cache.D=c end return c.c end end do local function b()
const c = a.A()
const d = a.i()
const e = a.d()
.IsBeesmas

return c.Tab("Quests", "rbxassetid://10709781824", {
	c.Folder("Quests", {
		c.Switch("Auto Complete Quests", "quest_enabled", false),
		c.Dropdown("Auto Claim Quests", "quest_claim", {
			"Bee Bear",
			"Black Bear",
			"Brown Bear",
			"Bucko Bee",
			"Dapper Bear",
			"Honey Bee",
			"Mother Bear",
			"Onett",
			"Panda Bear",
			"Polar Bear",
			"Riley Bee",
			"Science Bear",
			"Spirit Bear",
		}, nil, { Multiple = true }),
	}, { Enabled = true }),

	c.Folder("Quest Settings", {
		c.Dropdown(
			"Best Blue Field",
			"quest_best_blue_field",
			nil,
			"Auto",
			{ Field = true, Start = "Auto", Width = 250, Values = d.ListBlue }
		),
		c.Dropdown(
			"Best Red Field",
			"quest_best_red_field",
			nil,
			"Auto",
			{ Field = true, Start = "Auto", Width = 250, Values = d.ListRed }
		),
		c.Dropdown(
			"Best White Field",
			"quest_best_white_field",
			nil,
			"Auto",
			{ Field = true, Start = "Auto", Width = 250, Values = d.ListWhite }
		),

		c.Dropdown("Goo Method", "quest_goo_method", {
			"Passive",
			"Gumdrops",
		}, "Gumdrops"),

		c.Switch("Do Xmas Quests", "quest_xmas", false, { ShowIf = { Id = e } }),
		c.Switch("Prioritise Xmas Quests", "quest_xmas_prio", false, { ShowIf = { Id = e } }),
		c.Switch("Farm Pollen", "quest_pollen", true),
		c.Switch("Farm Goo", "quest_goo", true),
		c.Switch("Farm Mobs", "quest_mobs", true),
		c.Switch("Farm Ants", "quest_ants", false, { Tooltip = "This uses the settings in Combat > Ant Challenge" }),
		c.Switch("Farm Rage Tokens", "quest_rage_tokens", true),
		c.Switch("Farm Puffshrooms", "quest_puffs", true),
		c.Switch("Farm Petals", "quest_petals", false),
		c.Switch("Farm Near Blooms", "quest_near_blooms", false, { Indent = true }),
		c.Switch("Do Duped Tokens", "quest_duped_tokens", false),
		c.Switch("Do Wind Shrine", "quest_windshrine", false),
		c.Switch("Do Memory Match", "quest_memory_match", true),
		c.Switch("Share Jelly Beans", "quest_share_beans", false),
		c.Switch("Craft Items", "quest_craft", false),
		c.Switch("Use Items", "quest_items", false),
		c.Switch("Use Toys", "quest_toys", false),
		c.Switch("Use Tools", "quest_tools", false),

		c.Switch("Plant Planters", "quest_planters", false),
		c.Dropdown("Allowed Planters", "quest_allowed_planters", {
			"Paper Planter",
			"Plastic Planter",
			"Candy Planter",
			"Red Clay Planter",
			"Blue Clay Planter",
			"Tacky Planter",
			"Pesticide Planter",
			"Petal Planter",
			"Heat-Treated Planter",
			"Hydroponic Planter",
			"The Planter Of Plenty",
		}, nil, { Planter = true, Multiple = true, Width = 250 }),

		c.Switch("Prioritise Bears", "quest_bear_priority", false),
		c.Button("Configure Bear Priority", "quest_bear_priority_open"),
	}, { Right = true, Enabled_D = true }),

	c.Folder("Main Quest Toggles", {
		c.Switch("Auto Bee Bear", "quest_beebear", false, { ShowIf = { Id = e } }),
		c.Switch("Auto Gummy Bear", "quest_gummybear", false),
		
		
		c.Switch("Auto Black Bear", "quest_blackbear", false),
		c.Switch("Auto Mother Bear", "quest_motherbear", false),
		c.Switch("Auto Panda Bear", "quest_pandabear", false),
		c.Switch("Auto Science Bear", "quest_sciencebear", false),
		c.Switch("Auto Dapper Bear", "quest_dapperbear", false),
		c.Switch("Auto Onett", "quest_onett", false),
		c.Switch("Auto Spirit Bear", "quest_spiritbear", false),
	}),

	c.Folder("Repeatable Quest Toggles", {
		c.Switch("Auto Black Bear", "quest_blackbear2", false),
		c.Switch("Auto Brown Bear", "quest_brownbear", false),
		c.Switch("Auto Bucko Bee", "quest_buckobee", false),
		c.Switch("Auto Riley Bee", "quest_rileybee", false),
		c.Switch("Auto Honey Bee", "quest_honeybee", false),
		c.Switch("Auto Polar Bear", "quest_polarbear", false),
	}),

	c.Folder("Feed Settings", {
		c.Switch("Feed Bees", "quest_feed_bees", false),
		c.Switch("Level Up Bees", "quest_level_bees", false),
		c.Switch("Purchase Treats To Level Up", "quest_treats", false),
		c.Switch("Use Royal Jelly", "quest_rj", false),

		c.Dropdown("Allowed Bees To RJ", "quest_rj_bee_bl", {
			"BasicBee",
			"BomberBee",
			"BraveBee",
			"BumbleBee",
			"CoolBee",
			"HastyBee",
			"LookerBee",
			"RadBee",
			"RascalBee",
			"StubbornBee",
		}, nil, { Multiple = true, Blacklist = true }),
	}, { Right = true }),
})
end a.E=function()local c=a.cache.E if not c then c={c=b()}a.cache.E=c end return c.c end end do local function b()a.a()
const d = a.A()
const e = a.i()

const f = {
	"Paper Planter",
	"Ticket Planter",
	"Sticker Planter",
	"Festive Planter",
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"The Planter Of Plenty",
}

const g = {
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"Petal Planter",
}


const h = { "None" }
for i, j in f do
	table.insert(h, j)
end

const function i(j, k, l)
	if l then
		return d.Dropdown(j, k, nil, "Dandelion Field", { Field = true, Width = 250, Values = e.List })
	end

	return d.Dropdown(j, k, nil, "None", { Field = true, Start = "None", Width = 250, Values = e.List })
end

const function j(k)
	local l = `planters_manual_planter{k}_`
	local m= {
		d.Switch("Auto Harvest", l .. "harvest", false),
		d.Switch("Auto Plant", l .. "plant", false),
	}

	if k == 1 then
		table.insert(m, d.Switch("Farm In Field", "planters_manual_farm_field", false))
	end

	table.insert(m, d.Switch("Don't Harvest Smoking", l .. "ignore_smoking", false))
	table.insert(
		m,
		d.Dropdown("Planter", l .. "planter", f, "Plastic Planter", { Planter = true, Width = 250 })
	)

	for n = 1, 4 do
		table.insert(
			m,
			i(`Field {n}`, l .. "field" .. n, n == 1)
		)
	end

	table.insert(m, d.Switch("Harvest At Percentage", l .. "harvest_at_percentage", true))
	table.insert(m, d.Slider("Harvest At", l .. "harvest_at", 1, 100, 100))
	table.insert(m, d.Switch("Harvest After Time", l .. "harvest_after_time", false))
	table.insert(m, d.Slider("Time To Harvest (hours)", l .. "time_to_harvest", 1, 16, 4))

	return d.Folder(`Planter {k}`, m, {
		ShowIf = { Id = "planters_method", Value = "Manual" },
	})
end

const function k(l)
	local m = `planters_cycles_cycle{l}_`
	local n= {
		d.Switch("Harvest At Percentage", m .. "harvest_at_percentage", true),
		d.Slider("Harvest At", m .. "harvest_at", 1, 100, 100),
		d.Switch("Harvest After Time", m .. "harvest_after_time", false),
		d.Slider("Time To Harvest (hours)", m .. "time_to_harvest", 1, 6, 2),
		d.Switch("Don't Harvest Smoking", m .. "ignore_smoking", false),
	}

	for o = 1, 3 do
		table.insert(n, d.Space(5))
		table.insert(n, d.Label(`Planter {o}`))
		table.insert(
			n,
			d.Dropdown("Planter", m .. "planter" .. o, h, "None", {
				Planter = true,
				Width = 250,
			})
		)
		table.insert(n, i("Field", m .. "field" .. o, true))
	end

	return d.Folder(`Cycle {l}`, n, {
		ShowIf = { Id = "planters_method", Value = "Cycles" },
	})
end

const l = {
	"Comforting",
	"Motivating",
	"Satisfying",
	"Refreshing",
	"Invigorating",
}

return d.Tab("Planters", "rbxassetid://10747362748", {
	d.Folder("Planters", {
		d.Switch("Auto Planters", "planters_enabled", false),
		d.Dropdown("Method", "planters_method", { "Manual", "Nectar", "Cycles" }, "Manual", { Width = 250 }),
	}, { Enabled = true }),

	d.Folder("Planter Timers", {
		d.Label"Planter 1: 0?",
		d.Label"Planter 2: 0?",
		d.Label"Planter 3: 0?",
	}, { Right = true, Enabled_D = true }),

	d.Folder(
		"Nectar",
		(function()
			local m= {
				d.Switch("Farm In Field", "planters_nectar_farm_field", false),
				d.Switch("Don't Harvest Smoking", "planters_nectar_ignore_smoking", false),
				d.Switch("Ignore Field Degradation", "planters_nectar_ignore_field_degradation", true),
				d.Dropdown("Preset", "planters_nectar_preset", { "Blue", "Red", "White", "Custom" }, "Red", {
					Width = 250,
				}),
				d.Dropdown("Allowed Planters", "planters_nectar_allowed_planters", f, nil, {
					Multiple = true,
					Width = 250,
				}),
				d.Dropdown("Allowed Fields", "planters_nectar_fields_bl", e.AllFields, nil, {
					Field = true,
					Multiple = true,
					Blacklist = true,
					Width = 250,
				}),
				d.Switch("Harvest At Percentage", "planters_nectar_harvest_atpercentage", false),
				d.Slider("Harvest At", "planters_nectar_harvest_at", 1, 100, 100),
				d.Switch("Harvest After Time", "planters_nectar_harvest_after_time", true),
				d.Slider("Time To Harvest (hours)", "planters_nectar_time_to_harvest", 1, 6, 2),
			}

			for n, o in l do
				local p = string.lower(o)
				table.insert(m, d.Switch(`Farm {o} Nectar`, `planters_nectar_{p}`, false))
				table.insert(m, d.Slider("Priority", `planters_nectar_{p}_p`, 1, 5, n))
				table.insert(m, d.Slider("Minimum (hours)", `planters_nectar_{p}_min`, 1, 24, 16))
			end

			table.insert(m, d.Label"Priority 1 is more important")
			return m
		end)(),
		{
			ShowIf = { Id = "planters_method", Value = "Nectar" },
			Enabled_D = true,
		}
	),

	d.Folder("Monthly Rewards", {
		d.Label"This is not done yet",
		d.Switch("Auto Monthly Rewards", "planters_rewards_enabled", false),
		d.Switch("Farm Swirled Wax", "planters_rewards_swirled", false),
		d.Dropdown("Swirled Wax Planters", "planters_rewards_swirled_p", g, nil, {
			Planter = true,
			Multiple = true,
		}),
		d.Switch("Farm Caustic Wax", "planters_rewards_caustic", false),
		d.Dropdown("Caustic Wax Planters", "planters_rewards_caustic_p", g, nil, {
			Planter = true,
			Multiple = true,
		}),
		d.Button("Configure Rewards", "planters_rewards_open"),
		d.Button("Print Timers", "planters_rewards_print_timers"),
	}, { Right = true, Enabled_D = true }),

	j(1),
	j(2),
	j(3),
	k(1),
	k(2),
	k(3),
	k(4),
	k(5),
})
end a.F=function()local c=a.cache.F if not c then c={c=b()}a.cache.F=c end return c.c end end do local function b()
const c = a.A()
const d = a.i()
const e = a.d()
.IsBeesmas

return c.Tab("Toys", "rbxassetid://10747361919", {
	c.Folder("Toys", {
		c.Switch("Auto Toys", "toys_enabled", false),
		c.Switch(
			"Allow Gather Interrupt",
			"toys_interrupt",
			true,
			{ Tooltip = "If to stop farming when planters or other things are ready" }
		),
		c.Dropdown("Gather Interrupt Whitelist", "toys_int_wl", {
			"Combat",
			"Planters",
			"Quests",
			"Toys",
		}, nil, { Multiple = true, Width = 250 }),
	}, { Enabled = true }),

	c.Folder("Miscellaneous", {
		c.Switch("Auto Honeystorm", "honeystorm", false),
		c.Switch("Auto Wealth Clock", "wealth_clock", false),
		c.Switch("Auto Sprout Summoner", "sprout_summoner", false),
		c.Switch("Auto Meteor Shower", "meteor", false, { Cannon = true }),
	}, { Right = true, Enabled_D = true }),

	c.Folder("Boosters", {
		c.Switch("Auto Boosters", "boosters_enabled", false),
		c.Switch(
			"Require Field Booster",
			"boosters_required",
			false,
			{ Tooltip = "Requires a field booster before using any other boosters" }
		),
		c.Dropdown(
			"Allowed Fields",
			"boosters_fields_bl",
			nil,
			{},
			{ Field = true, Multiple = true, Blacklist = true, Values = d.List }
		),
		c.Dropdown("Allowed Boosters", "boosters_allowed", {
			"Field Booster",
			"Blue Field Booster",
			"Red Field Booster",
			"Loaded Dice",
			"Smooth Dice",
			"Field Dice",
			"Glitter",
		}, nil, { Multiple = true }),

		c.Slider("Minimum Field Boost To Farm", "boosters_min", 1, 4, 1),
		c.Slider("Wanted Field Boost", "boosters_wanted", 1, 4, 1),
		c.Slider("Min Time Left To Roll Dice", "boosters_dice_time", 0, 120, 90),
	}),

	c.Folder("Beesmas", {
		c.Switch("Auto Beesmas Feast", "beesmas_feast", false, { ShowIf = { Id = e } }),
		c.Switch("Auto Candles", "candles", false),
		c.Switch("Auto Gingerbread House", "gingerbread_house", false),
		c.Switch("Auto Onett's Lid Art", "onett_lid_art", false),
		c.Switch("Auto Samovar", "samovar", false),
		c.Switch("Auto Stockings", "stockings", false),
		c.Switch("Auto Snow Machine", "snow_machine", false),
		c.Button("Check Gingerbread House", "check_gingerbread_house"),
	}, { Right = true }),

	c.Folder("Gummy Beacon", {
		c.Switch("Auto Gummy Beacon", "gummy_beacon", false),
		c.Switch("Auto Activate", "gummy_beacon_activate", false),
		c.Dropdown(
			"Allowed Fields",
			"gummy_beacon_fields_bl",
			nil,
			{},
			{ Field = true, Multiple = true, Blacklist = true, Values = d.List }
		),
	}, { Right = true }),

	c.Folder("Dispensers", {
		c.Switch("Auto Blueberry Dispenser", "dispenser_blueberry", false, { Group = true }),
		c.Switch("Auto Honey Dispenser", "dispenser_honey", false, { Group = true }),
		c.Switch("Auto Strawberry Dispenser", "dispenser_strawberry", false, { Group = true }),
		c.Switch("Auto Treat Dispenser", "dispenser_treat", false, { Group = true }),
		c.Switch("Auto Coconut Dispenser", "dispenser_coconut", false),
		c.Switch("Auto Ant Pass Dispenser", "dispenser_antpass", false),
		c.Switch("Auto Robo Pass Dispenser", "dispenser_robopass", false),
		c.Switch("Auto Royal Jelly Dispenser", "dispenser_royaljelly", false, { Cannon = true }),
		c.Switch("Auto Glue Dispenser", "dispenser_glue", false),
	}),

	c.Folder("Memory Match", {
		c.Switch("Auto Memory Match", "memorymatch_basic", false),
		c.Switch("Auto Mega Memory Match", "memorymatch_mega", false),
		c.Switch("Auto Night Memory Match", "memorymatch_night", false),
		c.Switch("Auto Extreme Memory Match", "memorymatch_extreme", false),
		c.Switch("Auto Winter Memory Match", "memorymatch_winter", false, { ShowIf = { Id = e } }),
		c.Button("Configure Item Blacklist", "memorymatch_bl_open"),
	}),

	c.Folder("Wind Shrine", {
		c.Switch("Auto Wind Shrine", "windshrine", false),
		c.Switch("Farm Winds", "winds_farm", false),
		c.Dropdown(
			"Allowed Fields",
			"winds_fields_bl",
			nil,
			{},
			{ Field = true, Multiple = true, Blacklist = true, Values = d.List }
		),
		c.TextBox("Item Name", "windshrine_item", "Gumdrops", { Width = 200 }),
		c.TextBox("Amount", "windshrine_amount", 1, { Width = 200, Number = true }),
		c.Button("Check Favour", "windshrine_check_favour"),
	}),

	c.Folder("Materials", {
		c.Switch("Auto Materials", "materials", false),
		c.Button("Configure Materials", "materials_open"),
	}),

	c.Folder("Stickers", {
		c.Switch("Auto Sticker Stacker", "stacker", false),
		c.Switch("Use Tickets If No Sticker", "stacker_tickets", true),
		c.Button("Configure Stickers", "sticker_stacker_open"),

		c.Switch("Auto Discard Stickers", "stacker_discard", false, {
			Confirm = "Permanently discard unplaced stickers selected in Configure Stickers (Discard)?",
		}),
		c.Button("Configure Stickers", "sticker_discard_open"),

		c.Switch("Auto Sticker Printer", "printer", false),
		c.Dropdown("Egg Types", "printer_eggs", {
			"Basic Egg",
			"Silver Egg",
			"Gold Egg",
			"Diamond Egg",
			"Mythic Egg",
			"Star Egg",
			"Gifted Silver Egg",
			"Gifted Gold Egg",
			"Gifted Diamond Egg",
			"Gifted Mythic Egg",
		}, nil, { Multiple = true }),
	}),

	c.Folder("Progression", {
		c.Label"Documentation and hive features are not done yet",
		c.Label"Default route is blue.",

		c.Switch("Auto Progression", "prog", false),
		c.TextBox("Import Route", "prog_import", nil, { Clear = true, Width = 200 }),
		c.Button("Export Route", "prog_export"),
		c.Button("Reset Route", "prog_reset"),
		c.Space(10),

		c.Label("Next hive slot: 0?", "prog_next_slot"),
		c.Label("Next item: ?", "prog_next_item"),
		c.Label("Requirements: ?", "prog_reqs"),
	}),

	c.Folder("Dapper Bear Shop", {
		c.Switch("Auto Buy Beequips", "dapper", false),
		c.Slider("Allowed Slots", "dapper_slots", 1, 5, 5),
		c.Button("Beequips To Buy", "bqs_buy_open"),

		c.Switch("Auto Delete Beequips", "bq_del", false),
		c.Button("Configure Delete", "bqs_del_open"),

		c.Switch("Show Real Potential", "bq_real_pot", false),
		c.Switch("Show Wax Predictor", "bq_wax_predictor", false),
	}, { Right = true }),

	c.Folder("Nectar Condenser", {
		c.Switch("Auto Nectar Condenser", "condenser", false),
		c.Dropdown("Nectars", "condenser_nectars", {
			"Comforting",
			"Motivating",
			"Satisfying",
			"Refreshing",
			"Invigorating",
		}, nil, { Multiple = true }),
	}, { Right = true }),

	
	

	



c.Folder("Auto Star Amulet", {
		c.Switch(
			"Auto Star Amulet",
			"star_amulet",
			false,
			{ Cannon = true, Tooltip = "This will stop after finding an amulet to replace" }
		),
		c.Switch("Roll Double Passive", "star_amulet_double", false),
		c.Button("Configure Amulet (Star)", "star_amulet_open"),
		c.Space(5),

		c.Label("Available Rolls: 0?", "star_amulet_rolls"),
		c.Button("Refresh Available Rolls", "star_amulet_refresh"),
	}, { Right = true }),

	c.Folder("Hive", {
		c.Button("Select Position (Bee)", "hive_bee_open"),
		c.Switch("Auto Gifted Basic Bee", "hive_gifted_basic", false, { Bee = true }),
		c.Switch("Purchase Basic Eggs", "hive_buy_eggs", true),
		c.Slider("Amount To Purchase (Eggs)", "hive_eggs_amount", 5, 100, 10, { Step = 5 }),
		c.Switch("Purchase Royal Jelly", "hive_buy_rj", true),
		c.Slider("Amount To Purchase (RJ)", "hive_rj_amount", 10, 100, 100, { Step = 10 }),
		c.Switch("Buy All At Once", "hive_buy_all", false),

		
		c.Label"Warning: Buying all at once using custom amounts that are not possible in the game (basic eggs >1) could be detected, use at your own risk",
		c.Space(10),

		c.Switch("Auto Royal Jelly", "hive_rj", false, { Bee = true }),
		c.Switch("Stop On Any Gifted", "hive_rj_stop_gifted", false),
		c.Dropdown("Bee Types (RJ)", "hive_rj_bee_types", nil, nil, { Multiple = true }),
		c.Dropdown("Stop On Bee Rarity", "hive_rj_rarity", {
			"Any Common",
			"Any Rare",
			"Any Epic",
			"Any Legendary",
			"Any Mythic",
		}, nil, { Multiple = true }),
		c.Space(10),

		c.Switch("Auto Mutations", "hive_mutations", false, { Bee = true }),
		c.Switch("Use Neonberry", "hive_neonberry", true),
		c.Dropdown("Feed Type", "hive_feed_type", { "Bitterberry", "Royal Jelly" }, "Bitterberry"),
		c.Slider("Feed Amount", "hive_feed_amount", 1, 200, 50),
		c.Dropdown("Bee Types", "hive_mutations_bee_types", nil, nil, { Multiple = true }),
		c.Button("Configure Mutations", "hive_mutations_open"),
		c.Space(10),

		c.Switch("Auto Level Up Hive", "hive_lvl_up", false),
		c.Switch("Auto Buy Treats", "hive_buy_treats", false),
		c.Switch("Buy All At Once (Level)", "hive_lvl_up_buy_all", false),
		c.Slider("Target Level", "hive_target_lvl", 2, 25, 10),

		c.Label("Honey Needed: 0?", "hive_honey_needed"),
		c.Button("Refresh Honey", "hive_refresh_honey"),
	}, { Right = true }),
})
end a.G=function()local c=a.cache.G if not c then c={c=b()}a.cache.G=c end return c.c end end do local function b()
const c = a.A()
const d = a.i()

return c.Tab("RBC", "rbxassetid://113324128574355", {
	c.Folder("Robo Bear Challenge", {
		c.Switch("Auto RBC", "rbc_enabled", false),
		c.Dropdown("Preset", "rbc_preset", {
			"Blue",
			"Red",
			"White",
		}, "Red"),
		c.Dropdown("Drives To Buy", "rbc_buy_drives", {
			"Blue",
			"Red",
			"White",
			"Glitched",
		}, nil, { Drives = true, Multiple = true }),
		c.Switch("Quit When Reached Round", "rbc_quit_at_round", false),
		c.Switch(
			"Disable RBC When Reached Round",
			"rbc_disable_at_round",
			false,
			{ Tooltip = "This is useful for when you want to do the next round manually" }
		),
		c.Slider("Minimum Round", "rbc_disable_at_round_min", 4, 25, 15),
		c.Switch("Auto Buy Robo Pass", "rbc_buy_pass", false),
		c.Slider("Purchase Cooldown (mins)", "rbc_pass_cooldown", 0, 120, 0),
		c.Switch("Maintain 10x Precision", "rbc_precise", false, { Remote = true }),
		c.Slider("Minimum Round (Precision)", "rbc_precise_min", 1, 15, 5),
		c.Switch("Reroll Bees For Digital", "rbc_reroll_bees", false),
		c.Slider("Maximum Rerolls (Bees)", "rbc_reroll_bees_max", 0, 5, 2),
		c.Switch("Kill Gold Cogmowers", "rbc_gold_cog", true),
		c.Slider("Maximum Round (Gold Cog)", "rbc_gold_cog_max", 1, 22, 6),
		c.Switch("Auto Use Materials", "rbc_materials", false),
		c.Button("Configure Materials (RBC)", "rbc_materials_open"),
		c.Button("Configure Bee Priority", "rbc_beepriority_open"),
	}, { Enabled = true }),

	c.Folder("Toys", {
		c.Switch("Auto Boosters", "rbc_boosters", false),
		c.Switch("Only Use Boosters During RBC", "rbc_booster_srbc", false, { Indent = true }), 
		c.Slider("Minimum Round (Boosters)", "rbc_boosters_round", 1, 25, 20),
		c.Switch("Auto Sticker Stacker", "rbc_stacker", false),
		c.Switch("Only Use Stacker During RBC", "rbc_stacker_rbc", false, { Indent = true }), 
		c.Slider("Minimum Round (Stacker)", "rbc_stacker_round", 1, 25, 20),
	}, { Enabled_D = true }),

	c.Folder("Quest Settings", {
		c.Dropdown(
			"Best Blue Field",
			"rbc_best_blue_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = d.ListBlue }
		),
		c.Dropdown(
			"Best Red Field",
			"rbc_best_red_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = d.ListRed }
		),
		c.Dropdown(
			"Best White Field",
			"rbc_best_white_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = d.ListWhite }
		),
		c.Dropdown("Goo Method", "rbc_goo_method", { "Passive", "Gumdrops" }, "Gumdrops"),
		c.Switch("Auto Homepage", "rbc_homepage", false),
		c.Slider("Minimum Level (Homepage)", "rbc_homepage_min", 1, 10, 1),
		c.Switch("Choose Highest Cog Quest", "rbc_highest_cog", false),
		c.Switch("Allow Convert Quests", "rbc_cog_convert", false, { Indent = true }),
		c.Slider("Maximum Round For Cog Quest", "rbc_cog_max_round", 1, 15, 9),

		c.Switch("Reroll If Hive Color Not Met", "rbc_reroll_quests", false),
		c.Slider("Minimum Round For Reroll", "rbc_reroll_quests_min", 4, 25, 10),
	}, { Right = true, Enabled_D = true }),

	c.Folder("Upgrade Settings", {
		c.Switch("Buy Cog Upgrades", "rbc_cog_upgrades", true),
		c.Switch("Reroll After Buying", "rbc_reroll_upgrades", false),
		c.Slider("Maximum Rerolls (Upgrades)", "rbc_reroll_upgrades_max", 0, 5, 2),
		c.Switch("Buy Custom Upgrades", "rbc_upgrades", false),
		c.Button("Configure Upgrades", "rbc_upgrades_open"),
	}, { Right = true }),

	c.Folder("Equipment Settings", {
		c.Switch("Auto Equip Mask", "rbc_mask", false),
		c.Slider("Minimum Round (Mask)", "rbc_mask_min_round", 4, 25, 5),
		c.Dropdown(
			"Best Blue Mask",
			"rbc_blue_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Diamond Mask",
			{ Width = 250 }
		),
		c.Dropdown(
			"Best Red Mask",
			"rbc_red_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Demon Mask",
			{ Width = 250 }
		),
		c.Dropdown(
			"Best White Mask",
			"rbc_white_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Gummy Mask",
			{ Width = 250 }
		),
		c.Switch("Auto Equip Tool", "rbc_tool", false),
		c.Slider("Minimum Round (Tool)", "rbc_tool_min_round", 4, 25, 4),
		c.Dropdown(
			"Best Blue Tool",
			"rbc_blue_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Tide Popper",
			{ Width = 250 }
		),
		c.Dropdown(
			"Best Red Tool",
			"rbc_red_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Dark Scythe",
			{ Width = 250 }
		),
		c.Dropdown(
			"Best White Tool",
			"rbc_white_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Gummyballer",
			{ Width = 250 }
		),
	}, { Right = true }),

	c.Folder("Amulet Settings", {
		c.Switch("Auto Cog Amulet", "amulet_cog", false),
		c.Switch("Auto Keep Old", "amulet_cog_old", false),
		c.Button("Configure Amulet (Cog)", "amulet_cog_open"),
	}, { Right = true }),
})
end a.H=function()local c=a.cache.H if not c then c={c=b()}a.cache.H=c end return c.c end end do local function b()
const c = a.A()

return c.Tab("Webhook", "rbxassetid://10723426722", {
	c.Folder("Webhook", {
		c.Switch("Enable Webhook", "webhook", false),
		c.TextBox("Webhook URL", "webhook_url", ""), 
		c.Slider("Webhook Interval (minutes)", "webhook_interval", 1, 60, 5),
		c.Button("Send Test", "webhook_test"),
	}, { Enabled = true }),

	c.Folder("Webhook Settings", {
		c.Switch("Send Balloon Pollen", "webhook_balloon", true),
		c.Switch("Send Nectars", "webhook_nectars", true),
		c.Switch("Send Planters", "webhook_planters", true),
		c.Switch("Send Items", "webhook_items", true),
		c.Switch("Send Console", "webhook_console", false),
		c.Switch("Send Quest Done", "webhook_quest_done", false),
		c.Switch("Send Stickers", "webhook_stickers", false),
		c.Switch("Send Beequips", "webhook_beequips", false),
		c.Switch("Send Digital Bee Drives", "webhook_drives", true),
		c.Switch("Send Dapper Bear Shop", "webhook_dappershop", true),
		c.Switch("Send Disconnect", "webhook_disconnect", false),
		c.TextBox("Disconnect Ping ID", "webhook_disconnect_id", ""),
	}, { Right = true, Enabled_D = true }),

	c.Folder("Graph Settings", {
		c.Switch("Enabled", "webhook_graph", false),
		c.TextBox("Webhook URL", "webhook_graph_url", ""),
		c.Button("Send Test (Graph)", "webhook_graph_test"),
	}),

	c.Folder("Dashboard", {
		c.Switch("Enable Dashboard", "dashboard", false),
		c.TextBox("API Key", "dashboard_key", ""),
		c.Button("Copy Link", "dashboard_copy"),
	}),
})
end a.I=function()local c=a.cache.I if not c then c={c=b()}a.cache.I=c end return c.c end end do local function b()
const c = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
const d = "rbxassetid://10734950309"
const e = "rbxassetid://10709812485"

local f = Color3.fromRGB(41, 74, 122)
const g = f

const h = Color3.fromRGB(21, 22, 23)
const i = Color3.fromRGB(27, 27, 29)
const j = Color3.fromRGB(30, 30, 30)
const k = Color3.fromRGB(33, 33, 33)
const l = Color3.fromRGB(42, 42, 42)
const m = Color3.fromRGB(52, 53, 56)
const n = Color3.fromRGB(65, 67, 71)

const function o(p, q)
	const r = Instance.new"UICorner"	
r.CornerRadius = UDim.new(0, q)
	r.Parent = p
	return r
end

const function p(q, r)
	const s = Instance.new"UIListLayout"	
s.SortOrder = Enum.SortOrder.LayoutOrder
	s.Padding = UDim.new(0, r)
	s.Parent = q
	return s
end










const function q(r, s)
	const t = Instance.new"UIPadding"	
if s.Top then    t.PaddingTop = UDim.new(0, s.Top) end
	if s.Bottom then t.PaddingBottom = UDim.new(0, s.Bottom) end
	if s.Left then   t.PaddingLeft = UDim.new(0, s.Left) end
	if s.Right then  t.PaddingRight = UDim.new(0, s.Right) end
	t.Parent = r
	return t
end


const function r(s, t)	
return UDim2.fromOffset(
		math.max(8, (s.X - t.X) / 2),
		math.max(8, (s.Y - t.Y) / 2)
	)
end

const s

= setmetatable({}, { __mode = "k" })

const function t(u)
	u.BackgroundColor3 = f
	s[u] = true

	u.Destroying:Once(function()
		s[u] = nil
	end)
end

const function u(v)
	if v ~= f then
		f = v

		for w in s do
			w.BackgroundColor3 = v
		end
	end
end

return {
	Indicator = c,
	SettingsIcon = d,
	IndentIcon = e,

	OriginalColor = g,
	BackgroundColor = h,
	ModalBackgroundColor = i,
	TabsBackColor = j,
	ModalTabsBackColor = k,
	FolderColor = l,
	ObjectColor = m,
	ObjectLightColor = n,

	MainColor = function()
		return f
	end,

	SetMainColor = u,
	BindMainColor = t,

	AddCorner = o,
	AddListLayout = p,
	AddPadding = q,
	CenteredPosition = r,

	Tween08 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween10 = TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween12 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween16 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	LayoutTween = TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
}
end a.J=function()local c=a.cache.J if not c then c={c=b()}a.cache.J=c end return c.c end end do local function b()
const c = a.A()
const d = a.J()

return c.Tab("Settings", d.SettingsIcon, {
	c.Folder("Movement", {
		c.Switch("Use Red Cannon", "cannon", false),
		c.Switch("Use Jump Shortcuts", "jump_shortcuts", false),
	}, { Enabled = true }),

	c.Folder("Settings", {
		c.Switch("Anonymous Mode", "anonymous", false, {
			Tooltip = "This hides names at hives and alerts (client side)",
		}),
		c.Switch("Auto Rejoin", "auto_rejoin", false),
		c.Switch("Enable Websocket", "enable_websocket", true, {
			Confirm = "This will disable graphs and live field updates when following other atlas players.",
			ConfirmOn = "Disable",
		}),
		c.Button("Open Changelogs", "changelogs_open"),
	}, { Enabled_D = true }),

	c.Folder("User Interface", {
		c.Switch("Slider Text Boxes", "slider_text_boxes", false),
		c.Switch("Mobile Toggle Button", "mobile_toggle", false),
		c.Switch("Start Minimized", "start_minimized", false, { Indent = true, ShowIf = { Id = "mobile_toggle" } }),

		c.TextBox("Window Title", "window_title", ""),
		c.TextBox("Window Background", "window_background", ""),
		c.TextBox("Window Scale", "window_scale", nil, { Number = true }),
		c.ColorPicker("Configure Color", "color", `#{d.OriginalColor:ToHex()}`),
	}, { Enabled_D = true }),

	c.Folder("Anti Lag", {
		c.Switch("Hide Tokens", "hide_tokens", false),
		c.Switch("Only Hide Honey Tokens", "hide_honey_tokens", false, { Indent = true }),

		c.Switch("Hide Particles", "hide_particles", false),
		c.Dropdown("Hidden Particles", "hide_particles_bl", {
			"Precise Targets",
			"Combo Coconuts",
			"Coconuts",
			"Bubbles",
			"Showers",
			"Star Saw",
		}, nil, { Multiple = true, Blacklist = true, Width = 250 }),

		c.Switch("Hide Duped Tokens", "hide_duped_tokens", false),
		c.Switch("Hide Blooms", "hide_blooms", false),
		c.Switch("Hide Marks", "hide_marks", false),
		c.Switch("Hide Bees", "hide_bees", false),
		c.Switch("Hide Flowers", "hide_flowers", false),
		c.Switch("Destroy Balloons", "hide_balloons", false),
		c.Switch("Destroy Textures", "hide_textures", false),
		c.Switch("Destroy Decorations", "hide_decorations", false),
		c.Switch("Disable 3D Rendering", "hide_3d_rendering", false),
		c.Switch("Hide Other Players", "hide_other_players", false),
		c.Switch("Hide BSS UI", "hide_bssui", false),
		c.Switch("Anti Lag", "hide_main", false),
	}, { Right = true, Enabled_D = true }),
})
end a.K=function()local c=a.cache.K if not c then c={c=b()}a.cache.K=c end return c.c end end do local function b()
const c= {
	
	{ Name = "Inspire", Icon = "2000457501" },
	{ Name = "Scratch", Icon = "1104415222" },
	{ Name = "Festive Mark", Icon = "6077288982" },

	
	{ Name = "Blue Boost", Icon = "1442863423" },
	{ Name = "Red Boost", Icon = "1442859163" },
	{ Name = "Haste", Icon = "65867881" },
	{ Name = "Focus", Icon = "1629649299" },
	{ Name = "Melody", Icon = "253828517" },
	{ Name = "Baby Love", Icon = "1472256444" },
	{ Name = "Inflate Balloon", Icon = "8083436978" },
	{ Name = "Surprise Party", Icon = "8083943936" },
	{ Name = "Fuzz Bombs", Icon = "4889322534" },
	{ Name = "Pollen Haze", Icon = "4889470194" },
	{ Name = "Target Practice", Icon = "8173559749" },
	{ Name = "Flame Fuel", Icon = "4528208186" },
	{ Name = "Summon Frog", Icon = "4528414666" },
	{ Name = "Pollen Mark", Icon = "2499540966" },
	{ Name = "Honey Mark", Icon = "2499514197" },
	{ Name = "Mark Surge", Icon = "4528379338" },
	{ Name = "Festive Gift", Icon = "1874564120" },
	{ Name = "Inferno", Icon = "4519549299" },
	{ Name = "Triangulate", Icon = "4519523935" },
	{ Name = "Tornado", Icon = "3582519526" },
}

return c
end a.L=function()local c=a.cache.L if not c then c={c=b()}a.cache.L=c end return c.c end end do local function b()
const c = a.A()
const d = a.L()

const e= {}
for f, g in d do
	table.insert(e, g.Name)
end

return c.Tab("Duped Tokens", "", {
	c.Folder("Duped Tokens", {
		c.Dropdown("Allowed Duped Tokens", "duped_tokens_wl", e, {
			Inspire = true,
			Scratch = true,
			["Festive Mark"] = true,
		}, {
			Multiple = true,
		}),
	}),
})
end a.M=function()local c=a.cache.M if not c then c={c=b()}a.cache.M=c end return c.c end end do local function b()a.a()

const d = a.A()
const e = a.d()
.MemoryMatchGameTypes

const f= {}

for g, h in e do
	const i = d.Folder(g, {
		d.Dropdown("Blacklisted Items", `memorymatch_bl_{g}`, {}, nil, {
			Multiple = true,
			Width = 250,
		}),
	})

	table.insert(f, i)
end

return d.Tab("Memory Match Items Blacklist", "", f)
end a.N=function()local c=a.cache.N if not c then c={c=b()}a.cache.N=c end return c.c end end do local function b()a.a()
const d = a.f()
const e = a.h().Values

const f = a.d()
const g = f.GetBuffInfo






















const h= {
	{ Name = "Gumdrops", DefaultInterval = 2, Seconds = 2 },
	{ Name = "Stinger", DefaultInterval = 30, Seconds = 10 },
	{ Name = "Enzymes", DefaultInterval = 10 },
	{ Name = "Glue", DefaultInterval = 10 },
	{ Name = "Oil", DefaultInterval = 10 },
	{ Name = "Snowflake", DefaultInterval = 3, Seconds = 3 },
	{ Name = "Blue Extract", DefaultInterval = 10 },
	{ Name = "Red Extract", DefaultInterval = 10 },
	{ Name = "Jelly Beans", DefaultInterval = 1 },
	{ Name = "Cloud Vial", DefaultInterval = 3 },
	{ Name = "Tropical Drink", DefaultInterval = 10 },
	{ Name = "Purple Potion", DefaultInterval = 15 },
	{ Name = "Super Smoothie", DefaultInterval = 20 },
}

const function i(j)	
return (string.gsub(j, " ", ""))
end

const function j(k)	
return "materials_" .. string.lower(i(k))
end

const k = {}
for l, m in h do
	const n = j(m.Name)

	k[l] = {
		Name = m.Name,
		EggType = i(m.Name),
		Seconds = if m.Seconds then 1 else 60,
		DefaultInterval = m.DefaultInterval,

		Enabled = n,
		Interval = n .. "_interval",
		UseAfterInterval = n .. "_after_interval",

		StarSaw = n .. "_star_saw",
		Pop = n .. "_pop",
		Scorch = n .. "_scorch",
		Gummy = n .. "_gummy",
	}
end

const function l(m)	
if m == "Cloud Vial" then
		return g"Cloud Boost"~= nil or g"Cloud Boost+"~= nil
	elseif m == "Snowflake" then
		return g"Cool Breeze"~= nil
	end

	return g(m) ~= nil
end










const function m(
	n,
	o,
	p,
	q
)	
const r = p or f.Cache()
	const s = r.PlayerActiveTimes

	const t = e.materials and not (o and o.Skip)
	const u = r.Abilities and r.Abilities["Star Saw"] ~= nil

	const v = workspace:GetServerTimeNow()
	local w, x, y
	
for z, A in k do
		if (r.Eggs[A.EggType] or 0) <= 0 then
			continue
		end

		const B = A.Name
		const C = s[B]

		const D = if C then v - C else math.huge
		local E = false

		if B == "Gumdrops" and D > 2.5 then
			E = (o and o.Gumdrops) or g"Unlimited Gumdrops"~= nil
		elseif B == "Stinger" and o then
			E = (o.Stingers and D > 29) or (o.StarSaw and u and D > 10)
		elseif B == "Enzymes" and o then
			E = o.Enzymes and D > 600
		elseif B == "Oil" and o then
			E = o.Oil and D > 600
		end

		if not E and t and e[A.Enabled] then
			const F = e[A.Interval]
			const G = if type(F) == "number" then F else A.DefaultInterval

			const H = G * A.Seconds
			E = if e[A.UseAfterInterval] then D >= H else nil

			
			const I = B == "Stinger" and u
				and e[A.StarSaw] == true

			const J = e[A.Pop] == true
			const K = e[A.Scorch] == true
			const L = e[A.Gummy] == true

			if
				not E
				and D >= (if I then 10 else H)
				and (I or J or K or L)
			then
				if w == nil then
					w = g"Pop Star Aura"~= nil
					x = g"Scorching Star Aura"~= nil
					y = g"Gummy Star Aura"~= nil
				end

				if I then
					E = w or x or y
				elseif (J and w) or (K and x) or (L and y) then
					E = not l(B)
				end
			end
		end

		if E then
			const F = d.Console			
F.Log("Using material:", B)

			f.Event.PlayerActivesCommand{ Name = B }			
s[B] = v
		end
	end

	return true
end

return {
	List = h,
	EggType = i,
	ConfigPrefix = j,
	Run = m,
}
end a.O=function()local c=a.cache.O if not c then c={c=b()}a.cache.O=c end return c.c end end do local function b()a.a()

const d = a.A()
const e = a.O()

const f = {
	{ Suffix = "pop", Name = "Pop Star" },
	{ Suffix = "scorch", Name = "Scorching Star" },
	{ Suffix = "gummy", Name = "Gummy Star" },
}

const g= {}

for h, i in e.List do
	const j = i.Name
	const k = e.ConfigPrefix(j)
	const l = if i.Seconds then "secs" else "mins"

	const m= {
		d.Switch(j, k, false),
		d.Slider(`Interval ({l})`, k .. "_interval", i.Seconds or 1, 60, i.DefaultInterval, {
			Scale = true,
		}),
		d.Switch("Use After Interval", k .. "_after_interval", false),
	}

	if j == "Stinger" then
		
		table.insert(m, d.Switch("Auto Star Saw", k .. "_star_saw", false, {
			Tooltip = "Uses stingers when you have Star Saw and another SSA passive active.",
		}))
	else
		for n, o in f do
			table.insert(m, d.Switch("Use When " .. o.Name, `{k}_{o.Suffix}`, false))
		end
	end

	table.insert(g, d.Folder(j, m))
end

return d.Tab("Materials", "", g)
end a.P=function()local c=a.cache.P if not c then c={c=b()}a.cache.P=c end return c.c end end do local function b()
const c = a.A()

return c.Tab("Stickers", "", {
	c.Folder("Stickers", {
		c.Dropdown("Stacker Stickers", "stacker_stickers", {}, nil, { Multiple = true }),
		c.Dropdown("Discard Stickers", "discard_stickers", {}, nil, { Multiple = true }),
	}),
})end a.Q=function()local c=a.cache.Q if not c then c={c=b()}a.cache.Q=c end return c.c end end do local function b()





const c= {
	{ title = "Bear morph", value = "morph" },
	{ title = "Baby love", value = "love" },
	{ title = "Scorching star aura", value = "scorching" },
	{ title = "Inspire", value = "inspire" },
	{ title = "Focus", value = "focus" },
	{ title = "Red boost", value = "red" },
	{ title = "Blue boost", value = "blue" },
	{ title = "Duped tokens in field", value = "duped" },
	{ title = "Marks in field", value = "marks" },
}

return c
end a.R=function()local c=a.cache.R if not c then c={c=b()}a.cache.R=c end return c.c end end do local function b()a.a()

const d = a.A()
const e = a.R()

const f= {}
const g = "smiley_"

for h, i in e do
	const j = i.title
	const k = i.value

	const l= {
		d.Switch(j, g .. k, false),
	}

	if k ~= "love" and k ~= "morph" then
		const m = if k == "scorching" then 1 else 0
		const n = if k == "scorching" then 250 else 10
		const o = if k == "scorching" then 100 else 2

		
		table.insert(l, d.Slider("Minimum", g .. k .. "_min", m, n, o, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = g .. k }
		}))
	end

	table.insert(f, d.Folder(j, l))
end

return d.Tab("Smiley Conditions", "", f)
end a.S=function()local c=a.cache.S if not c then c={c=b()}a.cache.S=c end return c.c end end do local function b()
return {
	BlueHQ = Vector3.new(282, 5, 83),
	RedHQ = Vector3.new(-325, 21, 197),
	GummyBearShop = Vector3.new(273, 25270, -785),
	DiamondMaskShop = Vector3.new(-337, 132, -390),
	LavaShop = Vector3.new(298, 26, 272),

	["Petal Shop"] = Vector3.new(-500, 50, 450),
	EventShop = Vector3.new(-230, 16, 400),
	BasicShop = Vector3.new(77, 5, 293),
	ProShop = Vector3.new(165, 69, -155),
	Mountaintop = Vector3.new(-19, 177, -160),
	CoconutShop = Vector3.new(-140, 72, 500),
	DapperBeequipShop = Vector3.new(504, 139, -366),
	DapperPlanterShop = Vector3.new(540, 139, -325),
	BadgeBearersGuild = Vector3.new(-390, 69, -25),
	MasterRoomShop = Vector3.new(-487, 70, 1),

	DigitalBeeShop = Vector3.new(-473, 61, 111),
	RoyalJellyShop = Vector3.new(-298, 52, 68),
	BasicEggShop = Vector3.new(-140, 2, 240),
	TreatShop = Vector3.new(-230, 5, 89),
}
end a.T=function()local c=a.cache.T if not c then c={c=b()}a.cache.T=c end return c.c end end do local function b()a.a()














const function d(e, f)	
return e.Priority < f.Priority or (e.Priority == f.Priority and e.Serial < f.Serial)
end

const function e(f, g)
	local h = g.Index

	while h > 1 do
		const i = math.floor(h / 2)
		const j = f[i]

		if not d(g, j) then
			break
		end

		f[h] = j
		j.Index = h
		h = i
	end

	f[h] = g
	g.Index = h
end

const function f(g)	
const h = g[1]
	const i = table.remove(g)
	const j = #g

	if j > 0 and i then
		local k = 1

		while k * 2 <= j do
			local l = k * 2
			if l < j and d(g[l + 1], g[l]) then
				l += 1
			end

			
			const m = g[l]
			if not d(m, i) then break end
			

			g[k] = m
			m.Index = k
			k = l
		end

		g[k] = i
		i.Index = k
	end

	return h
end

const function g(
	h,
	i,
	j,
	k
)	
const l= {}
	local m = j
	local n = h[m]

	while n do
		
		const o = n.Parent
		if not o then break end
		

		const p = {
			Position = i[m],
			Label = n.Label,
		}

		


m = o
		n = h[m]
		l[#l + 1] = p
	end

	const o = #l
	for p = 1, math.floor(o / 2) do
		const q = o - p + 1
		l[p], l[q] = l[q], l[p]
	end

	const p = {
		Position = k,
		Label = "",
	}

	



l[o + 1] = p
	return l
end

return function(
	h,
	i,
	j,
	k,
	l,
	m,
	n,
	o
)	
const p = if o then o.Edges else nil
	const q = if o then o.Nodes else nil

	if q and (q[j] or q[k]) then
		return nil
	end

	const r = h[k]
	const s = if n
			and next(n)
			and (m - l).Magnitude >= 300
		then n
		else nil

	const t= {
		Serial = j,
		Cost = 0,
		Heuristic = 0,
		Priority = 0,
		Index = 1,
		Label = "",
	}

	const u = { t }
	const v= { [j] = t }

	while #u > 0 do
		const w = f(u)
		const x = w.Serial

		if x == k then
			return g(v, h, x, m)
		end

		w.Index = 0
		const y = i[x]
		const z = if p then p[x] else nil

		if not y then
			continue
		end

		const A = h[x]
		const B = if s then s[x] else nil
		local C
		
for D, E in y do
			if (z and z[D]) or (q and q[D]) then
				continue
			end

			const F = v[D]
			const G = h[D]

			if (F and F.Index == 0) or not G then
				continue
			end

			local H			
if B and B[D] == E then
				H = C or (l - A).Magnitude * 0.7
				C = H
			else
				H = (G - A).Magnitude
			end

			const I = w.Cost + H

			if F then
				if I >= F.Cost then
					continue
				end

				F.Cost = I
				F.Priority = I + F.Heuristic
				F.Parent = x
				F.Label = E
				e(u, F)
			else
				const J = if s then 0 else (G - r).Magnitude

				const K= {
					Serial = D,
					Cost = I,
					Heuristic = J,
					Priority = I + J,
					Index = #u + 1,
					Parent = x,
					Label = E,
				}

				v[D] = K
				e(u, K)
			end
		end
	end

	return nil
end
end a.U=function()local c=a.cache.U if not c then c={c=b()}a.cache.U=c end return c.c end end do local function b()
const c = a.f()
const d = a.h()


















local e = d.State.hide_decorations == true
d.Subscribe("hide_decorations", function(f)
	if f == true then
		e = true
	end
end)

const f= {
	Requires35Bees = function()
		return c.Bees < 35
	end,
	DecorationsDestroyed = function()
		return e or d.State.hide_decorations == true
	end,
}

const function g(h, i, j)
	local k = h[i]

	if not k then
		k = {}
		h[i] = k
	end

	k[j] = true
end

return function(h, i)	
const j= {}
	const k= {}
	const l= {}

	const function m(n)		
const o = l[n]
		if o ~= nil then
			return o
		end

		const p = f[n]
		local q = true

		if p then
			q = p()
		end

		l[n] = q
		return q
	end

	for n, o in h do
		if #o == 0 or not m(n) then
			continue
		end

		for p, q in o do
			g(j, q.From, q.To)

			if q.BothWays then
				g(j, q.To, q.From)
			end
		end
	end

	for n, o in i do
		if #o > 0 and m(n) then
			for p, q in o do
				k[q] = true
			end
		end
	end

	const n = if next(j) then j else nil
	const o = if next(k) then k else nil
	return if n or o then { Edges = n, Nodes = o } else nil
end
end a.V=function()local c=a.cache.V if not c then c={c=b()}a.cache.V=c end return c.c end end do local function b()a.a()












const function d(e)	
	
const f = #e
	if f == 0 then return nil end
	

	if f == 1 then
		return { Entry = e[1], Axis = "X" }
	end

	const g = e[1].Position
	local h, i, j = g.X, g.Y, g.Z
	local k, l, m = h, i, j

	for n = 2, f do
		const o = e[n].Position
		h = math.min(h, o.X)
		i = math.min(i, o.Y)
		j = math.min(j, o.Z)

		k = math.max(k, o.X)
		l = math.max(l, o.Y)
		m = math.max(m, o.Z)
	end

	const n, o, p = k - h, l - i, m - j
	const q= if n >= o and n >= p then "X" elseif o >= p then "Y" else "Z"

	table.sort(e, function(r, s)
		return r.Position[q] < s.Position[q]
	end)

	const r = (f + 1) // 2
	const s= {}
	const t= {}

	table.move(e, 1, r - 1, 1, s)
	table.move(e, r + 1, f, 1, t)

	return {
		Entry = e[r],
		Axis = q,
		Left = d(s),
		Right = d(t),
	}
end

const function e(
	f,
	g,
	h,
	i,
	j,
	k
)	
const l, m = f.Entry, f.Axis
	local n, o = f.Left, f.Right

	const p= (g )[m] - (l ).Position[m]
	const q = p * p

	if p > 0 then
		n, o = o, n
	end

	if n then
		h, i = e(n, g, h, i, j, k)
	end

	if not (q <= i) then
		return h, i
	end

	const r = l.Position - g
	const s = r:Dot(r)
	if
		s < i
		and not (k and k[l.Id])
		and not (j and workspace:Raycast(g, r, j))
	then
		h, i = l.Id, s
	end

	if o and q <= i then
		return e(o, g, h, i, j, k)
	end

	return h, i
end

return function(f)
	const g= {}
	for h, i in f do
		g[#g + 1] = { Id = h, Position = i }
	end

	const h = d(g)
	return function(i, j, k, l)		
if not h then
			return nil
		end

		const m = j or math.huge
		return (e(h, i, nil, m * m, k, l))
	end
end
end a.W=function()local c=a.cache.W if not c then c={c=b()}a.cache.W=c end return c.c end end do local function b()
return {
	[1] = Vector3.new(47, 30, 479),
	[2] = Vector3.new(47, 30, 492),
	[3] = Vector3.new(47, 30, 505),
	[4] = Vector3.new(47, 30, 518),
	[5] = Vector3.new(47, 30, 531),
	[6] = Vector3.new(47, 30, 544),
	[7] = Vector3.new(47, 30, 557),
	[8] = Vector3.new(60, 30, 479),
	[9] = Vector3.new(60, 30, 492),
	[10] = Vector3.new(60, 30, 505),
	[11] = Vector3.new(60, 30, 518),
	[12] = Vector3.new(60, 30, 531),
	[13] = Vector3.new(60, 30, 544),
	[14] = Vector3.new(60, 30, 557),
	[15] = Vector3.new(73, 30, 479),
	[16] = Vector3.new(73, 30, 492),
	[17] = Vector3.new(73, 30, 505),
	[18] = Vector3.new(73, 30, 518),
	[19] = Vector3.new(73, 30, 531),
	[20] = Vector3.new(73, 30, 544),
	[21] = Vector3.new(73, 30, 557),
	[22] = Vector3.new(86, 30, 479),
	[23] = Vector3.new(86, 30, 492),
	[24] = Vector3.new(86, 30, 505),
	[25] = Vector3.new(86, 30, 518),
	[26] = Vector3.new(86, 30, 531),
	[27] = Vector3.new(86, 30, 544),
	[28] = Vector3.new(86, 30, 557),
	[31] = Vector3.new(99, 30, 505),
	[32] = Vector3.new(99, 30, 518),
	[33] = Vector3.new(99, 30, 531),
	[34] = Vector3.new(99, 30, 544),
	[35] = Vector3.new(99, 30, 557),
	[38] = Vector3.new(112, 30, 505),
	[39] = Vector3.new(112, 30, 518),
	[40] = Vector3.new(112, 30, 531),
	[41] = Vector3.new(112, 30, 544),
	[42] = Vector3.new(112, 30, 557),
	[43] = Vector3.new(89, 18, -61),
	[44] = Vector3.new(89, 18, -48),
	[45] = Vector3.new(89, 18, -35),
	[46] = Vector3.new(89, 18, -22),
	[47] = Vector3.new(89, 18, -9),
	[48] = Vector3.new(89, 18, 4),
	[49] = Vector3.new(102, 18, -61),
	[50] = Vector3.new(102, 18, -48),
	[51] = Vector3.new(102, 18, -35),
	[52] = Vector3.new(102, 18, -22),
	[53] = Vector3.new(102, 18, -9),
	[54] = Vector3.new(102, 18, 4),
	[55] = Vector3.new(115, 18, -61),
	[56] = Vector3.new(115, 18, -48),
	[57] = Vector3.new(115, 18, -35),
	[58] = Vector3.new(115, 18, -22),
	[59] = Vector3.new(115, 18, -9),
	[60] = Vector3.new(115, 18, 4),
	[61] = Vector3.new(128, 18, -61),
	[62] = Vector3.new(128, 18, -48),
	[63] = Vector3.new(128, 18, -35),
	[64] = Vector3.new(128, 18, -22),
	[65] = Vector3.new(128, 18, -9),
	[66] = Vector3.new(128, 18, 4),
	[67] = Vector3.new(141, 18, -61),
	[68] = Vector3.new(141, 18, -48),
	[69] = Vector3.new(141, 18, -35),
	[70] = Vector3.new(141, 18, -22),
	[71] = Vector3.new(141, 18, -9),
	[72] = Vector3.new(141, 18, 4),
	[73] = Vector3.new(154, 18, -61),
	[74] = Vector3.new(154, 18, -48),
	[75] = Vector3.new(154, 18, -35),
	[76] = Vector3.new(154, 18, -22),
	[77] = Vector3.new(154, 18, -9),
	[78] = Vector3.new(154, 18, 4),
	[79] = Vector3.new(167, 18, -61),
	[80] = Vector3.new(167, 18, -48),
	[81] = Vector3.new(167, 18, -35),
	[82] = Vector3.new(167, 18, -22),
	[83] = Vector3.new(167, 18, -9),
	[84] = Vector3.new(167, 18, 4),
	[85] = Vector3.new(180, 18, -61),
	[86] = Vector3.new(180, 18, -48),
	[87] = Vector3.new(180, 18, -35),
	[88] = Vector3.new(180, 18, -22),
	[89] = Vector3.new(180, 18, -9),
	[90] = Vector3.new(180, 18, 4),
	[91] = Vector3.new(193, 18, -61),
	[92] = Vector3.new(193, 18, -48),
	[93] = Vector3.new(193, 18, -35),
	[94] = Vector3.new(193, 18, -22),
	[95] = Vector3.new(193, 18, -9),
	[96] = Vector3.new(193, 18, 4),
	[97] = Vector3.new(206, 18, -61),
	[98] = Vector3.new(206, 18, -48),
	[99] = Vector3.new(206, 18, -35),
	[100] = Vector3.new(206, 18, -22),
	[101] = Vector3.new(206, 18, -9),
	[102] = Vector3.new(206, 18, 4),
	[103] = Vector3.new(29, 18, -48),
	[104] = Vector3.new(29, 18, -35),
	[105] = Vector3.new(29, 18, -22),
	[106] = Vector3.new(29, 18, -9),
	[107] = Vector3.new(29, 18, 4),
	[108] = Vector3.new(29, 18, 17),
	[109] = Vector3.new(29, 18, 30),
	[110] = Vector3.new(29, 18, 43),
	[112] = Vector3.new(42, 18, -48),
	[113] = Vector3.new(42, 18, -35),
	[114] = Vector3.new(42, 18, -22),
	[115] = Vector3.new(42, 18, -9),
	[116] = Vector3.new(42, 18, 4),
	[117] = Vector3.new(42, 18, 17),
	[118] = Vector3.new(42, 18, 30),
	[119] = Vector3.new(42, 18, 43),
	[121] = Vector3.new(55, 18, -48),
	[122] = Vector3.new(55, 18, -35),
	[123] = Vector3.new(55, 18, -22),
	[124] = Vector3.new(55, 18, -9),
	[125] = Vector3.new(55, 18, 4),
	[126] = Vector3.new(55, 18, 17),
	[127] = Vector3.new(55, 18, 30),
	[128] = Vector3.new(55, 18, 43),
	[130] = Vector3.new(68, 18, -48),
	[131] = Vector3.new(68, 18, -35),
	[132] = Vector3.new(68, 18, -22),
	[133] = Vector3.new(68, 18, -9),
	[134] = Vector3.new(68, 18, 4),
	[135] = Vector3.new(68, 18, 17),
	[136] = Vector3.new(68, 18, 30),
	[137] = Vector3.new(68, 18, 43),
	[139] = Vector3.new(81, 18, -48),
	[140] = Vector3.new(81, 18, -35),
	[141] = Vector3.new(81, 18, -22),
	[142] = Vector3.new(81, 18, -9),
	[143] = Vector3.new(81, 18, 4),
	[144] = Vector3.new(81, 18, 17),
	[146] = Vector3.new(81, 18, 43),
	[147] = Vector3.new(81, 18, 56),
	[148] = Vector3.new(-132, 18, 4),
	[149] = Vector3.new(-132, 18, 17),
	[151] = Vector3.new(-132, 18, 43),
	[152] = Vector3.new(-132, 18, 56),
	[153] = Vector3.new(-119, 18, 4),
	[154] = Vector3.new(-119, 18, 17),
	[155] = Vector3.new(-119, 18, 30),
	[156] = Vector3.new(-119, 18, 43),
	[157] = Vector3.new(-119, 18, 56),
	[158] = Vector3.new(-106, 18, 4),
	[159] = Vector3.new(-106, 18, 17),
	[160] = Vector3.new(-106, 18, 30),
	[161] = Vector3.new(-106, 18, 43),
	[162] = Vector3.new(-106, 18, 56),
	[163] = Vector3.new(169, 18, 20),
	[164] = Vector3.new(169, 18, 33),
	[165] = Vector3.new(169, 18, 46),
	[166] = Vector3.new(169, 18, 59),
	[167] = Vector3.new(182, 18, 20),
	[168] = Vector3.new(182, 18, 33),
	[169] = Vector3.new(182, 18, 46),
	[171] = Vector3.new(195, 18, 20),
	[172] = Vector3.new(195, 18, 33),
	[173] = Vector3.new(195, 18, 46),
	[174] = Vector3.new(195, 18, 59),
	[176] = Vector3.new(92, 34, 36),
	[177] = Vector3.new(92, 34, 49),
	[178] = Vector3.new(92, 34, 62),
	[179] = Vector3.new(105, 34, 23),
	[180] = Vector3.new(105, 34, 36),
	[181] = Vector3.new(105, 34, 49),
	[182] = Vector3.new(105, 34, 62),
	[183] = Vector3.new(118, 34, 23),
	[184] = Vector3.new(118, 34, 36),
	[185] = Vector3.new(118, 34, 49),
	[186] = Vector3.new(118, 34, 62),
	[188] = Vector3.new(131, 34, 36),
	[189] = Vector3.new(131, 34, 49),
	[190] = Vector3.new(131, 34, 62),
	[192] = Vector3.new(144, 34, 36),
	[193] = Vector3.new(144, 34, 49),
	[194] = Vector3.new(144, 34, 62),
	[195] = Vector3.new(157, 34, 23),
	[196] = Vector3.new(157, 34, 36),
	[197] = Vector3.new(157, 34, 49),
	[198] = Vector3.new(157, 34, 62),
	[199] = Vector3.new(121, 2, 149),
	[200] = Vector3.new(121, 2, 162),
	[201] = Vector3.new(121, 2, 175),
	[202] = Vector3.new(121, 2, 188),
	[203] = Vector3.new(121, 2, 201),
	[204] = Vector3.new(121, 2, 214),
	[205] = Vector3.new(121, 2, 227),
	[206] = Vector3.new(121, 2, 240),
	[207] = Vector3.new(134, 2, 149),
	[208] = Vector3.new(134, 2, 162),
	[209] = Vector3.new(134, 2, 175),
	[210] = Vector3.new(134, 2, 188),
	[211] = Vector3.new(134, 2, 201),
	[212] = Vector3.new(134, 2, 214),
	[213] = Vector3.new(134, 2, 227),
	[214] = Vector3.new(134, 2, 240),
	[215] = Vector3.new(147, 2, 149),
	[216] = Vector3.new(147, 2, 162),
	[217] = Vector3.new(147, 2, 175),
	[218] = Vector3.new(147, 2, 188),
	[219] = Vector3.new(147, 2, 201),
	[220] = Vector3.new(147, 2, 214),
	[221] = Vector3.new(147, 2, 227),
	[222] = Vector3.new(147, 2, 240),
	[223] = Vector3.new(160, 2, 149),
	[224] = Vector3.new(160, 2, 162),
	[225] = Vector3.new(160, 2, 175),
	[226] = Vector3.new(160, 2, 188),
	[227] = Vector3.new(160, 2, 201),
	[228] = Vector3.new(160, 2, 214),
	[229] = Vector3.new(160, 2, 227),
	[230] = Vector3.new(160, 2, 240),
	[231] = Vector3.new(173, 2, 149),
	[232] = Vector3.new(173, 2, 162),
	[233] = Vector3.new(173, 2, 175),
	[234] = Vector3.new(173, 2, 188),
	[235] = Vector3.new(173, 2, 201),
	[236] = Vector3.new(173, 2, 214),
	[237] = Vector3.new(173, 2, 227),
	[238] = Vector3.new(173, 2, 240),
	[239] = Vector3.new(186, 2, 149),
	[240] = Vector3.new(186, 2, 162),
	[241] = Vector3.new(186, 2, 175),
	[242] = Vector3.new(186, 2, 188),
	[243] = Vector3.new(186, 2, 201),
	[244] = Vector3.new(186, 2, 214),
	[245] = Vector3.new(186, 2, 227),
	[246] = Vector3.new(186, 2, 240),
	[247] = Vector3.new(199, 2, 149),
	[248] = Vector3.new(199, 2, 162),
	[249] = Vector3.new(199, 2, 175),
	[250] = Vector3.new(199, 2, 188),
	[251] = Vector3.new(199, 2, 201),
	[252] = Vector3.new(199, 2, 214),
	[253] = Vector3.new(199, 2, 227),
	[254] = Vector3.new(199, 2, 240),
	[255] = Vector3.new(212, 2, 149),
	[256] = Vector3.new(212, 2, 162),
	[257] = Vector3.new(212, 2, 175),
	[258] = Vector3.new(212, 2, 188),
	[259] = Vector3.new(212, 2, 201),
	[260] = Vector3.new(212, 2, 214),
	[261] = Vector3.new(212, 2, 227),
	[262] = Vector3.new(212, 2, 240),
	[263] = Vector3.new(225, 2, 149),
	[264] = Vector3.new(225, 2, 162),
	[265] = Vector3.new(225, 2, 175),
	[266] = Vector3.new(225, 2, 188),
	[267] = Vector3.new(225, 2, 201),
	[268] = Vector3.new(225, 2, 214),
	[269] = Vector3.new(225, 2, 227),
	[270] = Vector3.new(225, 2, 240),
	[271] = Vector3.new(238, 2, 149),
	[272] = Vector3.new(238, 2, 162),
	[273] = Vector3.new(238, 2, 175),
	[274] = Vector3.new(238, 2, 188),
	[275] = Vector3.new(238, 2, 201),
	[276] = Vector3.new(238, 2, 214),
	[277] = Vector3.new(238, 2, 227),
	[278] = Vector3.new(238, 2, 240),
	[279] = Vector3.new(29, 2, 68),
	[280] = Vector3.new(29, 2, 81),
	[281] = Vector3.new(29, 2, 94),
	[282] = Vector3.new(29, 2, 107),
	[283] = Vector3.new(29, 2, 120),
	[284] = Vector3.new(42, 2, 68),
	[285] = Vector3.new(42, 2, 81),
	[286] = Vector3.new(42, 2, 94),
	[287] = Vector3.new(42, 2, 107),
	[288] = Vector3.new(42, 2, 120),
	[289] = Vector3.new(55, 2, 68),
	[290] = Vector3.new(55, 2, 81),
	[291] = Vector3.new(55, 2, 94),
	[292] = Vector3.new(55, 2, 107),
	[293] = Vector3.new(55, 2, 120),
	[294] = Vector3.new(68, 2, 68),
	[295] = Vector3.new(68, 2, 81),
	[296] = Vector3.new(68, 2, 94),
	[297] = Vector3.new(68, 2, 107),
	[298] = Vector3.new(68, 2, 120),
	[299] = Vector3.new(81, 2, 68),
	[300] = Vector3.new(81, 2, 81),
	[301] = Vector3.new(81, 2, 94),
	[302] = Vector3.new(81, 2, 107),
	[303] = Vector3.new(81, 2, 120),
	[304] = Vector3.new(94, 2, 68),
	[305] = Vector3.new(94, 2, 81),
	[306] = Vector3.new(94, 2, 94),
	[307] = Vector3.new(94, 2, 107),
	[308] = Vector3.new(94, 2, 120),
	[309] = Vector3.new(107, 2, 68),
	[310] = Vector3.new(107, 2, 81),
	[311] = Vector3.new(107, 2, 94),
	[312] = Vector3.new(107, 2, 107),
	[313] = Vector3.new(107, 2, 120),
	[314] = Vector3.new(120, 2, 68),
	[315] = Vector3.new(120, 2, 81),
	[316] = Vector3.new(120, 2, 94),
	[317] = Vector3.new(120, 2, 107),
	[318] = Vector3.new(120, 2, 120),
	[319] = Vector3.new(133, 2, 68),
	[320] = Vector3.new(133, 2, 81),
	[321] = Vector3.new(133, 2, 94),
	[322] = Vector3.new(133, 2, 107),
	[323] = Vector3.new(133, 2, 120),
	[324] = Vector3.new(146, 2, 68),
	[325] = Vector3.new(146, 2, 81),
	[326] = Vector3.new(146, 2, 94),
	[327] = Vector3.new(146, 2, 107),
	[328] = Vector3.new(146, 2, 120),
	[329] = Vector3.new(159, 2, 68),
	[330] = Vector3.new(159, 2, 81),
	[331] = Vector3.new(159, 2, 94),
	[332] = Vector3.new(159, 2, 107),
	[333] = Vector3.new(159, 2, 120),
	[334] = Vector3.new(172, 2, 68),
	[335] = Vector3.new(172, 2, 81),
	[336] = Vector3.new(172, 2, 94),
	[337] = Vector3.new(172, 2, 107),
	[338] = Vector3.new(172, 2, 120),
	[339] = Vector3.new(185, 2, 68),
	[340] = Vector3.new(185, 2, 81),
	[341] = Vector3.new(185, 2, 94),
	[342] = Vector3.new(185, 2, 107),
	[343] = Vector3.new(185, 2, 120),
	[344] = Vector3.new(198, 2, 68),
	[345] = Vector3.new(198, 2, 81),
	[346] = Vector3.new(198, 2, 94),
	[347] = Vector3.new(198, 2, 107),
	[348] = Vector3.new(198, 2, 120),
	[349] = Vector3.new(211, 2, 68),
	[350] = Vector3.new(211, 2, 81),
	[351] = Vector3.new(211, 2, 94),
	[352] = Vector3.new(211, 2, 107),
	[353] = Vector3.new(211, 2, 120),
	[354] = Vector3.new(224, 2, 68),
	[355] = Vector3.new(224, 2, 81),
	[356] = Vector3.new(224, 2, 94),
	[357] = Vector3.new(224, 2, 107),
	[358] = Vector3.new(224, 2, 120),
	[359] = Vector3.new(237, 2, 68),
	[360] = Vector3.new(237, 2, 81),
	[361] = Vector3.new(237, 2, 94),
	[362] = Vector3.new(237, 2, 107),
	[363] = Vector3.new(237, 2, 120),
	[364] = Vector3.new(272, 2, 82),
	[365] = Vector3.new(272, 2, 95),
	[366] = Vector3.new(272, 2, 108),
	[367] = Vector3.new(272, 2, 121),
	[368] = Vector3.new(285, 2, 82),
	[369] = Vector3.new(285, 2, 95),
	[370] = Vector3.new(285, 2, 108),
	[371] = Vector3.new(285, 2, 121),
	[372] = Vector3.new(298, 2, 82),
	[373] = Vector3.new(298, 2, 95),
	[374] = Vector3.new(298, 2, 108),
	[375] = Vector3.new(298, 2, 121),
	[376] = Vector3.new(311, 2, 82),
	[377] = Vector3.new(311, 2, 95),
	[378] = Vector3.new(311, 2, 108),
	[379] = Vector3.new(311, 2, 121),
	[380] = Vector3.new(324, 2, 82),
	[381] = Vector3.new(324, 2, 95),
	[382] = Vector3.new(324, 2, 108),
	[383] = Vector3.new(324, 2, 121),
	[384] = Vector3.new(337, 2, 82),
	[385] = Vector3.new(337, 2, 95),
	[386] = Vector3.new(337, 2, 108),
	[387] = Vector3.new(337, 2, 121),
	[388] = Vector3.new(287, 56, 63),
	[389] = Vector3.new(287, 56, 76),
	[390] = Vector3.new(287, 56, 89),
	[391] = Vector3.new(300, 56, 63),
	[392] = Vector3.new(300, 56, 76),
	[393] = Vector3.new(300, 56, 89),
	[394] = Vector3.new(313, 56, 63),
	[395] = Vector3.new(313, 56, 76),
	[396] = Vector3.new(313, 56, 89),
	[397] = Vector3.new(326, 56, 63),
	[398] = Vector3.new(326, 56, 76),
	[399] = Vector3.new(326, 56, 89),
	[400] = Vector3.new(-372, 66, -214),
	[401] = Vector3.new(-372, 66, -201),
	[402] = Vector3.new(-372, 66, -188),
	[403] = Vector3.new(-372, 66, -175),
	[404] = Vector3.new(-372, 66, -162),
	[405] = Vector3.new(-372, 66, -149),
	[406] = Vector3.new(-372, 66, -136),
	[407] = Vector3.new(-372, 66, -123),
	[408] = Vector3.new(-372, 66, -110),
	[409] = Vector3.new(-372, 66, -97),
	[410] = Vector3.new(-372, 66, -84),
	[411] = Vector3.new(-372, 66, -71),
	[412] = Vector3.new(-359, 66, -214),
	[413] = Vector3.new(-359, 66, -201),
	[414] = Vector3.new(-359, 66, -188),
	[415] = Vector3.new(-359, 66, -175),
	[416] = Vector3.new(-359, 66, -162),
	[417] = Vector3.new(-359, 66, -149),
	[418] = Vector3.new(-359, 66, -136),
	[419] = Vector3.new(-359, 66, -123),
	[420] = Vector3.new(-359, 66, -110),
	[421] = Vector3.new(-359, 66, -97),
	[422] = Vector3.new(-359, 66, -84),
	[423] = Vector3.new(-359, 66, -71),
	[424] = Vector3.new(-346, 66, -214),
	[425] = Vector3.new(-346, 66, -201),
	[426] = Vector3.new(-346, 66, -188),
	[427] = Vector3.new(-346, 66, -175),
	[428] = Vector3.new(-346, 66, -162),
	[429] = Vector3.new(-346, 66, -149),
	[430] = Vector3.new(-346, 66, -136),
	[431] = Vector3.new(-346, 66, -123),
	[432] = Vector3.new(-346, 66, -110),
	[433] = Vector3.new(-346, 66, -97),
	[434] = Vector3.new(-346, 66, -84),
	[435] = Vector3.new(-346, 66, -71),
	[436] = Vector3.new(-333, 66, -214),
	[437] = Vector3.new(-333, 66, -201),
	[438] = Vector3.new(-333, 66, -188),
	[439] = Vector3.new(-333, 66, -175),
	[440] = Vector3.new(-333, 66, -162),
	[441] = Vector3.new(-333, 66, -149),
	[442] = Vector3.new(-333, 66, -136),
	[443] = Vector3.new(-333, 66, -123),
	[444] = Vector3.new(-333, 66, -110),
	[445] = Vector3.new(-333, 66, -97),
	[446] = Vector3.new(-333, 66, -84),
	[447] = Vector3.new(-333, 66, -71),
	[448] = Vector3.new(-320, 66, -214),
	[449] = Vector3.new(-320, 66, -201),
	[450] = Vector3.new(-320, 66, -188),
	[451] = Vector3.new(-320, 66, -175),
	[452] = Vector3.new(-320, 66, -162),
	[453] = Vector3.new(-320, 66, -149),
	[454] = Vector3.new(-320, 66, -136),
	[455] = Vector3.new(-320, 66, -123),
	[456] = Vector3.new(-320, 66, -110),
	[457] = Vector3.new(-320, 66, -97),
	[458] = Vector3.new(-320, 66, -84),
	[459] = Vector3.new(-320, 66, -71),
	[460] = Vector3.new(-307, 66, -214),
	[461] = Vector3.new(-307, 66, -201),
	[462] = Vector3.new(-307, 66, -188),
	[463] = Vector3.new(-307, 66, -175),
	[464] = Vector3.new(-307, 66, -162),
	[465] = Vector3.new(-307, 66, -149),
	[466] = Vector3.new(-307, 66, -136),
	[467] = Vector3.new(-307, 66, -123),
	[468] = Vector3.new(-307, 66, -110),
	[469] = Vector3.new(-307, 66, -97),
	[470] = Vector3.new(-307, 66, -84),
	[471] = Vector3.new(-307, 66, -71),
	[472] = Vector3.new(-294, 66, -214),
	[473] = Vector3.new(-294, 66, -201),
	[474] = Vector3.new(-294, 66, -188),
	[475] = Vector3.new(-294, 66, -175),
	[476] = Vector3.new(-294, 66, -162),
	[477] = Vector3.new(-294, 66, -149),
	[478] = Vector3.new(-294, 66, -136),
	[479] = Vector3.new(-294, 66, -123),
	[480] = Vector3.new(-294, 66, -110),
	[481] = Vector3.new(-294, 66, -97),
	[482] = Vector3.new(-294, 66, -84),
	[483] = Vector3.new(-294, 66, -71),
	[484] = Vector3.new(-281, 66, -214),
	[485] = Vector3.new(-281, 66, -201),
	[486] = Vector3.new(-281, 66, -188),
	[487] = Vector3.new(-281, 66, -175),
	[488] = Vector3.new(-281, 66, -162),
	[489] = Vector3.new(-281, 66, -149),
	[490] = Vector3.new(-281, 66, -136),
	[491] = Vector3.new(-281, 66, -123),
	[492] = Vector3.new(-281, 66, -110),
	[493] = Vector3.new(-281, 66, -97),
	[494] = Vector3.new(-281, 66, -84),
	[495] = Vector3.new(-281, 66, -71),
	[496] = Vector3.new(-268, 66, -214),
	[497] = Vector3.new(-268, 66, -201),
	[498] = Vector3.new(-268, 66, -188),
	[499] = Vector3.new(-268, 66, -175),
	[500] = Vector3.new(-268, 66, -162),
	[501] = Vector3.new(-268, 66, -149),
	[502] = Vector3.new(-268, 66, -136),
	[503] = Vector3.new(-268, 66, -123),
	[504] = Vector3.new(-268, 66, -110),
	[505] = Vector3.new(-268, 66, -97),
	[506] = Vector3.new(-268, 66, -84),
	[507] = Vector3.new(-268, 66, -71),
	[509] = Vector3.new(-255, 66, -201),
	[510] = Vector3.new(-255, 66, -188),
	[511] = Vector3.new(-255, 66, -175),
	[512] = Vector3.new(-255, 66, -162),
	[514] = Vector3.new(-255, 66, -136),
	[515] = Vector3.new(-255, 66, -123),
	[516] = Vector3.new(-255, 66, -110),
	[517] = Vector3.new(-255, 66, -97),
	[518] = Vector3.new(-255, 66, -84),
	[519] = Vector3.new(-255, 66, -71),
	[520] = Vector3.new(-242, 66, -214),
	[521] = Vector3.new(-242, 66, -201),
	[522] = Vector3.new(-242, 66, -188),
	[523] = Vector3.new(-242, 66, -175),
	[524] = Vector3.new(-242, 66, -162),
	[525] = Vector3.new(-242, 66, -149),
	[526] = Vector3.new(-242, 66, -136),
	[527] = Vector3.new(-242, 66, -123),
	[528] = Vector3.new(-242, 66, -110),
	[529] = Vector3.new(-242, 66, -97),
	[530] = Vector3.new(-242, 66, -84),
	[531] = Vector3.new(-242, 66, -71),
	[532] = Vector3.new(-229, 66, -214),
	[533] = Vector3.new(-229, 66, -201),
	[534] = Vector3.new(-229, 66, -188),
	[535] = Vector3.new(-229, 66, -175),
	[536] = Vector3.new(-229, 66, -162),
	[537] = Vector3.new(-229, 66, -149),
	[538] = Vector3.new(-229, 66, -136),
	[539] = Vector3.new(-229, 66, -123),
	[540] = Vector3.new(-229, 66, -110),
	[541] = Vector3.new(-229, 66, -97),
	[542] = Vector3.new(-229, 66, -84),
	[543] = Vector3.new(-229, 66, -71),
	[544] = Vector3.new(-216, 66, -214),
	[545] = Vector3.new(-216, 66, -201),
	[546] = Vector3.new(-216, 66, -188),
	[547] = Vector3.new(-216, 66, -175),
	[548] = Vector3.new(-216, 66, -162),
	[549] = Vector3.new(-216, 66, -149),
	[550] = Vector3.new(-216, 66, -136),
	[551] = Vector3.new(-216, 66, -123),
	[552] = Vector3.new(-216, 66, -110),
	[553] = Vector3.new(-216, 66, -97),
	[554] = Vector3.new(-216, 66, -84),
	[555] = Vector3.new(-216, 66, -71),
	[556] = Vector3.new(-203, 66, -214),
	[557] = Vector3.new(-203, 66, -201),
	[558] = Vector3.new(-203, 66, -188),
	[559] = Vector3.new(-203, 66, -175),
	[560] = Vector3.new(-203, 66, -162),
	[561] = Vector3.new(-203, 66, -149),
	[562] = Vector3.new(-203, 66, -136),
	[563] = Vector3.new(-203, 66, -123),
	[564] = Vector3.new(-203, 66, -110),
	[565] = Vector3.new(-203, 66, -97),
	[566] = Vector3.new(-203, 66, -84),
	[568] = Vector3.new(-190, 66, -214),
	[569] = Vector3.new(-190, 66, -201),
	[570] = Vector3.new(-190, 66, -188),
	[571] = Vector3.new(-190, 66, -175),
	[572] = Vector3.new(-190, 66, -162),
	[573] = Vector3.new(-190, 66, -149),
	[574] = Vector3.new(-190, 66, -136),
	[575] = Vector3.new(-190, 66, -123),
	[576] = Vector3.new(-190, 66, -110),
	[577] = Vector3.new(-190, 66, -97),
	[578] = Vector3.new(-190, 66, -84),
	[579] = Vector3.new(-190, 66, -71),
	[580] = Vector3.new(-177, 66, -214),
	[581] = Vector3.new(-177, 66, -201),
	[582] = Vector3.new(-177, 66, -188),
	[583] = Vector3.new(-177, 66, -175),
	[584] = Vector3.new(-177, 66, -162),
	[585] = Vector3.new(-177, 66, -149),
	[586] = Vector3.new(-177, 66, -136),
	[587] = Vector3.new(-177, 66, -123),
	[588] = Vector3.new(-177, 66, -110),
	[589] = Vector3.new(-177, 66, -97),
	[590] = Vector3.new(-177, 66, -84),
	[591] = Vector3.new(-177, 66, -71),
	[592] = Vector3.new(-164, 66, -214),
	[593] = Vector3.new(-164, 66, -201),
	[594] = Vector3.new(-164, 66, -188),
	[595] = Vector3.new(-164, 66, -175),
	[596] = Vector3.new(-164, 66, -162),
	[597] = Vector3.new(-164, 66, -149),
	[598] = Vector3.new(-164, 66, -136),
	[599] = Vector3.new(-164, 66, -123),
	[600] = Vector3.new(-164, 66, -110),
	[601] = Vector3.new(-164, 66, -97),
	[602] = Vector3.new(-164, 66, -84),
	[603] = Vector3.new(-164, 66, -71),
	[604] = Vector3.new(-151, 66, -214),
	[605] = Vector3.new(-151, 66, -201),
	[606] = Vector3.new(-151, 66, -188),
	[607] = Vector3.new(-151, 66, -175),
	[608] = Vector3.new(-151, 66, -162),
	[609] = Vector3.new(-151, 66, -149),
	[610] = Vector3.new(-151, 66, -136),
	[611] = Vector3.new(-151, 66, -123),
	[612] = Vector3.new(-151, 66, -110),
	[613] = Vector3.new(-151, 66, -97),
	[614] = Vector3.new(-151, 66, -84),
	[615] = Vector3.new(-151, 66, -71),
	[616] = Vector3.new(-138, 66, -214),
	[617] = Vector3.new(-138, 66, -201),
	[618] = Vector3.new(-138, 66, -188),
	[619] = Vector3.new(-138, 66, -175),
	[620] = Vector3.new(-138, 66, -162),
	[621] = Vector3.new(-138, 66, -149),
	[622] = Vector3.new(-138, 66, -136),
	[623] = Vector3.new(-138, 66, -123),
	[624] = Vector3.new(-138, 66, -110),
	[625] = Vector3.new(-138, 66, -97),
	[626] = Vector3.new(-138, 66, -84),
	[627] = Vector3.new(-138, 66, -71),
	[628] = Vector3.new(-125, 66, -214),
	[629] = Vector3.new(-125, 66, -201),
	[630] = Vector3.new(-125, 66, -188),
	[631] = Vector3.new(-125, 66, -175),
	[632] = Vector3.new(-125, 66, -162),
	[633] = Vector3.new(-125, 66, -149),
	[634] = Vector3.new(-125, 66, -136),
	[635] = Vector3.new(-125, 66, -123),
	[637] = Vector3.new(-125, 66, -97),
	[638] = Vector3.new(-125, 66, -84),
	[640] = Vector3.new(108, 31, 137),
	[641] = Vector3.new(108, 31, 150),
	[642] = Vector3.new(108, 31, 163),
	[643] = Vector3.new(108, 31, 176),
	[644] = Vector3.new(108, 31, 189),
	[645] = Vector3.new(108, 31, 202),
	[646] = Vector3.new(108, 31, 215),
	[647] = Vector3.new(108, 31, 228),
	[648] = Vector3.new(108, 31, 241),
	[649] = Vector3.new(108, 31, 254),
	[650] = Vector3.new(121, 31, 137),
	[651] = Vector3.new(121, 31, 150),
	[652] = Vector3.new(121, 31, 163),
	[653] = Vector3.new(121, 31, 176),
	[654] = Vector3.new(121, 31, 189),
	[655] = Vector3.new(121, 31, 202),
	[656] = Vector3.new(121, 31, 215),
	[657] = Vector3.new(121, 31, 228),
	[658] = Vector3.new(121, 31, 241),
	[659] = Vector3.new(121, 31, 254),
	[660] = Vector3.new(134, 31, 137),
	[661] = Vector3.new(134, 31, 150),
	[662] = Vector3.new(134, 31, 163),
	[663] = Vector3.new(134, 31, 176),
	[664] = Vector3.new(134, 31, 189),
	[665] = Vector3.new(134, 31, 202),
	[666] = Vector3.new(134, 31, 215),
	[667] = Vector3.new(134, 31, 228),
	[668] = Vector3.new(134, 31, 241),
	[669] = Vector3.new(134, 31, 254),
	[670] = Vector3.new(147, 31, 137),
	[671] = Vector3.new(147, 31, 150),
	[672] = Vector3.new(147, 31, 163),
	[673] = Vector3.new(147, 31, 176),
	[674] = Vector3.new(147, 31, 189),
	[675] = Vector3.new(147, 31, 202),
	[676] = Vector3.new(147, 31, 215),
	[677] = Vector3.new(147, 31, 228),
	[678] = Vector3.new(147, 31, 241),
	[679] = Vector3.new(147, 31, 254),
	[680] = Vector3.new(160, 31, 137),
	[681] = Vector3.new(160, 31, 150),
	[682] = Vector3.new(160, 31, 163),
	[683] = Vector3.new(160, 31, 176),
	[684] = Vector3.new(160, 31, 189),
	[685] = Vector3.new(160, 31, 202),
	[686] = Vector3.new(160, 31, 215),
	[687] = Vector3.new(160, 31, 228),
	[688] = Vector3.new(160, 31, 241),
	[689] = Vector3.new(160, 31, 254),
	[690] = Vector3.new(173, 31, 137),
	[691] = Vector3.new(173, 31, 150),
	[692] = Vector3.new(173, 31, 163),
	[693] = Vector3.new(173, 31, 176),
	[694] = Vector3.new(173, 31, 189),
	[695] = Vector3.new(173, 31, 202),
	[696] = Vector3.new(173, 31, 215),
	[697] = Vector3.new(173, 31, 228),
	[698] = Vector3.new(173, 31, 241),
	[699] = Vector3.new(173, 31, 254),
	[700] = Vector3.new(186, 31, 137),
	[701] = Vector3.new(186, 31, 150),
	[702] = Vector3.new(186, 31, 163),
	[703] = Vector3.new(186, 31, 176),
	[704] = Vector3.new(186, 31, 189),
	[705] = Vector3.new(186, 31, 202),
	[706] = Vector3.new(186, 31, 215),
	[707] = Vector3.new(186, 31, 228),
	[708] = Vector3.new(186, 31, 241),
	[709] = Vector3.new(186, 31, 254),
	[710] = Vector3.new(199, 31, 137),
	[711] = Vector3.new(199, 31, 150),
	[712] = Vector3.new(199, 31, 163),
	[713] = Vector3.new(199, 31, 176),
	[714] = Vector3.new(199, 31, 189),
	[715] = Vector3.new(199, 31, 202),
	[716] = Vector3.new(199, 31, 215),
	[717] = Vector3.new(199, 31, 228),
	[718] = Vector3.new(199, 31, 241),
	[719] = Vector3.new(199, 31, 254),
	[720] = Vector3.new(212, 31, 137),
	[721] = Vector3.new(212, 31, 150),
	[722] = Vector3.new(212, 31, 163),
	[723] = Vector3.new(212, 31, 176),
	[724] = Vector3.new(212, 31, 189),
	[725] = Vector3.new(212, 31, 202),
	[726] = Vector3.new(212, 31, 215),
	[727] = Vector3.new(212, 31, 228),
	[728] = Vector3.new(212, 31, 241),
	[729] = Vector3.new(212, 31, 254),
	[730] = Vector3.new(225, 31, 137),
	[731] = Vector3.new(225, 31, 150),
	[732] = Vector3.new(225, 31, 163),
	[733] = Vector3.new(225, 31, 176),
	[734] = Vector3.new(225, 31, 189),
	[735] = Vector3.new(225, 31, 202),
	[736] = Vector3.new(225, 31, 215),
	[737] = Vector3.new(225, 31, 228),
	[738] = Vector3.new(225, 31, 241),
	[740] = Vector3.new(238, 31, 137),
	[741] = Vector3.new(238, 31, 150),
	[742] = Vector3.new(238, 31, 163),
	[743] = Vector3.new(238, 31, 176),
	[744] = Vector3.new(238, 31, 189),
	[745] = Vector3.new(238, 31, 202),
	[746] = Vector3.new(238, 31, 215),
	[747] = Vector3.new(238, 31, 228),
	[748] = Vector3.new(238, 31, 241),
	[750] = Vector3.new(251, 31, 137),
	[751] = Vector3.new(251, 31, 150),
	[752] = Vector3.new(251, 31, 163),
	[753] = Vector3.new(251, 31, 176),
	[754] = Vector3.new(251, 31, 189),
	[755] = Vector3.new(251, 31, 202),
	[756] = Vector3.new(251, 31, 215),
	[757] = Vector3.new(251, 31, 228),
	[758] = Vector3.new(251, 31, 241),
	[760] = Vector3.new(272, 31, 159),
	[761] = Vector3.new(272, 31, 172),
	[762] = Vector3.new(285, 31, 159),
	[763] = Vector3.new(285, 31, 172),
	[764] = Vector3.new(298, 31, 159),
	[765] = Vector3.new(298, 31, 172),
	[766] = Vector3.new(311, 31, 159),
	[767] = Vector3.new(311, 31, 172),
	[768] = Vector3.new(324, 31, 159),
	[769] = Vector3.new(324, 31, 172),
	[770] = Vector3.new(337, 31, 159),
	[771] = Vector3.new(337, 31, 172),
	[772] = Vector3.new(350, 31, 159),
	[773] = Vector3.new(350, 31, 172),
	[774] = Vector3.new(363, 31, 159),
	[775] = Vector3.new(363, 31, 172),
	[776] = Vector3.new(291, 49, 185),
	[777] = Vector3.new(291, 49, 198),
	[778] = Vector3.new(304, 49, 185),
	[779] = Vector3.new(304, 49, 198),
	[780] = Vector3.new(317, 49, 185),
	[781] = Vector3.new(317, 49, 198),
	[782] = Vector3.new(330, 49, 185),
	[783] = Vector3.new(330, 49, 198),
	[786] = Vector3.new(300, 59, 209),
	[787] = Vector3.new(300, 59, 222),
	[788] = Vector3.new(313, 59, 209),
	[789] = Vector3.new(313, 59, 222),
	[790] = Vector3.new(326, 59, 209),
	[791] = Vector3.new(326, 59, 222),
	[792] = Vector3.new(339, 59, 209),
	[793] = Vector3.new(339, 59, 222),
	[794] = Vector3.new(308, 71, 228),
	[795] = Vector3.new(308, 71, 241),
	[796] = Vector3.new(308, 71, 254),
	[797] = Vector3.new(321, 71, 228),
	[798] = Vector3.new(321, 71, 241),
	[799] = Vector3.new(321, 71, 254),
	[800] = Vector3.new(334, 71, 228),
	[802] = Vector3.new(334, 71, 254),
	[803] = Vector3.new(347, 71, 228),
	[804] = Vector3.new(347, 71, 241),
	[805] = Vector3.new(347, 71, 254),
	[806] = Vector3.new(-310, 69, 430),
	[807] = Vector3.new(-310, 69, 443),
	[808] = Vector3.new(-310, 69, 456),
	[809] = Vector3.new(-310, 69, 469),
	[810] = Vector3.new(-310, 69, 482),
	[811] = Vector3.new(-310, 69, 495),
	[812] = Vector3.new(-310, 69, 508),
	[813] = Vector3.new(-297, 69, 430),
	[814] = Vector3.new(-297, 69, 443),
	[815] = Vector3.new(-297, 69, 456),
	[816] = Vector3.new(-297, 69, 469),
	[817] = Vector3.new(-297, 69, 482),
	[818] = Vector3.new(-297, 69, 495),
	[819] = Vector3.new(-297, 69, 508),
	[820] = Vector3.new(-284, 69, 430),
	[821] = Vector3.new(-284, 69, 443),
	[822] = Vector3.new(-284, 69, 456),
	[823] = Vector3.new(-284, 69, 469),
	[824] = Vector3.new(-284, 69, 482),
	[825] = Vector3.new(-284, 69, 495),
	[826] = Vector3.new(-284, 69, 508),
	[827] = Vector3.new(-271, 69, 430),
	[828] = Vector3.new(-271, 69, 443),
	[829] = Vector3.new(-271, 69, 456),
	[830] = Vector3.new(-271, 69, 469),
	[831] = Vector3.new(-271, 69, 482),
	[832] = Vector3.new(-271, 69, 495),
	[833] = Vector3.new(-271, 69, 508),
	[834] = Vector3.new(-258, 69, 430),
	[835] = Vector3.new(-258, 69, 443),
	[836] = Vector3.new(-258, 69, 456),
	[837] = Vector3.new(-258, 69, 469),
	[838] = Vector3.new(-258, 69, 482),
	[839] = Vector3.new(-258, 69, 495),
	[840] = Vector3.new(-258, 69, 508),
	[841] = Vector3.new(-245, 69, 430),
	[842] = Vector3.new(-245, 69, 443),
	[843] = Vector3.new(-245, 69, 456),
	[844] = Vector3.new(-245, 69, 469),
	[845] = Vector3.new(-245, 69, 482),
	[846] = Vector3.new(-245, 69, 495),
	[847] = Vector3.new(-245, 69, 508),
	[848] = Vector3.new(-232, 69, 430),
	[849] = Vector3.new(-232, 69, 443),
	[850] = Vector3.new(-232, 69, 456),
	[851] = Vector3.new(-232, 69, 469),
	[852] = Vector3.new(-232, 69, 482),
	[853] = Vector3.new(-232, 69, 495),
	[854] = Vector3.new(-232, 69, 508),
	[855] = Vector3.new(-219, 69, 430),
	[856] = Vector3.new(-219, 69, 443),
	[857] = Vector3.new(-219, 69, 456),
	[858] = Vector3.new(-219, 69, 469),
	[859] = Vector3.new(-219, 69, 482),
	[860] = Vector3.new(-219, 69, 495),
	[861] = Vector3.new(-219, 69, 508),
	[862] = Vector3.new(-206, 69, 430),
	[863] = Vector3.new(-206, 69, 443),
	[864] = Vector3.new(-206, 69, 456),
	[865] = Vector3.new(-206, 69, 469),
	[866] = Vector3.new(-206, 69, 482),
	[867] = Vector3.new(-206, 69, 495),
	[868] = Vector3.new(-206, 69, 508),
	[869] = Vector3.new(-118, 2, 214),
	[870] = Vector3.new(-118, 2, 227),
	[871] = Vector3.new(-118, 2, 240),
	[872] = Vector3.new(-118, 2, 253),
	[873] = Vector3.new(-105, 2, 214),
	[874] = Vector3.new(-105, 2, 227),
	[875] = Vector3.new(-105, 2, 240),
	[876] = Vector3.new(-105, 2, 253),
	[877] = Vector3.new(-92, 2, 214),
	[878] = Vector3.new(-92, 2, 227),
	[879] = Vector3.new(-92, 2, 240),
	[880] = Vector3.new(-92, 2, 253),
	[881] = Vector3.new(-79, 2, 214),
	[882] = Vector3.new(-79, 2, 227),
	[883] = Vector3.new(-79, 2, 240),
	[884] = Vector3.new(-79, 2, 253),
	[885] = Vector3.new(-66, 2, 214),
	[886] = Vector3.new(-66, 2, 227),
	[887] = Vector3.new(-66, 2, 240),
	[888] = Vector3.new(-66, 2, 253),
	[889] = Vector3.new(-53, 2, 214),
	[890] = Vector3.new(-53, 2, 227),
	[891] = Vector3.new(-53, 2, 240),
	[892] = Vector3.new(-53, 2, 253),
	[893] = Vector3.new(-40, 2, 214),
	[894] = Vector3.new(-40, 2, 227),
	[895] = Vector3.new(-40, 2, 240),
	[896] = Vector3.new(-40, 2, 253),
	[897] = Vector3.new(-27, 2, 214),
	[898] = Vector3.new(-27, 2, 227),
	[899] = Vector3.new(-27, 2, 240),
	[900] = Vector3.new(-27, 2, 253),
	[901] = Vector3.new(-14, 2, 214),
	[902] = Vector3.new(-14, 2, 227),
	[903] = Vector3.new(-14, 2, 240),
	[904] = Vector3.new(-14, 2, 253),
	[905] = Vector3.new(-1, 2, 214),
	[906] = Vector3.new(-1, 2, 227),
	[907] = Vector3.new(-1, 2, 240),
	[908] = Vector3.new(-1, 2, 253),
	[909] = Vector3.new(12, 2, 214),
	[910] = Vector3.new(12, 2, 227),
	[911] = Vector3.new(12, 2, 240),
	[912] = Vector3.new(12, 2, 253),
	[913] = Vector3.new(25, 2, 214),
	[914] = Vector3.new(25, 2, 227),
	[915] = Vector3.new(25, 2, 240),
	[916] = Vector3.new(25, 2, 253),
	[917] = Vector3.new(38, 2, 214),
	[918] = Vector3.new(38, 2, 227),
	[919] = Vector3.new(38, 2, 240),
	[920] = Vector3.new(38, 2, 253),
	[921] = Vector3.new(51, 2, 214),
	[922] = Vector3.new(51, 2, 227),
	[923] = Vector3.new(51, 2, 240),
	[924] = Vector3.new(51, 2, 253),
	[925] = Vector3.new(20, 174, -241),
	[929] = Vector3.new(20, 174, -189),
	[930] = Vector3.new(20, 174, -176),
	[931] = Vector3.new(20, 174, -163),
	[932] = Vector3.new(20, 174, -150),
	[933] = Vector3.new(20, 174, -137),
	[934] = Vector3.new(20, 174, -124),
	[935] = Vector3.new(20, 174, -111),
	[936] = Vector3.new(33, 174, -241),
	[937] = Vector3.new(33, 174, -228),
	[938] = Vector3.new(33, 174, -215),
	[939] = Vector3.new(33, 174, -202),
	[940] = Vector3.new(33, 174, -189),
	[941] = Vector3.new(33, 174, -176),
	[942] = Vector3.new(33, 174, -163),
	[943] = Vector3.new(33, 174, -150),
	[944] = Vector3.new(33, 174, -137),
	[945] = Vector3.new(33, 174, -124),
	[946] = Vector3.new(33, 174, -111),
	[947] = Vector3.new(46, 174, -241),
	[948] = Vector3.new(46, 174, -228),
	[949] = Vector3.new(46, 174, -215),
	[950] = Vector3.new(46, 174, -202),
	[951] = Vector3.new(46, 174, -189),
	[952] = Vector3.new(46, 174, -176),
	[953] = Vector3.new(46, 174, -163),
	[954] = Vector3.new(46, 174, -150),
	[955] = Vector3.new(46, 174, -137),
	[956] = Vector3.new(46, 174, -124),
	[957] = Vector3.new(46, 174, -111),
	[958] = Vector3.new(59, 174, -241),
	[959] = Vector3.new(59, 174, -228),
	[960] = Vector3.new(59, 174, -215),
	[961] = Vector3.new(59, 174, -202),
	[962] = Vector3.new(59, 174, -189),
	[963] = Vector3.new(59, 174, -176),
	[964] = Vector3.new(59, 174, -163),
	[965] = Vector3.new(59, 174, -150),
	[966] = Vector3.new(59, 174, -137),
	[967] = Vector3.new(59, 174, -124),
	[968] = Vector3.new(59, 174, -111),
	[969] = Vector3.new(72, 174, -241),
	[970] = Vector3.new(72, 174, -228),
	[971] = Vector3.new(72, 174, -215),
	[972] = Vector3.new(72, 174, -202),
	[973] = Vector3.new(72, 174, -189),
	[974] = Vector3.new(72, 174, -176),
	[975] = Vector3.new(72, 174, -163),
	[976] = Vector3.new(72, 174, -150),
	[977] = Vector3.new(72, 174, -137),
	[978] = Vector3.new(72, 174, -124),
	[979] = Vector3.new(72, 174, -111),
	[980] = Vector3.new(85, 174, -241),
	[981] = Vector3.new(85, 174, -228),
	[982] = Vector3.new(85, 174, -215),
	[983] = Vector3.new(85, 174, -202),
	[984] = Vector3.new(85, 174, -189),
	[985] = Vector3.new(85, 174, -176),
	[986] = Vector3.new(85, 174, -163),
	[987] = Vector3.new(85, 174, -150),
	[988] = Vector3.new(85, 174, -137),
	[989] = Vector3.new(85, 174, -124),
	[990] = Vector3.new(85, 174, -111),
	[991] = Vector3.new(98, 174, -241),
	[992] = Vector3.new(98, 174, -228),
	[993] = Vector3.new(98, 174, -215),
	[994] = Vector3.new(98, 174, -202),
	[995] = Vector3.new(98, 174, -189),
	[996] = Vector3.new(98, 174, -176),
	[997] = Vector3.new(98, 174, -163),
	[998] = Vector3.new(98, 174, -150),
	[999] = Vector3.new(98, 174, -137),
	[1000] = Vector3.new(98, 174, -124),
	[1001] = Vector3.new(98, 174, -111),
	[1003] = Vector3.new(111, 174, -228),
	[1004] = Vector3.new(111, 174, -215),
	[1005] = Vector3.new(111, 174, -202),
	[1006] = Vector3.new(111, 174, -189),
	[1007] = Vector3.new(111, 174, -176),
	[1008] = Vector3.new(111, 174, -163),
	[1009] = Vector3.new(111, 174, -150),
	[1010] = Vector3.new(111, 174, -137),
	[1011] = Vector3.new(111, 174, -124),
	[1012] = Vector3.new(111, 174, -111),
	[1015] = Vector3.new(124, 174, -215),
	[1016] = Vector3.new(124, 174, -202),
	[1017] = Vector3.new(124, 174, -189),
	[1018] = Vector3.new(124, 174, -176),
	[1019] = Vector3.new(124, 174, -163),
	[1020] = Vector3.new(124, 174, -150),
	[1021] = Vector3.new(124, 174, -137),
	[1022] = Vector3.new(124, 174, -124),
	[1023] = Vector3.new(124, 174, -111),
	[1027] = Vector3.new(-44, 174, -129),
	[1028] = Vector3.new(-44, 174, -116),
	[1029] = Vector3.new(-44, 174, -103),
	[1030] = Vector3.new(-31, 174, -168),
	[1031] = Vector3.new(-31, 174, -155),
	[1032] = Vector3.new(-31, 174, -142),
	[1033] = Vector3.new(-31, 174, -129),
	[1034] = Vector3.new(-31, 174, -116),
	[1035] = Vector3.new(-31, 174, -103),
	[1036] = Vector3.new(-18, 174, -168),
	[1037] = Vector3.new(-18, 174, -155),
	[1038] = Vector3.new(-18, 174, -142),
	[1039] = Vector3.new(-18, 174, -129),
	[1040] = Vector3.new(-18, 174, -116),
	[1041] = Vector3.new(-18, 174, -103),
	[1048] = Vector3.new(-50, 230, -591),
	[1049] = Vector3.new(-50, 230, -578),
	[1050] = Vector3.new(-50, 230, -565),
	[1051] = Vector3.new(-50, 230, -552),
	[1052] = Vector3.new(-50, 230, -539),
	[1053] = Vector3.new(-50, 230, -526),
	[1054] = Vector3.new(-50, 230, -513),
	[1055] = Vector3.new(-50, 230, -500),
	[1056] = Vector3.new(-50, 230, -487),
	[1057] = Vector3.new(-50, 230, -474),
	[1058] = Vector3.new(-50, 230, -461),
	[1059] = Vector3.new(-37, 230, -591),
	[1060] = Vector3.new(-37, 230, -578),
	[1061] = Vector3.new(-37, 230, -565),
	[1062] = Vector3.new(-37, 230, -552),
	[1063] = Vector3.new(-37, 230, -539),
	[1064] = Vector3.new(-37, 230, -526),
	[1065] = Vector3.new(-37, 230, -513),
	[1066] = Vector3.new(-37, 230, -500),
	[1067] = Vector3.new(-37, 230, -487),
	[1068] = Vector3.new(-37, 230, -474),
	[1069] = Vector3.new(-37, 230, -461),
	[1070] = Vector3.new(-24, 230, -591),
	[1071] = Vector3.new(-24, 230, -578),
	[1072] = Vector3.new(-24, 230, -565),
	[1073] = Vector3.new(-24, 230, -552),
	[1074] = Vector3.new(-24, 230, -539),
	[1075] = Vector3.new(-24, 230, -526),
	[1076] = Vector3.new(-24, 230, -513),
	[1077] = Vector3.new(-24, 230, -500),
	[1078] = Vector3.new(-24, 230, -487),
	[1079] = Vector3.new(-24, 230, -474),
	[1080] = Vector3.new(-24, 230, -461),
	[1081] = Vector3.new(-11, 230, -591),
	[1082] = Vector3.new(-11, 230, -578),
	[1083] = Vector3.new(-11, 230, -565),
	[1084] = Vector3.new(-11, 230, -552),
	[1085] = Vector3.new(-11, 230, -539),
	[1086] = Vector3.new(-11, 230, -526),
	[1087] = Vector3.new(-11, 230, -513),
	[1088] = Vector3.new(-11, 230, -500),
	[1089] = Vector3.new(-11, 230, -487),
	[1090] = Vector3.new(-11, 230, -474),
	[1091] = Vector3.new(-11, 230, -461),
	[1092] = Vector3.new(2, 230, -591),
	[1093] = Vector3.new(2, 230, -578),
	[1094] = Vector3.new(2, 230, -565),
	[1095] = Vector3.new(2, 230, -552),
	[1096] = Vector3.new(2, 230, -539),
	[1097] = Vector3.new(2, 230, -526),
	[1098] = Vector3.new(2, 230, -513),
	[1099] = Vector3.new(2, 230, -500),
	[1100] = Vector3.new(2, 230, -487),
	[1101] = Vector3.new(2, 230, -474),
	[1102] = Vector3.new(2, 230, -461),
	[1110] = Vector3.new(15, 230, -500),
	[1111] = Vector3.new(15, 230, -487),
	[1112] = Vector3.new(15, 230, -474),
	[1113] = Vector3.new(15, 230, -461),
	[1121] = Vector3.new(28, 230, -500),
	[1122] = Vector3.new(28, 230, -487),
	[1123] = Vector3.new(28, 230, -474),
	[1124] = Vector3.new(28, 230, -461),
	[1132] = Vector3.new(41, 230, -500),
	[1133] = Vector3.new(41, 230, -487),
	[1134] = Vector3.new(41, 230, -474),
	[1135] = Vector3.new(41, 230, -461),
	[1143] = Vector3.new(54, 230, -500),
	[1144] = Vector3.new(54, 230, -487),
	[1145] = Vector3.new(54, 230, -474),
	[1146] = Vector3.new(54, 230, -461),
	[1147] = Vector3.new(67, 230, -591),
	[1148] = Vector3.new(67, 230, -578),
	[1149] = Vector3.new(67, 230, -565),
	[1150] = Vector3.new(67, 230, -552),
	[1151] = Vector3.new(67, 230, -539),
	[1152] = Vector3.new(67, 230, -526),
	[1153] = Vector3.new(67, 230, -513),
	[1154] = Vector3.new(67, 230, -500),
	[1155] = Vector3.new(67, 230, -487),
	[1156] = Vector3.new(67, 230, -474),
	[1157] = Vector3.new(67, 230, -461),
	[1158] = Vector3.new(80, 230, -591),
	[1159] = Vector3.new(80, 230, -578),
	[1160] = Vector3.new(80, 230, -565),
	[1161] = Vector3.new(80, 230, -552),
	[1162] = Vector3.new(80, 230, -539),
	[1163] = Vector3.new(80, 230, -526),
	[1164] = Vector3.new(80, 230, -513),
	[1165] = Vector3.new(80, 230, -500),
	[1166] = Vector3.new(80, 230, -487),
	[1167] = Vector3.new(80, 230, -474),
	[1168] = Vector3.new(80, 230, -461),
	[1169] = Vector3.new(93, 230, -591),
	[1170] = Vector3.new(93, 230, -578),
	[1171] = Vector3.new(93, 230, -565),
	[1172] = Vector3.new(93, 230, -552),
	[1173] = Vector3.new(93, 230, -539),
	[1174] = Vector3.new(93, 230, -526),
	[1175] = Vector3.new(93, 230, -513),
	[1176] = Vector3.new(93, 230, -500),
	[1177] = Vector3.new(93, 230, -487),
	[1178] = Vector3.new(93, 230, -474),
	[1179] = Vector3.new(93, 230, -461),
	[1180] = Vector3.new(106, 230, -591),
	[1181] = Vector3.new(106, 230, -578),
	[1182] = Vector3.new(106, 230, -565),
	[1183] = Vector3.new(106, 230, -552),
	[1184] = Vector3.new(106, 230, -539),
	[1185] = Vector3.new(106, 230, -526),
	[1186] = Vector3.new(106, 230, -513),
	[1187] = Vector3.new(106, 230, -500),
	[1188] = Vector3.new(106, 230, -487),
	[1189] = Vector3.new(106, 230, -474),
	[1190] = Vector3.new(106, 230, -461),
	[1191] = Vector3.new(119, 230, -591),
	[1192] = Vector3.new(119, 230, -578),
	[1193] = Vector3.new(119, 230, -565),
	[1194] = Vector3.new(119, 230, -552),
	[1195] = Vector3.new(119, 230, -539),
	[1196] = Vector3.new(119, 230, -526),
	[1197] = Vector3.new(119, 230, -513),
	[1198] = Vector3.new(119, 230, -500),
	[1199] = Vector3.new(119, 230, -487),
	[1200] = Vector3.new(119, 230, -474),
	[1201] = Vector3.new(119, 230, -461),
	[1202] = Vector3.new(-157, 1, 71),
	[1203] = Vector3.new(-157, 1, 84),
	[1204] = Vector3.new(-157, 1, 97),
	[1205] = Vector3.new(-157, 1, 110),
	[1206] = Vector3.new(-157, 1, 123),
	[1207] = Vector3.new(-157, 1, 136),
	[1208] = Vector3.new(-157, 1, 149),
	[1209] = Vector3.new(-157, 1, 162),
	[1210] = Vector3.new(-157, 1, 175),
	[1211] = Vector3.new(-157, 1, 188),
	[1213] = Vector3.new(-144, 1, 71),
	[1214] = Vector3.new(-144, 1, 84),
	[1215] = Vector3.new(-144, 1, 97),
	[1216] = Vector3.new(-144, 1, 110),
	[1217] = Vector3.new(-144, 1, 123),
	[1218] = Vector3.new(-144, 1, 136),
	[1219] = Vector3.new(-144, 1, 149),
	[1220] = Vector3.new(-144, 1, 162),
	[1221] = Vector3.new(-144, 1, 175),
	[1222] = Vector3.new(-144, 1, 188),
	[1223] = Vector3.new(-144, 1, 201),
	[1224] = Vector3.new(-131, 1, 71),
	[1225] = Vector3.new(-131, 1, 84),
	[1226] = Vector3.new(-131, 1, 97),
	[1227] = Vector3.new(-131, 1, 110),
	[1228] = Vector3.new(-131, 1, 123),
	[1231] = Vector3.new(-131, 1, 162),
	[1232] = Vector3.new(-131, 1, 175),
	[1233] = Vector3.new(-131, 1, 188),
	[1234] = Vector3.new(-131, 1, 201),
	[1235] = Vector3.new(-118, 1, 71),
	[1236] = Vector3.new(-118, 1, 84),
	[1237] = Vector3.new(-118, 1, 97),
	[1238] = Vector3.new(-118, 1, 110),
	[1239] = Vector3.new(-118, 1, 123),
	[1240] = Vector3.new(-118, 1, 136),
	[1241] = Vector3.new(-118, 1, 149),
	[1242] = Vector3.new(-118, 1, 162),
	[1243] = Vector3.new(-118, 1, 175),
	[1244] = Vector3.new(-118, 1, 188),
	[1245] = Vector3.new(-118, 1, 201),
	[1246] = Vector3.new(-105, 1, 71),
	[1247] = Vector3.new(-105, 1, 84),
	[1248] = Vector3.new(-105, 1, 97),
	[1249] = Vector3.new(-105, 1, 110),
	[1250] = Vector3.new(-105, 1, 123),
	[1251] = Vector3.new(-105, 1, 136),
	[1252] = Vector3.new(-105, 1, 149),
	[1253] = Vector3.new(-105, 1, 162),
	[1254] = Vector3.new(-105, 1, 175),
	[1255] = Vector3.new(-105, 1, 188),
	[1256] = Vector3.new(-105, 1, 201),
	[1257] = Vector3.new(-92, 1, 71),
	[1258] = Vector3.new(-92, 1, 84),
	[1259] = Vector3.new(-92, 1, 97),
	[1260] = Vector3.new(-92, 1, 110),
	[1261] = Vector3.new(-92, 1, 123),
	[1262] = Vector3.new(-92, 1, 136),
	[1263] = Vector3.new(-92, 1, 149),
	[1264] = Vector3.new(-92, 1, 162),
	[1265] = Vector3.new(-92, 1, 175),
	[1266] = Vector3.new(-92, 1, 188),
	[1267] = Vector3.new(-92, 1, 201),
	[1268] = Vector3.new(-79, 1, 71),
	[1269] = Vector3.new(-79, 1, 84),
	[1270] = Vector3.new(-79, 1, 97),
	[1271] = Vector3.new(-79, 1, 110),
	[1272] = Vector3.new(-79, 1, 123),
	[1273] = Vector3.new(-79, 1, 136),
	[1274] = Vector3.new(-79, 1, 149),
	[1275] = Vector3.new(-79, 1, 162),
	[1276] = Vector3.new(-79, 1, 175),
	[1277] = Vector3.new(-79, 1, 188),
	[1278] = Vector3.new(-79, 1, 201),
	[1279] = Vector3.new(-66, 1, 71),
	[1280] = Vector3.new(-66, 1, 84),
	[1281] = Vector3.new(-66, 1, 97),
	[1282] = Vector3.new(-66, 1, 110),
	[1283] = Vector3.new(-66, 1, 123),
	[1284] = Vector3.new(-66, 1, 136),
	[1285] = Vector3.new(-66, 1, 149),
	[1286] = Vector3.new(-66, 1, 162),
	[1287] = Vector3.new(-66, 1, 175),
	[1288] = Vector3.new(-66, 1, 188),
	[1289] = Vector3.new(-66, 1, 201),
	[1290] = Vector3.new(-53, 1, 71),
	[1291] = Vector3.new(-53, 1, 84),
	[1292] = Vector3.new(-53, 1, 97),
	[1294] = Vector3.new(-53, 1, 123),
	[1295] = Vector3.new(-53, 1, 136),
	[1296] = Vector3.new(-53, 1, 149),
	[1297] = Vector3.new(-53, 1, 162),
	[1298] = Vector3.new(-53, 1, 175),
	[1299] = Vector3.new(-53, 1, 188),
	[1300] = Vector3.new(-53, 1, 201),
	[1301] = Vector3.new(-40, 1, 71),
	[1302] = Vector3.new(-40, 1, 84),
	[1303] = Vector3.new(-40, 1, 97),
	[1304] = Vector3.new(-40, 1, 110),
	[1305] = Vector3.new(-40, 1, 123),
	[1306] = Vector3.new(-40, 1, 136),
	[1307] = Vector3.new(-40, 1, 149),
	[1308] = Vector3.new(-40, 1, 162),
	[1309] = Vector3.new(-40, 1, 175),
	[1310] = Vector3.new(-40, 1, 188),
	[1311] = Vector3.new(-40, 1, 201),
	[1312] = Vector3.new(-27, 1, 71),
	[1313] = Vector3.new(-27, 1, 84),
	[1314] = Vector3.new(-27, 1, 97),
	[1315] = Vector3.new(-27, 1, 110),
	[1316] = Vector3.new(-27, 1, 123),
	[1317] = Vector3.new(-27, 1, 136),
	[1318] = Vector3.new(-27, 1, 149),
	[1319] = Vector3.new(-27, 1, 162),
	[1320] = Vector3.new(-27, 1, 175),
	[1321] = Vector3.new(-27, 1, 188),
	[1322] = Vector3.new(-27, 1, 201),
	[1323] = Vector3.new(-535, 121, 470),
	[1324] = Vector3.new(-535, 121, 483),
	[1325] = Vector3.new(-535, 121, 496),
	[1326] = Vector3.new(-535, 121, 509),
	[1327] = Vector3.new(-535, 121, 522),
	[1328] = Vector3.new(-535, 121, 535),
	[1329] = Vector3.new(-535, 121, 548),
	[1330] = Vector3.new(-535, 121, 561),
	[1331] = Vector3.new(-535, 121, 574),
	[1332] = Vector3.new(-535, 121, 587),
	[1333] = Vector3.new(-535, 121, 600),
	[1334] = Vector3.new(-522, 121, 470),
	[1335] = Vector3.new(-522, 121, 483),
	[1336] = Vector3.new(-522, 121, 496),
	[1337] = Vector3.new(-522, 121, 509),
	[1338] = Vector3.new(-522, 121, 522),
	[1339] = Vector3.new(-522, 121, 535),
	[1340] = Vector3.new(-522, 121, 548),
	[1341] = Vector3.new(-522, 121, 561),
	[1342] = Vector3.new(-522, 121, 574),
	[1343] = Vector3.new(-522, 121, 587),
	[1344] = Vector3.new(-522, 121, 600),
	[1345] = Vector3.new(-509, 121, 470),
	[1346] = Vector3.new(-509, 121, 483),
	[1347] = Vector3.new(-509, 121, 496),
	[1348] = Vector3.new(-509, 121, 509),
	[1349] = Vector3.new(-509, 121, 522),
	[1350] = Vector3.new(-509, 121, 535),
	[1351] = Vector3.new(-509, 121, 548),
	[1352] = Vector3.new(-509, 121, 561),
	[1353] = Vector3.new(-509, 121, 574),
	[1354] = Vector3.new(-509, 121, 587),
	[1355] = Vector3.new(-509, 121, 600),
	[1356] = Vector3.new(-496, 121, 470),
	[1357] = Vector3.new(-496, 121, 483),
	[1358] = Vector3.new(-496, 121, 496),
	[1359] = Vector3.new(-496, 121, 509),
	[1360] = Vector3.new(-496, 121, 522),
	[1361] = Vector3.new(-496, 121, 535),
	[1362] = Vector3.new(-496, 121, 548),
	[1363] = Vector3.new(-496, 121, 561),
	[1364] = Vector3.new(-496, 121, 574),
	[1365] = Vector3.new(-496, 121, 587),
	[1366] = Vector3.new(-496, 121, 600),
	[1367] = Vector3.new(-483, 121, 470),
	[1368] = Vector3.new(-483, 121, 483),
	[1369] = Vector3.new(-483, 121, 496),
	[1370] = Vector3.new(-483, 121, 509),
	[1371] = Vector3.new(-483, 121, 522),
	[1372] = Vector3.new(-483, 121, 535),
	[1373] = Vector3.new(-483, 121, 548),
	[1374] = Vector3.new(-483, 121, 561),
	[1375] = Vector3.new(-483, 121, 574),
	[1376] = Vector3.new(-483, 121, 587),
	[1377] = Vector3.new(-483, 121, 600),
	[1378] = Vector3.new(-470, 121, 470),
	[1379] = Vector3.new(-470, 121, 483),
	[1380] = Vector3.new(-470, 121, 496),
	[1381] = Vector3.new(-470, 121, 509),
	[1382] = Vector3.new(-470, 121, 522),
	[1383] = Vector3.new(-470, 121, 535),
	[1384] = Vector3.new(-470, 121, 548),
	[1385] = Vector3.new(-470, 121, 561),
	[1386] = Vector3.new(-470, 121, 574),
	[1387] = Vector3.new(-470, 121, 587),
	[1388] = Vector3.new(-470, 121, 600),
	[1389] = Vector3.new(-457, 121, 470),
	[1390] = Vector3.new(-457, 121, 483),
	[1391] = Vector3.new(-457, 121, 496),
	[1392] = Vector3.new(-457, 121, 509),
	[1393] = Vector3.new(-457, 121, 522),
	[1394] = Vector3.new(-457, 121, 535),
	[1395] = Vector3.new(-457, 121, 548),
	[1396] = Vector3.new(-457, 121, 561),
	[1397] = Vector3.new(-457, 121, 574),
	[1398] = Vector3.new(-457, 121, 587),
	[1399] = Vector3.new(-457, 121, 600),
	[1400] = Vector3.new(-444, 121, 470),
	[1401] = Vector3.new(-444, 121, 483),
	[1402] = Vector3.new(-444, 121, 496),
	[1403] = Vector3.new(-444, 121, 509),
	[1404] = Vector3.new(-444, 121, 522),
	[1405] = Vector3.new(-444, 121, 535),
	[1406] = Vector3.new(-444, 121, 548),
	[1407] = Vector3.new(-444, 121, 561),
	[1408] = Vector3.new(-444, 121, 574),
	[1409] = Vector3.new(-444, 121, 587),
	[1410] = Vector3.new(-444, 121, 600),
	[1411] = Vector3.new(-544, 136, 369),
	[1412] = Vector3.new(-544, 136, 382),
	[1413] = Vector3.new(-544, 136, 395),
	[1414] = Vector3.new(-544, 136, 408),
	[1415] = Vector3.new(-544, 136, 421),
	[1416] = Vector3.new(-544, 136, 434),
	[1417] = Vector3.new(-544, 136, 447),
	[1418] = Vector3.new(-544, 136, 460),
	[1419] = Vector3.new(-531, 136, 369),
	[1420] = Vector3.new(-531, 136, 382),
	[1421] = Vector3.new(-531, 136, 395),
	[1422] = Vector3.new(-531, 136, 408),
	[1423] = Vector3.new(-531, 136, 421),
	[1424] = Vector3.new(-531, 136, 434),
	[1425] = Vector3.new(-531, 136, 447),
	[1426] = Vector3.new(-531, 136, 460),
	[1427] = Vector3.new(-518, 136, 369),
	[1428] = Vector3.new(-518, 136, 382),
	[1429] = Vector3.new(-518, 136, 395),
	[1430] = Vector3.new(-518, 136, 408),
	[1431] = Vector3.new(-518, 136, 421),
	[1432] = Vector3.new(-518, 136, 434),
	[1433] = Vector3.new(-518, 136, 447),
	[1434] = Vector3.new(-518, 136, 460),
	[1435] = Vector3.new(-505, 136, 369),
	[1437] = Vector3.new(-505, 136, 395),
	[1438] = Vector3.new(-505, 136, 408),
	[1439] = Vector3.new(-505, 136, 421),
	[1442] = Vector3.new(-505, 136, 460),
	[1443] = Vector3.new(-492, 136, 369),
	[1444] = Vector3.new(-492, 136, 382),
	[1445] = Vector3.new(-492, 136, 395),
	[1448] = Vector3.new(-492, 136, 434),
	[1449] = Vector3.new(-492, 136, 447),
	[1450] = Vector3.new(-492, 136, 460),
	[1451] = Vector3.new(-479, 136, 369),
	[1452] = Vector3.new(-479, 136, 382),
	[1453] = Vector3.new(-479, 136, 395),
	[1456] = Vector3.new(-479, 136, 434),
	[1457] = Vector3.new(-479, 136, 447),
	[1458] = Vector3.new(-479, 136, 460),
	[1459] = Vector3.new(-466, 136, 369),
	[1460] = Vector3.new(-466, 136, 382),
	[1461] = Vector3.new(-466, 136, 395),
	[1462] = Vector3.new(-466, 136, 408),
	[1463] = Vector3.new(-466, 136, 421),
	[1464] = Vector3.new(-466, 136, 434),
	[1465] = Vector3.new(-466, 136, 447),
	[1466] = Vector3.new(-466, 136, 460),
	[1467] = Vector3.new(-453, 136, 369),
	[1468] = Vector3.new(-453, 136, 382),
	[1469] = Vector3.new(-453, 136, 395),
	[1470] = Vector3.new(-453, 136, 408),
	[1471] = Vector3.new(-453, 136, 421),
	[1472] = Vector3.new(-453, 136, 434),
	[1473] = Vector3.new(-453, 136, 447),
	[1474] = Vector3.new(-453, 136, 460),
	[1475] = Vector3.new(-440, 136, 369),
	[1476] = Vector3.new(-440, 136, 382),
	[1477] = Vector3.new(-440, 136, 395),
	[1478] = Vector3.new(-440, 136, 408),
	[1479] = Vector3.new(-440, 136, 421),
	[1480] = Vector3.new(-440, 136, 434),
	[1481] = Vector3.new(-440, 136, 447),
	[1482] = Vector3.new(-440, 136, 460),
	[1483] = Vector3.new(-372, 66, -252),
	[1484] = Vector3.new(-372, 66, -239),
	[1485] = Vector3.new(-372, 66, -226),
	[1486] = Vector3.new(-359, 66, -252),
	[1487] = Vector3.new(-359, 66, -239),
	[1488] = Vector3.new(-359, 66, -226),
	[1489] = Vector3.new(-346, 66, -252),
	[1490] = Vector3.new(-346, 66, -239),
	[1491] = Vector3.new(-346, 66, -226),
	[1492] = Vector3.new(-333, 66, -252),
	[1493] = Vector3.new(-333, 66, -239),
	[1494] = Vector3.new(-333, 66, -226),
	[1495] = Vector3.new(-320, 66, -252),
	[1496] = Vector3.new(-320, 66, -239),
	[1497] = Vector3.new(-320, 66, -226),
	[1498] = Vector3.new(-307, 66, -252),
	[1499] = Vector3.new(-307, 66, -239),
	[1500] = Vector3.new(-307, 66, -226),
	[1501] = Vector3.new(-294, 66, -252),
	[1502] = Vector3.new(-294, 66, -239),
	[1503] = Vector3.new(-294, 66, -226),
	[1504] = Vector3.new(-281, 66, -252),
	[1505] = Vector3.new(-281, 66, -239),
	[1506] = Vector3.new(-281, 66, -226),
	[1507] = Vector3.new(-268, 66, -252),
	[1508] = Vector3.new(-268, 66, -239),
	[1509] = Vector3.new(-268, 66, -226),
	[1510] = Vector3.new(-255, 66, -252),
	[1511] = Vector3.new(-255, 66, -239),
	[1512] = Vector3.new(-255, 66, -226),
	[1513] = Vector3.new(-242, 66, -252),
	[1514] = Vector3.new(-242, 66, -239),
	[1515] = Vector3.new(-242, 66, -226),
	[1517] = Vector3.new(-435, 66, -48),
	[1518] = Vector3.new(-435, 66, -35),
	[1519] = Vector3.new(-435, 66, -22),
	[1520] = Vector3.new(-435, 66, -9),
	[1521] = Vector3.new(-435, 66, 4),
	[1522] = Vector3.new(-435, 66, 17),
	[1523] = Vector3.new(-435, 66, 30),
	[1526] = Vector3.new(-422, 66, -61),
	[1527] = Vector3.new(-422, 66, -48),
	[1528] = Vector3.new(-422, 66, -35),
	[1529] = Vector3.new(-422, 66, -22),
	[1530] = Vector3.new(-422, 66, -9),
	[1531] = Vector3.new(-422, 66, 4),
	[1532] = Vector3.new(-422, 66, 17),
	[1533] = Vector3.new(-422, 66, 30),
	[1534] = Vector3.new(-422, 66, 43),
	[1536] = Vector3.new(-409, 66, -61),
	[1537] = Vector3.new(-409, 66, -48),
	[1538] = Vector3.new(-409, 66, -35),
	[1539] = Vector3.new(-409, 66, -22),
	[1540] = Vector3.new(-409, 66, -9),
	[1541] = Vector3.new(-409, 66, 4),
	[1542] = Vector3.new(-409, 66, 17),
	[1543] = Vector3.new(-409, 66, 30),
	[1544] = Vector3.new(-409, 66, 43),
	[1545] = Vector3.new(-409, 66, 56),
	[1546] = Vector3.new(-396, 66, -61),
	[1547] = Vector3.new(-396, 66, -48),
	[1548] = Vector3.new(-396, 66, -35),
	[1549] = Vector3.new(-396, 66, -22),
	[1550] = Vector3.new(-396, 66, -9),
	[1551] = Vector3.new(-396, 66, 4),
	[1552] = Vector3.new(-396, 66, 17),
	[1553] = Vector3.new(-396, 66, 30),
	[1554] = Vector3.new(-396, 66, 43),
	[1555] = Vector3.new(-396, 66, 56),
	[1556] = Vector3.new(-383, 66, -61),
	[1557] = Vector3.new(-383, 66, -48),
	[1558] = Vector3.new(-383, 66, -35),
	[1559] = Vector3.new(-383, 66, -22),
	[1560] = Vector3.new(-383, 66, -9),
	[1561] = Vector3.new(-383, 66, 4),
	[1562] = Vector3.new(-383, 66, 17),
	[1563] = Vector3.new(-383, 66, 30),
	[1564] = Vector3.new(-383, 66, 43),
	[1565] = Vector3.new(-383, 66, 56),
	[1566] = Vector3.new(-474, 66, -110),
	[1567] = Vector3.new(-474, 66, -97),
	[1568] = Vector3.new(-474, 66, -84),
	[1569] = Vector3.new(-461, 66, -110),
	[1570] = Vector3.new(-461, 66, -97),
	[1571] = Vector3.new(-461, 66, -84),
	[1573] = Vector3.new(-448, 66, -97),
	[1574] = Vector3.new(-448, 66, -84),
	[1576] = Vector3.new(-435, 66, -97),
	[1577] = Vector3.new(-435, 66, -84),
	[1580] = Vector3.new(-422, 66, -84),
	[1583] = Vector3.new(-409, 66, -84),
	[1585] = Vector3.new(-396, 66, -97),
	[1586] = Vector3.new(-396, 66, -84),
	[1587] = Vector3.new(-383, 66, -110),
	[1588] = Vector3.new(-383, 66, -97),
	[1589] = Vector3.new(-383, 66, -84),
	[1590] = Vector3.new(-474, 88, -129),
	[1591] = Vector3.new(-474, 88, -116),
	[1592] = Vector3.new(-461, 88, -129),
	[1593] = Vector3.new(-461, 88, -116),
	[1594] = Vector3.new(-448, 88, -129),
	[1595] = Vector3.new(-448, 88, -116),
	[1596] = Vector3.new(-435, 88, -129),
	[1597] = Vector3.new(-435, 88, -116),
	[1598] = Vector3.new(-422, 88, -129),
	[1599] = Vector3.new(-422, 88, -116),
	[1600] = Vector3.new(-409, 88, -129),
	[1601] = Vector3.new(-409, 88, -116),
	[1602] = Vector3.new(-396, 88, -129),
	[1603] = Vector3.new(-396, 88, -116),
	[1604] = Vector3.new(-383, 88, -129),
	[1605] = Vector3.new(-383, 88, -116),
	[1606] = Vector3.new(-396, 88, -245),
	[1607] = Vector3.new(-396, 88, -232),
	[1608] = Vector3.new(-396, 88, -219),
	[1609] = Vector3.new(-396, 88, -206),
	[1610] = Vector3.new(-396, 88, -193),
	[1611] = Vector3.new(-396, 88, -180),
	[1612] = Vector3.new(-396, 88, -167),
	[1613] = Vector3.new(-396, 88, -154),
	[1614] = Vector3.new(-396, 88, -141),
	[1615] = Vector3.new(-383, 88, -245),
	[1616] = Vector3.new(-383, 88, -232),
	[1617] = Vector3.new(-383, 88, -219),
	[1618] = Vector3.new(-383, 88, -206),
	[1619] = Vector3.new(-383, 88, -193),
	[1620] = Vector3.new(-383, 88, -180),
	[1621] = Vector3.new(-383, 88, -167),
	[1622] = Vector3.new(-383, 88, -154),
	[1623] = Vector3.new(-383, 88, -141),
	[1624] = Vector3.new(-472, 102, -247),
	[1625] = Vector3.new(-472, 102, -234),
	[1626] = Vector3.new(-472, 102, -221),
	[1627] = Vector3.new(-472, 102, -208),
	[1628] = Vector3.new(-459, 102, -247),
	[1629] = Vector3.new(-459, 102, -234),
	[1630] = Vector3.new(-459, 102, -221),
	[1631] = Vector3.new(-459, 102, -208),
	[1632] = Vector3.new(-446, 102, -247),
	[1633] = Vector3.new(-446, 102, -234),
	[1634] = Vector3.new(-446, 102, -221),
	[1635] = Vector3.new(-446, 102, -208),
	[1636] = Vector3.new(-470, 109, -188),
	[1637] = Vector3.new(-470, 109, -175),
	[1638] = Vector3.new(-470, 109, -162),
	[1639] = Vector3.new(-470, 109, -149),
	[1640] = Vector3.new(-470, 109, -136),
	[1641] = Vector3.new(-457, 109, -188),
	[1644] = Vector3.new(-457, 109, -149),
	[1645] = Vector3.new(-457, 109, -136),
	[1646] = Vector3.new(-444, 109, -188),
	[1649] = Vector3.new(-444, 109, -149),
	[1650] = Vector3.new(-444, 109, -136),
	[1651] = Vector3.new(-431, 109, -188),
	[1652] = Vector3.new(-431, 109, -175),
	[1655] = Vector3.new(-431, 109, -136),
	[1656] = Vector3.new(-418, 109, -188),
	[1657] = Vector3.new(-418, 109, -175),
	[1658] = Vector3.new(-418, 109, -162),
	[1659] = Vector3.new(-418, 109, -149),
	[1660] = Vector3.new(-418, 109, -136),
	[1661] = Vector3.new(-405, 109, -188),
	[1662] = Vector3.new(-405, 109, -175),
	[1663] = Vector3.new(-405, 109, -162),
	[1664] = Vector3.new(-405, 109, -149),
	[1665] = Vector3.new(-405, 109, -136),
	[1667] = Vector3.new(-531, 66, -10),
	[1668] = Vector3.new(-531, 66, 3),
	[1669] = Vector3.new(-531, 66, 16),
	[1671] = Vector3.new(-518, 66, -23),
	[1675] = Vector3.new(-518, 66, 29),
	[1676] = Vector3.new(-505, 66, -23),
	[1680] = Vector3.new(-505, 66, 29),
	[1681] = Vector3.new(-492, 66, -23),
	[1682] = Vector3.new(-492, 66, -10),
	[1683] = Vector3.new(-492, 66, 3),
	[1684] = Vector3.new(-492, 66, 16),
	[1685] = Vector3.new(-492, 66, 29),
	[1686] = Vector3.new(-479, 66, -23),
	[1687] = Vector3.new(-479, 66, -10),
	[1688] = Vector3.new(-479, 66, 3),
	[1689] = Vector3.new(-479, 66, 16),
	[1690] = Vector3.new(-479, 66, 29),
	[1691] = Vector3.new(-466, 66, -23),
	[1692] = Vector3.new(-466, 66, -10),
	[1693] = Vector3.new(-466, 66, 3),
	[1694] = Vector3.new(-466, 66, 16),
	[1695] = Vector3.new(-466, 66, 29),
	[1696] = Vector3.new(197, 66, -247),
	[1697] = Vector3.new(197, 66, -234),
	[1698] = Vector3.new(197, 66, -221),
	[1699] = Vector3.new(197, 66, -208),
	[1700] = Vector3.new(197, 66, -195),
	[1701] = Vector3.new(197, 66, -182),
	[1702] = Vector3.new(197, 66, -169),
	[1703] = Vector3.new(210, 66, -247),
	[1704] = Vector3.new(210, 66, -234),
	[1705] = Vector3.new(210, 66, -221),
	[1706] = Vector3.new(210, 66, -208),
	[1707] = Vector3.new(210, 66, -195),
	[1708] = Vector3.new(210, 66, -182),
	[1709] = Vector3.new(210, 66, -169),
	[1710] = Vector3.new(223, 66, -247),
	[1711] = Vector3.new(223, 66, -234),
	[1712] = Vector3.new(223, 66, -221),
	[1713] = Vector3.new(223, 66, -208),
	[1714] = Vector3.new(223, 66, -195),
	[1715] = Vector3.new(223, 66, -182),
	[1716] = Vector3.new(223, 66, -169),
	[1717] = Vector3.new(236, 66, -247),
	[1718] = Vector3.new(236, 66, -234),
	[1719] = Vector3.new(236, 66, -221),
	[1720] = Vector3.new(236, 66, -208),
	[1721] = Vector3.new(236, 66, -195),
	[1722] = Vector3.new(236, 66, -182),
	[1723] = Vector3.new(236, 66, -169),
	[1724] = Vector3.new(249, 66, -247),
	[1725] = Vector3.new(249, 66, -234),
	[1726] = Vector3.new(249, 66, -221),
	[1727] = Vector3.new(249, 66, -208),
	[1728] = Vector3.new(249, 66, -195),
	[1729] = Vector3.new(249, 66, -182),
	[1730] = Vector3.new(249, 66, -169),
	[1731] = Vector3.new(262, 66, -247),
	[1732] = Vector3.new(262, 66, -234),
	[1733] = Vector3.new(262, 66, -221),
	[1734] = Vector3.new(262, 66, -208),
	[1735] = Vector3.new(262, 66, -195),
	[1736] = Vector3.new(262, 66, -182),
	[1737] = Vector3.new(262, 66, -169),
	[1738] = Vector3.new(275, 66, -247),
	[1739] = Vector3.new(275, 66, -234),
	[1740] = Vector3.new(275, 66, -221),
	[1741] = Vector3.new(275, 66, -208),
	[1742] = Vector3.new(275, 66, -195),
	[1743] = Vector3.new(275, 66, -182),
	[1744] = Vector3.new(275, 66, -169),
	[1745] = Vector3.new(288, 66, -247),
	[1746] = Vector3.new(288, 66, -234),
	[1747] = Vector3.new(288, 66, -221),
	[1748] = Vector3.new(288, 66, -208),
	[1749] = Vector3.new(288, 66, -195),
	[1750] = Vector3.new(288, 66, -182),
	[1751] = Vector3.new(288, 66, -169),
	[1752] = Vector3.new(301, 66, -247),
	[1753] = Vector3.new(301, 66, -234),
	[1754] = Vector3.new(301, 66, -221),
	[1755] = Vector3.new(301, 66, -208),
	[1756] = Vector3.new(301, 66, -195),
	[1757] = Vector3.new(301, 66, -182),
	[1758] = Vector3.new(301, 66, -169),
	[1759] = Vector3.new(314, 66, -247),
	[1760] = Vector3.new(314, 66, -234),
	[1761] = Vector3.new(314, 66, -221),
	[1762] = Vector3.new(314, 66, -208),
	[1763] = Vector3.new(314, 66, -195),
	[1764] = Vector3.new(314, 66, -182),
	[1765] = Vector3.new(314, 66, -169),
	[1766] = Vector3.new(130, 66, -139),
	[1767] = Vector3.new(130, 66, -126),
	[1768] = Vector3.new(130, 66, -113),
	[1769] = Vector3.new(130, 66, -100),
	[1770] = Vector3.new(130, 66, -87),
	[1771] = Vector3.new(143, 66, -139),
	[1772] = Vector3.new(143, 66, -126),
	[1773] = Vector3.new(143, 66, -113),
	[1774] = Vector3.new(143, 66, -100),
	[1775] = Vector3.new(143, 66, -87),
	[1776] = Vector3.new(156, 66, -139),
	[1777] = Vector3.new(156, 66, -126),
	[1778] = Vector3.new(156, 66, -113),
	[1779] = Vector3.new(156, 66, -100),
	[1780] = Vector3.new(156, 66, -87),
	[1781] = Vector3.new(169, 66, -139),
	[1782] = Vector3.new(169, 66, -126),
	[1783] = Vector3.new(169, 66, -113),
	[1784] = Vector3.new(169, 66, -100),
	[1785] = Vector3.new(169, 66, -87),
	[1786] = Vector3.new(182, 66, -139),
	[1787] = Vector3.new(182, 66, -126),
	[1788] = Vector3.new(182, 66, -113),
	[1789] = Vector3.new(182, 66, -100),
	[1790] = Vector3.new(182, 66, -87),
	[1792] = Vector3.new(195, 66, -126),
	[1793] = Vector3.new(195, 66, -113),
	[1794] = Vector3.new(195, 66, -100),
	[1795] = Vector3.new(195, 66, -87),
	[1797] = Vector3.new(208, 66, -126),
	[1798] = Vector3.new(208, 66, -113),
	[1799] = Vector3.new(208, 66, -100),
	[1800] = Vector3.new(208, 66, -87),
	[1801] = Vector3.new(221, 66, -139),
	[1802] = Vector3.new(221, 66, -126),
	[1803] = Vector3.new(221, 66, -113),
	[1804] = Vector3.new(221, 66, -100),
	[1805] = Vector3.new(221, 66, -87),
	[1806] = Vector3.new(234, 66, -139),
	[1807] = Vector3.new(234, 66, -126),
	[1808] = Vector3.new(234, 66, -113),
	[1809] = Vector3.new(234, 66, -100),
	[1810] = Vector3.new(234, 66, -87),
	[1811] = Vector3.new(247, 66, -139),
	[1812] = Vector3.new(247, 66, -126),
	[1813] = Vector3.new(247, 66, -113),
	[1814] = Vector3.new(247, 66, -100),
	[1815] = Vector3.new(247, 66, -87),
	[1816] = Vector3.new(260, 66, -139),
	[1817] = Vector3.new(260, 66, -126),
	[1818] = Vector3.new(260, 66, -113),
	[1819] = Vector3.new(260, 66, -100),
	[1820] = Vector3.new(260, 66, -87),
	[1821] = Vector3.new(273, 66, -139),
	[1822] = Vector3.new(273, 66, -126),
	[1823] = Vector3.new(273, 66, -113),
	[1824] = Vector3.new(273, 66, -100),
	[1825] = Vector3.new(273, 66, -87),
	[1826] = Vector3.new(286, 66, -139),
	[1827] = Vector3.new(286, 66, -126),
	[1828] = Vector3.new(286, 66, -113),
	[1829] = Vector3.new(286, 66, -100),
	[1830] = Vector3.new(286, 66, -87),
	[1831] = Vector3.new(-389, 18, 90),
	[1832] = Vector3.new(-389, 18, 103),
	[1833] = Vector3.new(-389, 18, 116),
	[1838] = Vector3.new(-376, 18, 90),
	[1839] = Vector3.new(-376, 18, 103),
	[1840] = Vector3.new(-376, 18, 116),
	[1841] = Vector3.new(-376, 18, 129),
	[1842] = Vector3.new(-376, 18, 142),
	[1843] = Vector3.new(-376, 18, 155),
	[1844] = Vector3.new(-376, 18, 168),
	[1845] = Vector3.new(-363, 18, 90),
	[1846] = Vector3.new(-363, 18, 103),
	[1847] = Vector3.new(-363, 18, 116),
	[1848] = Vector3.new(-363, 18, 129),
	[1849] = Vector3.new(-363, 18, 142),
	[1850] = Vector3.new(-363, 18, 155),
	[1851] = Vector3.new(-363, 18, 168),
	[1852] = Vector3.new(-350, 18, 90),
	[1853] = Vector3.new(-350, 18, 103),
	[1854] = Vector3.new(-350, 18, 116),
	[1855] = Vector3.new(-350, 18, 129),
	[1856] = Vector3.new(-350, 18, 142),
	[1857] = Vector3.new(-350, 18, 155),
	[1858] = Vector3.new(-350, 18, 168),
	[1859] = Vector3.new(-337, 18, 90),
	[1860] = Vector3.new(-337, 18, 103),
	[1861] = Vector3.new(-337, 18, 116),
	[1862] = Vector3.new(-337, 18, 129),
	[1863] = Vector3.new(-337, 18, 142),
	[1864] = Vector3.new(-337, 18, 155),
	[1865] = Vector3.new(-337, 18, 168),
	[1866] = Vector3.new(-324, 18, 90),
	[1867] = Vector3.new(-324, 18, 103),
	[1868] = Vector3.new(-324, 18, 116),
	[1869] = Vector3.new(-324, 18, 129),
	[1870] = Vector3.new(-324, 18, 142),
	[1871] = Vector3.new(-324, 18, 155),
	[1872] = Vector3.new(-324, 18, 168),
	[1873] = Vector3.new(-311, 18, 90),
	[1874] = Vector3.new(-311, 18, 103),
	[1875] = Vector3.new(-311, 18, 116),
	[1876] = Vector3.new(-311, 18, 129),
	[1877] = Vector3.new(-311, 18, 142),
	[1878] = Vector3.new(-311, 18, 155),
	[1879] = Vector3.new(-311, 18, 168),
	[1880] = Vector3.new(-298, 18, 90),
	[1881] = Vector3.new(-298, 18, 103),
	[1882] = Vector3.new(-298, 18, 116),
	[1883] = Vector3.new(-298, 18, 129),
	[1884] = Vector3.new(-298, 18, 142),
	[1885] = Vector3.new(-298, 18, 155),
	[1886] = Vector3.new(-298, 18, 168),
	[1887] = Vector3.new(-285, 18, 90),
	[1888] = Vector3.new(-285, 18, 103),
	[1889] = Vector3.new(-285, 18, 116),
	[1890] = Vector3.new(-285, 18, 129),
	[1891] = Vector3.new(-285, 18, 142),
	[1892] = Vector3.new(-285, 18, 155),
	[1893] = Vector3.new(-285, 18, 168),
	[1894] = Vector3.new(-272, 18, 90),
	[1895] = Vector3.new(-272, 18, 103),
	[1896] = Vector3.new(-272, 18, 116),
	[1897] = Vector3.new(-272, 18, 129),
	[1898] = Vector3.new(-272, 18, 142),
	[1899] = Vector3.new(-272, 18, 155),
	[1900] = Vector3.new(-272, 18, 168),
	[1906] = Vector3.new(-379, 18, 188),
	[1907] = Vector3.new(-379, 18, 201),
	[1908] = Vector3.new(-379, 18, 214),
	[1909] = Vector3.new(-379, 18, 227),
	[1910] = Vector3.new(-379, 18, 240),
	[1911] = Vector3.new(-366, 18, 188),
	[1912] = Vector3.new(-366, 18, 201),
	[1913] = Vector3.new(-366, 18, 214),
	[1914] = Vector3.new(-366, 18, 227),
	[1915] = Vector3.new(-366, 18, 240),
	[1916] = Vector3.new(-353, 18, 188),
	[1917] = Vector3.new(-353, 18, 201),
	[1918] = Vector3.new(-353, 18, 214),
	[1919] = Vector3.new(-353, 18, 227),
	[1920] = Vector3.new(-353, 18, 240),
	[1921] = Vector3.new(-340, 18, 188),
	[1922] = Vector3.new(-340, 18, 201),
	[1923] = Vector3.new(-340, 18, 214),
	[1924] = Vector3.new(-340, 18, 227),
	[1925] = Vector3.new(-340, 18, 240),
	[1926] = Vector3.new(-327, 18, 188),
	[1927] = Vector3.new(-327, 18, 201),
	[1928] = Vector3.new(-327, 18, 214),
	[1929] = Vector3.new(-327, 18, 227),
	[1930] = Vector3.new(-327, 18, 240),
	[1931] = Vector3.new(-314, 18, 188),
	[1932] = Vector3.new(-314, 18, 201),
	[1933] = Vector3.new(-314, 18, 214),
	[1934] = Vector3.new(-314, 18, 227),
	[1935] = Vector3.new(-314, 18, 240),
	[1936] = Vector3.new(-423, 44, 264),
	[1937] = Vector3.new(-423, 44, 277),
	[1938] = Vector3.new(-423, 44, 290),
	[1939] = Vector3.new(-423, 44, 303),
	[1940] = Vector3.new(-410, 44, 264),
	[1943] = Vector3.new(-410, 44, 303),
	[1944] = Vector3.new(-397, 44, 264),
	[1945] = Vector3.new(-397, 44, 277),
	[1946] = Vector3.new(-397, 44, 290),
	[1947] = Vector3.new(-397, 44, 303),
	[1948] = Vector3.new(-384, 44, 264),
	[1949] = Vector3.new(-384, 44, 277),
	[1950] = Vector3.new(-384, 44, 290),
	[1951] = Vector3.new(-384, 44, 303),
	[1952] = Vector3.new(-371, 44, 264),
	[1953] = Vector3.new(-371, 44, 277),
	[1954] = Vector3.new(-371, 44, 290),
	[1955] = Vector3.new(-371, 44, 303),
	[1956] = Vector3.new(-358, 44, 264),
	[1957] = Vector3.new(-358, 44, 277),
	[1958] = Vector3.new(-358, 44, 290),
	[1959] = Vector3.new(-358, 44, 303),
	[1961] = Vector3.new(-345, 44, 277),
	[1962] = Vector3.new(-345, 44, 290),
	[1963] = Vector3.new(-345, 44, 303),
	[1965] = Vector3.new(-332, 44, 277),
	[1966] = Vector3.new(-332, 44, 290),
	[1967] = Vector3.new(-332, 44, 303),
	[1969] = Vector3.new(-319, 44, 277),
	[1970] = Vector3.new(-319, 44, 290),
	[1971] = Vector3.new(-319, 44, 303),
	[1973] = Vector3.new(-306, 44, 277),
	[1974] = Vector3.new(-306, 44, 290),
	[1975] = Vector3.new(-306, 44, 303),
	[1977] = Vector3.new(-293, 44, 277),
	[1978] = Vector3.new(-293, 44, 290),
	[1979] = Vector3.new(-293, 44, 303),
	[1980] = Vector3.new(-385, 18, 317),
	[1981] = Vector3.new(-385, 18, 330),
	[1982] = Vector3.new(-372, 18, 317),
	[1984] = Vector3.new(-359, 18, 317),
	[1985] = Vector3.new(-359, 18, 330),
	[1986] = Vector3.new(-346, 18, 317),
	[1987] = Vector3.new(-346, 18, 330),
	[1988] = Vector3.new(-333, 18, 317),
	[1989] = Vector3.new(-333, 18, 330),
	[1990] = Vector3.new(-320, 18, 317),
	[1991] = Vector3.new(-320, 18, 330),
	[1992] = Vector3.new(-307, 18, 317),
	[1993] = Vector3.new(-307, 18, 330),
	[1994] = Vector3.new(-294, 18, 317),
	[1995] = Vector3.new(-294, 18, 330),
	[1996] = Vector3.new(-281, 18, 317),
	[1997] = Vector3.new(-281, 18, 330),
	[1998] = Vector3.new(-382, 66, 175),
	[1999] = Vector3.new(-382, 66, 188),
	[2005] = Vector3.new(-369, 66, 175),
	[2006] = Vector3.new(-369, 66, 188),
	[2010] = Vector3.new(-369, 66, 240),
	[2011] = Vector3.new(-369, 66, 253),
	[2012] = Vector3.new(-356, 66, 175),
	[2013] = Vector3.new(-356, 66, 188),
	[2017] = Vector3.new(-356, 66, 240),
	[2018] = Vector3.new(-356, 66, 253),
	[2019] = Vector3.new(-343, 66, 175),
	[2020] = Vector3.new(-343, 66, 188),
	[2021] = Vector3.new(-343, 66, 201),
	[2022] = Vector3.new(-343, 66, 214),
	[2023] = Vector3.new(-343, 66, 227),
	[2024] = Vector3.new(-343, 66, 240),
	[2026] = Vector3.new(-330, 66, 175),
	[2027] = Vector3.new(-330, 66, 188),
	[2028] = Vector3.new(-330, 66, 201),
	[2029] = Vector3.new(-330, 66, 214),
	[2030] = Vector3.new(-330, 66, 227),
	[2031] = Vector3.new(-330, 66, 240),
	[2033] = Vector3.new(-317, 66, 175),
	[2034] = Vector3.new(-317, 66, 188),
	[2035] = Vector3.new(-317, 66, 201),
	[2036] = Vector3.new(-317, 66, 214),
	[2037] = Vector3.new(-317, 66, 227),
	[2038] = Vector3.new(-317, 66, 240),
	[2039] = Vector3.new(-317, 66, 253),
	[2040] = Vector3.new(-304, 66, 175),
	[2041] = Vector3.new(-304, 66, 188),
	[2042] = Vector3.new(-304, 66, 201),
	[2043] = Vector3.new(-304, 66, 214),
	[2044] = Vector3.new(-304, 66, 227),
	[2045] = Vector3.new(-304, 66, 240),
	[2046] = Vector3.new(-304, 66, 253),
	[2047] = Vector3.new(-379, 48, 359),
	[2048] = Vector3.new(-379, 48, 372),
	[2049] = Vector3.new(-379, 48, 385),
	[2050] = Vector3.new(-379, 48, 398),
	[2051] = Vector3.new(-366, 48, 359),
	[2052] = Vector3.new(-366, 48, 372),
	[2053] = Vector3.new(-366, 48, 385),
	[2054] = Vector3.new(-366, 48, 398),
	[2055] = Vector3.new(-353, 48, 359),
	[2056] = Vector3.new(-353, 48, 372),
	[2057] = Vector3.new(-353, 48, 385),
	[2059] = Vector3.new(-340, 48, 359),
	[2060] = Vector3.new(-340, 48, 372),
	[2061] = Vector3.new(-340, 48, 385),
	[2062] = Vector3.new(-340, 48, 398),
	[2063] = Vector3.new(-327, 48, 359),
	[2064] = Vector3.new(-327, 48, 372),
	[2065] = Vector3.new(-327, 48, 385),
	[2066] = Vector3.new(-327, 48, 398),
	[2067] = Vector3.new(-314, 48, 359),
	[2068] = Vector3.new(-314, 48, 372),
	[2069] = Vector3.new(-314, 48, 385),
	[2070] = Vector3.new(-314, 48, 398),
	[2071] = Vector3.new(-301, 48, 359),
	[2072] = Vector3.new(-301, 48, 372),
	[2073] = Vector3.new(-301, 48, 385),
	[2074] = Vector3.new(-301, 48, 398),
	[2075] = Vector3.new(-523, 48, 384),
	[2076] = Vector3.new(-523, 48, 397),
	[2077] = Vector3.new(-523, 48, 410),
	[2078] = Vector3.new(-510, 48, 384),
	[2079] = Vector3.new(-510, 48, 397),
	[2080] = Vector3.new(-510, 48, 410),
	[2081] = Vector3.new(-497, 48, 384),
	[2082] = Vector3.new(-497, 48, 397),
	[2084] = Vector3.new(-484, 48, 384),
	[2085] = Vector3.new(-484, 48, 397),
	[2087] = Vector3.new(-471, 48, 384),
	[2088] = Vector3.new(-471, 48, 397),
	[2090] = Vector3.new(-458, 48, 384),
	[2091] = Vector3.new(-458, 48, 397),
	[2093] = Vector3.new(-445, 48, 384),
	[2094] = Vector3.new(-445, 48, 397),
	[2096] = Vector3.new(-432, 48, 384),
	[2097] = Vector3.new(-432, 48, 397),
	[2099] = Vector3.new(-419, 48, 384),
	[2100] = Vector3.new(-419, 48, 397),
	[2103] = Vector3.new(-406, 48, 397),
	[2105] = Vector3.new(-393, 48, 384),
	[2106] = Vector3.new(-393, 48, 397),
	[2107] = Vector3.new(-393, 48, 410),
	[2120] = Vector3.new(-496, 48, 427),
	[2121] = Vector3.new(-496, 48, 440),
	[2122] = Vector3.new(-496, 48, 453),
	[2123] = Vector3.new(-496, 48, 466),
	[2124] = Vector3.new(-496, 48, 479),
	[2125] = Vector3.new(-496, 48, 492),
	[2126] = Vector3.new(-496, 48, 505),
	[2127] = Vector3.new(-496, 48, 518),
	[2128] = Vector3.new(-496, 48, 531),
	[2129] = Vector3.new(-496, 48, 544),
	[2130] = Vector3.new(-496, 48, 557),
	[2131] = Vector3.new(-496, 48, 570),
	[2144] = Vector3.new(-432, 70, 426),
	[2145] = Vector3.new(-432, 70, 439),
	[2146] = Vector3.new(-432, 70, 452),
	[2147] = Vector3.new(-432, 70, 465),
	[2148] = Vector3.new(-419, 70, 426),
	[2149] = Vector3.new(-419, 70, 439),
	[2150] = Vector3.new(-419, 70, 452),
	[2151] = Vector3.new(-419, 70, 465),
	[2152] = Vector3.new(-406, 70, 426),
	[2153] = Vector3.new(-406, 70, 439),
	[2154] = Vector3.new(-406, 70, 452),
	[2155] = Vector3.new(-406, 70, 465),
	[2156] = Vector3.new(-393, 70, 426),
	[2157] = Vector3.new(-393, 70, 439),
	[2158] = Vector3.new(-393, 70, 452),
	[2159] = Vector3.new(-393, 70, 465),
	[2168] = Vector3.new(-358, 80, 449),
	[2169] = Vector3.new(-358, 80, 462),
	[2170] = Vector3.new(-345, 80, 436),
	[2171] = Vector3.new(-345, 80, 449),
	[2172] = Vector3.new(-345, 80, 462),
	[2173] = Vector3.new(-332, 80, 436),
	[2174] = Vector3.new(-332, 80, 449),
	[2175] = Vector3.new(-332, 80, 462),
	[2176] = Vector3.new(-319, 80, 436),
	[2177] = Vector3.new(-319, 80, 449),
	[2178] = Vector3.new(-319, 80, 462),
	[2179] = Vector3.new(-14, 2, 162),
	[2180] = Vector3.new(-14, 2, 175),
	[2181] = Vector3.new(-14, 2, 188),
	[2182] = Vector3.new(-14, 2, 201),
	[2183] = Vector3.new(-1, 2, 162),
	[2184] = Vector3.new(-1, 2, 175),
	[2185] = Vector3.new(-1, 2, 188),
	[2186] = Vector3.new(-1, 2, 201),
	[2187] = Vector3.new(12, 2, 162),
	[2188] = Vector3.new(12, 2, 175),
	[2189] = Vector3.new(12, 2, 188),
	[2190] = Vector3.new(12, 2, 201),
	[2191] = Vector3.new(25, 2, 162),
	[2192] = Vector3.new(25, 2, 175),
	[2193] = Vector3.new(25, 2, 188),
	[2194] = Vector3.new(25, 2, 201),
	[2195] = Vector3.new(38, 2, 162),
	[2196] = Vector3.new(38, 2, 175),
	[2197] = Vector3.new(38, 2, 188),
	[2198] = Vector3.new(38, 2, 201),
	[2199] = Vector3.new(51, 2, 162),
	[2200] = Vector3.new(51, 2, 175),
	[2201] = Vector3.new(51, 2, 188),
	[2202] = Vector3.new(51, 2, 201),
	[2203] = Vector3.new(-196, 2, 267),
	[2204] = Vector3.new(-196, 2, 280),
	[2205] = Vector3.new(-196, 2, 293),
	[2206] = Vector3.new(-196, 2, 306),
	[2207] = Vector3.new(-196, 2, 319),
	[2208] = Vector3.new(-196, 2, 332),
	[2210] = Vector3.new(-183, 2, 267),
	[2211] = Vector3.new(-183, 2, 280),
	[2212] = Vector3.new(-183, 2, 293),
	[2213] = Vector3.new(-183, 2, 306),
	[2214] = Vector3.new(-183, 2, 319),
	[2215] = Vector3.new(-183, 2, 332),
	[2217] = Vector3.new(-170, 2, 267),
	[2218] = Vector3.new(-170, 2, 280),
	[2219] = Vector3.new(-170, 2, 293),
	[2220] = Vector3.new(-170, 2, 306),
	[2221] = Vector3.new(-170, 2, 319),
	[2222] = Vector3.new(-170, 2, 332),
	[2224] = Vector3.new(-157, 2, 267),
	[2225] = Vector3.new(-157, 2, 280),
	[2226] = Vector3.new(-157, 2, 293),
	[2227] = Vector3.new(-157, 2, 306),
	[2228] = Vector3.new(-157, 2, 319),
	[2229] = Vector3.new(-157, 2, 332),
	[2231] = Vector3.new(-144, 2, 267),
	[2232] = Vector3.new(-144, 2, 280),
	[2233] = Vector3.new(-144, 2, 293),
	[2234] = Vector3.new(-144, 2, 306),
	[2235] = Vector3.new(-144, 2, 319),
	[2236] = Vector3.new(-144, 2, 332),
	[2238] = Vector3.new(-131, 2, 267),
	[2239] = Vector3.new(-131, 2, 280),
	[2240] = Vector3.new(-131, 2, 293),
	[2241] = Vector3.new(-131, 2, 306),
	[2242] = Vector3.new(-131, 2, 319),
	[2243] = Vector3.new(-131, 2, 332),
	[2245] = Vector3.new(-118, 2, 267),
	[2246] = Vector3.new(-118, 2, 280),
	[2247] = Vector3.new(-118, 2, 293),
	[2248] = Vector3.new(-118, 2, 306),
	[2249] = Vector3.new(-118, 2, 319),
	[2250] = Vector3.new(-118, 2, 332),
	[2252] = Vector3.new(-105, 2, 267),
	[2253] = Vector3.new(-105, 2, 280),
	[2254] = Vector3.new(-105, 2, 293),
	[2255] = Vector3.new(-105, 2, 306),
	[2256] = Vector3.new(-105, 2, 319),
	[2257] = Vector3.new(-105, 2, 332),
	[2259] = Vector3.new(-92, 2, 267),
	[2260] = Vector3.new(-92, 2, 280),
	[2261] = Vector3.new(-92, 2, 293),
	[2262] = Vector3.new(-92, 2, 306),
	[2263] = Vector3.new(-92, 2, 319),
	[2264] = Vector3.new(-92, 2, 332),
	[2267] = Vector3.new(-79, 2, 280),
	[2268] = Vector3.new(-79, 2, 293),
	[2269] = Vector3.new(-79, 2, 306),
	[2270] = Vector3.new(-79, 2, 319),
	[2271] = Vector3.new(-79, 2, 332),
	[2273] = Vector3.new(-66, 2, 267),
	[2274] = Vector3.new(-66, 2, 280),
	[2275] = Vector3.new(-66, 2, 293),
	[2276] = Vector3.new(-66, 2, 306),
	[2277] = Vector3.new(-66, 2, 319),
	[2278] = Vector3.new(-66, 2, 332),
	[2280] = Vector3.new(-53, 2, 267),
	[2282] = Vector3.new(-53, 2, 293),
	[2283] = Vector3.new(-53, 2, 306),
	[2284] = Vector3.new(-53, 2, 319),
	[2285] = Vector3.new(-53, 2, 332),
	[2287] = Vector3.new(-40, 2, 267),
	[2289] = Vector3.new(-40, 2, 293),
	[2290] = Vector3.new(-40, 2, 306),
	[2291] = Vector3.new(-40, 2, 319),
	[2292] = Vector3.new(-40, 2, 332),
	[2294] = Vector3.new(-27, 2, 267),
	[2295] = Vector3.new(-27, 2, 280),
	[2296] = Vector3.new(-27, 2, 293),
	[2297] = Vector3.new(-27, 2, 306),
	[2298] = Vector3.new(-27, 2, 319),
	[2299] = Vector3.new(-27, 2, 332),
	[2302] = Vector3.new(-14, 2, 280),
	[2303] = Vector3.new(-14, 2, 293),
	[2304] = Vector3.new(-14, 2, 306),
	[2305] = Vector3.new(-14, 2, 319),
	[2306] = Vector3.new(-14, 2, 332),
	[2309] = Vector3.new(-1, 2, 280),
	[2310] = Vector3.new(-1, 2, 293),
	[2311] = Vector3.new(-1, 2, 306),
	[2312] = Vector3.new(-1, 2, 319),
	[2313] = Vector3.new(-1, 2, 332),
	[2315] = Vector3.new(12, 2, 267),
	[2316] = Vector3.new(12, 2, 280),
	[2317] = Vector3.new(12, 2, 293),
	[2318] = Vector3.new(12, 2, 306),
	[2319] = Vector3.new(12, 2, 319),
	[2320] = Vector3.new(12, 2, 332),
	[2321] = Vector3.new(12, 2, 345),
	[2322] = Vector3.new(25, 2, 267),
	[2323] = Vector3.new(25, 2, 280),
	[2324] = Vector3.new(25, 2, 293),
	[2325] = Vector3.new(25, 2, 306),
	[2326] = Vector3.new(25, 2, 319),
	[2329] = Vector3.new(38, 2, 267),
	[2330] = Vector3.new(38, 2, 280),
	[2331] = Vector3.new(38, 2, 293),
	[2332] = Vector3.new(38, 2, 306),
	[2333] = Vector3.new(38, 2, 319),
	[2336] = Vector3.new(51, 2, 267),
	[2337] = Vector3.new(51, 2, 280),
	[2338] = Vector3.new(51, 2, 293),
	[2339] = Vector3.new(51, 2, 306),
	[2340] = Vector3.new(51, 2, 319),
	[2343] = Vector3.new(-273, 2, 288),
	[2344] = Vector3.new(-273, 2, 301),
	[2346] = Vector3.new(-260, 2, 288),
	[2347] = Vector3.new(-260, 2, 301),
	[2348] = Vector3.new(-260, 2, 314),
	[2349] = Vector3.new(-247, 2, 288),
	[2350] = Vector3.new(-247, 2, 301),
	[2351] = Vector3.new(-247, 2, 314),
	[2352] = Vector3.new(-234, 2, 288),
	[2353] = Vector3.new(-234, 2, 301),
	[2354] = Vector3.new(-234, 2, 314),
	[2355] = Vector3.new(-221, 2, 288),
	[2356] = Vector3.new(-221, 2, 301),
	[2357] = Vector3.new(-221, 2, 314),
	[2358] = Vector3.new(-208, 2, 288),
	[2359] = Vector3.new(-208, 2, 301),
	[2360] = Vector3.new(-208, 2, 314),
	[2361] = Vector3.new(25, 2, 133),
	[2362] = Vector3.new(25, 2, 146),
	[2363] = Vector3.new(38, 2, 133),
	[2364] = Vector3.new(38, 2, 146),
	[2366] = Vector3.new(51, 2, 146),
	[2367] = Vector3.new(67, 17, 167),
	[2368] = Vector3.new(67, 17, 180),
	[2369] = Vector3.new(67, 17, 193),
	[2370] = Vector3.new(67, 17, 206),
	[2371] = Vector3.new(67, 17, 219),
	[2372] = Vector3.new(67, 17, 232),
	[2373] = Vector3.new(67, 17, 245),
	[2374] = Vector3.new(80, 17, 167),
	[2375] = Vector3.new(80, 17, 180),
	[2376] = Vector3.new(80, 17, 193),
	[2377] = Vector3.new(80, 17, 206),
	[2378] = Vector3.new(80, 17, 219),
	[2379] = Vector3.new(80, 17, 232),
	[2380] = Vector3.new(80, 17, 245),
	[2381] = Vector3.new(93, 17, 167),
	[2382] = Vector3.new(93, 17, 180),
	[2383] = Vector3.new(93, 17, 193),
	[2384] = Vector3.new(93, 17, 206),
	[2385] = Vector3.new(93, 17, 219),
	[2386] = Vector3.new(93, 17, 232),
	[2388] = Vector3.new(-94, 18, -61),
	[2389] = Vector3.new(-94, 18, -48),
	[2390] = Vector3.new(-94, 18, -35),
	[2391] = Vector3.new(-94, 18, -22),
	[2392] = Vector3.new(-94, 18, -9),
	[2393] = Vector3.new(-94, 18, 4),
	[2394] = Vector3.new(-94, 18, 17),
	[2395] = Vector3.new(-94, 18, 30),
	[2396] = Vector3.new(-94, 18, 43),
	[2397] = Vector3.new(-81, 18, -61),
	[2398] = Vector3.new(-81, 18, -48),
	[2399] = Vector3.new(-81, 18, -35),
	[2400] = Vector3.new(-81, 18, -22),
	[2401] = Vector3.new(-81, 18, -9),
	[2402] = Vector3.new(-81, 18, 4),
	[2403] = Vector3.new(-81, 18, 17),
	[2404] = Vector3.new(-81, 18, 30),
	[2405] = Vector3.new(-81, 18, 43),
	[2406] = Vector3.new(-68, 18, -61),
	[2407] = Vector3.new(-68, 18, -48),
	[2408] = Vector3.new(-68, 18, -35),
	[2409] = Vector3.new(-68, 18, -22),
	[2410] = Vector3.new(-68, 18, -9),
	[2411] = Vector3.new(-68, 18, 4),
	[2412] = Vector3.new(-68, 18, 17),
	[2413] = Vector3.new(-68, 18, 30),
	[2414] = Vector3.new(-68, 18, 43),
	[2415] = Vector3.new(-55, 18, -61),
	[2416] = Vector3.new(-55, 18, -48),
	[2417] = Vector3.new(-55, 18, -35),
	[2418] = Vector3.new(-55, 18, -22),
	[2419] = Vector3.new(-55, 18, -9),
	[2420] = Vector3.new(-55, 18, 4),
	[2421] = Vector3.new(-55, 18, 17),
	[2422] = Vector3.new(-55, 18, 30),
	[2423] = Vector3.new(-55, 18, 43),
	[2424] = Vector3.new(-42, 18, -61),
	[2425] = Vector3.new(-42, 18, -48),
	[2426] = Vector3.new(-42, 18, -35),
	[2427] = Vector3.new(-42, 18, -22),
	[2428] = Vector3.new(-42, 18, -9),
	[2429] = Vector3.new(-42, 18, 4),
	[2430] = Vector3.new(-42, 18, 17),
	[2431] = Vector3.new(-42, 18, 30),
	[2432] = Vector3.new(-42, 18, 43),
	[2433] = Vector3.new(-29, 18, -61),
	[2434] = Vector3.new(-29, 18, -48),
	[2435] = Vector3.new(-29, 18, -35),
	[2436] = Vector3.new(-29, 18, -22),
	[2437] = Vector3.new(-29, 18, -9),
	[2438] = Vector3.new(-29, 18, 4),
	[2439] = Vector3.new(-29, 18, 17),
	[2440] = Vector3.new(-29, 18, 30),
	[2441] = Vector3.new(-29, 18, 43),
	[2442] = Vector3.new(-16, 18, -61),
	[2443] = Vector3.new(-16, 18, -48),
	[2444] = Vector3.new(-16, 18, -35),
	[2445] = Vector3.new(-16, 18, -22),
	[2446] = Vector3.new(-16, 18, -9),
	[2447] = Vector3.new(-16, 18, 4),
	[2448] = Vector3.new(-16, 18, 17),
	[2449] = Vector3.new(-16, 18, 30),
	[2450] = Vector3.new(-16, 18, 43),
	[2451] = Vector3.new(-3, 18, -61),
	[2452] = Vector3.new(-3, 18, -48),
	[2453] = Vector3.new(-3, 18, -35),
	[2454] = Vector3.new(-3, 18, -22),
	[2455] = Vector3.new(-3, 18, -9),
	[2456] = Vector3.new(-3, 18, 4),
	[2457] = Vector3.new(-3, 18, 17),
	[2458] = Vector3.new(-3, 18, 30),
	[2459] = Vector3.new(-3, 18, 43),
	[2460] = Vector3.new(10, 18, -61),
	[2461] = Vector3.new(10, 18, -48),
	[2462] = Vector3.new(10, 18, -35),
	[2463] = Vector3.new(10, 18, -22),
	[2464] = Vector3.new(10, 18, -9),
	[2465] = Vector3.new(10, 18, 4),
	[2466] = Vector3.new(10, 18, 17),
	[2467] = Vector3.new(10, 18, 30),
	[2468] = Vector3.new(10, 18, 43),
	[2470] = Vector3.new(64, 63, 272),
	[2471] = Vector3.new(64, 63, 285),
	[2473] = Vector3.new(64, 63, 311),
	[2474] = Vector3.new(64, 63, 324),
	[2475] = Vector3.new(77, 63, 259),
	[2476] = Vector3.new(77, 63, 272),
	[2477] = Vector3.new(77, 63, 285),
	[2478] = Vector3.new(77, 63, 298),
	[2479] = Vector3.new(77, 63, 311),
	[2480] = Vector3.new(77, 63, 324),
	[2481] = Vector3.new(90, 63, 259),
	[2482] = Vector3.new(90, 63, 272),
	[2483] = Vector3.new(90, 63, 285),
	[2484] = Vector3.new(90, 63, 298),
	[2485] = Vector3.new(90, 63, 311),
	[2486] = Vector3.new(90, 63, 324),
	[2487] = Vector3.new(103, 63, 259),
	[2488] = Vector3.new(103, 63, 272),
	[2489] = Vector3.new(103, 63, 285),
	[2490] = Vector3.new(103, 63, 298),
	[2491] = Vector3.new(103, 63, 311),
	[2493] = Vector3.new(-218, 18, -61),
	[2494] = Vector3.new(-218, 18, -48),
	[2495] = Vector3.new(-218, 18, -35),
	[2496] = Vector3.new(-218, 18, -22),
	[2497] = Vector3.new(-218, 18, -9),
	[2498] = Vector3.new(-218, 18, 4),
	[2499] = Vector3.new(-218, 18, 17),
	[2500] = Vector3.new(-218, 18, 30),
	[2501] = Vector3.new(-218, 18, 43),
	[2502] = Vector3.new(-205, 18, -61),
	[2503] = Vector3.new(-205, 18, -48),
	[2504] = Vector3.new(-205, 18, -35),
	[2505] = Vector3.new(-205, 18, -22),
	[2506] = Vector3.new(-205, 18, -9),
	[2507] = Vector3.new(-205, 18, 4),
	[2508] = Vector3.new(-205, 18, 17),
	[2509] = Vector3.new(-205, 18, 30),
	[2510] = Vector3.new(-205, 18, 43),
	[2511] = Vector3.new(-192, 18, -61),
	[2512] = Vector3.new(-192, 18, -48),
	[2513] = Vector3.new(-192, 18, -35),
	[2514] = Vector3.new(-192, 18, -22),
	[2515] = Vector3.new(-192, 18, -9),
	[2516] = Vector3.new(-192, 18, 4),
	[2517] = Vector3.new(-192, 18, 17),
	[2518] = Vector3.new(-192, 18, 30),
	[2519] = Vector3.new(-192, 18, 43),
	[2520] = Vector3.new(-179, 18, -61),
	[2521] = Vector3.new(-179, 18, -48),
	[2522] = Vector3.new(-179, 18, -35),
	[2523] = Vector3.new(-179, 18, -22),
	[2524] = Vector3.new(-179, 18, -9),
	[2525] = Vector3.new(-179, 18, 4),
	[2526] = Vector3.new(-179, 18, 17),
	[2527] = Vector3.new(-179, 18, 30),
	[2528] = Vector3.new(-179, 18, 43),
	[2529] = Vector3.new(-166, 18, -61),
	[2530] = Vector3.new(-166, 18, -48),
	[2531] = Vector3.new(-166, 18, -35),
	[2532] = Vector3.new(-166, 18, -22),
	[2533] = Vector3.new(-166, 18, -9),
	[2534] = Vector3.new(-166, 18, 4),
	[2535] = Vector3.new(-166, 18, 17),
	[2536] = Vector3.new(-166, 18, 30),
	[2537] = Vector3.new(-166, 18, 43),
	[2538] = Vector3.new(-153, 18, -61),
	[2539] = Vector3.new(-153, 18, -48),
	[2540] = Vector3.new(-153, 18, -35),
	[2541] = Vector3.new(-153, 18, -22),
	[2542] = Vector3.new(-153, 18, -9),
	[2543] = Vector3.new(-153, 18, 4),
	[2544] = Vector3.new(-153, 18, 17),
	[2545] = Vector3.new(-153, 18, 30),
	[2546] = Vector3.new(-153, 18, 43),
	[2547] = Vector3.new(-140, 18, -61),
	[2548] = Vector3.new(-140, 18, -48),
	[2549] = Vector3.new(-140, 18, -35),
	[2550] = Vector3.new(-140, 18, -22),
	[2551] = Vector3.new(-140, 18, -9),
	[2552] = Vector3.new(-140, 18, 4),
	[2553] = Vector3.new(-140, 18, 17),
	[2554] = Vector3.new(-140, 18, 30),
	[2555] = Vector3.new(-140, 18, 43),
	[2556] = Vector3.new(378, 94, -221),
	[2557] = Vector3.new(378, 94, -208),
	[2558] = Vector3.new(378, 94, -195),
	[2559] = Vector3.new(378, 94, -182),
	[2560] = Vector3.new(378, 94, -169),
	[2561] = Vector3.new(378, 94, -156),
	[2562] = Vector3.new(378, 94, -143),
	[2563] = Vector3.new(378, 94, -130),
	[2564] = Vector3.new(391, 94, -221),
	[2565] = Vector3.new(391, 94, -208),
	[2566] = Vector3.new(391, 94, -195),
	[2567] = Vector3.new(391, 94, -182),
	[2568] = Vector3.new(391, 94, -169),
	[2569] = Vector3.new(391, 94, -156),
	[2570] = Vector3.new(391, 94, -143),
	[2571] = Vector3.new(391, 94, -130),
	[2572] = Vector3.new(404, 94, -221),
	[2573] = Vector3.new(404, 94, -208),
	[2574] = Vector3.new(404, 94, -195),
	[2575] = Vector3.new(404, 94, -182),
	[2576] = Vector3.new(404, 94, -169),
	[2577] = Vector3.new(404, 94, -156),
	[2578] = Vector3.new(404, 94, -143),
	[2579] = Vector3.new(404, 94, -130),
	[2580] = Vector3.new(417, 94, -221),
	[2581] = Vector3.new(417, 94, -208),
	[2582] = Vector3.new(417, 94, -195),
	[2583] = Vector3.new(417, 94, -182),
	[2584] = Vector3.new(417, 94, -169),
	[2585] = Vector3.new(417, 94, -156),
	[2586] = Vector3.new(417, 94, -143),
	[2587] = Vector3.new(417, 94, -130),
	[2588] = Vector3.new(430, 94, -221),
	[2589] = Vector3.new(430, 94, -208),
	[2590] = Vector3.new(430, 94, -195),
	[2591] = Vector3.new(430, 94, -182),
	[2592] = Vector3.new(430, 94, -169),
	[2593] = Vector3.new(430, 94, -156),
	[2594] = Vector3.new(430, 94, -143),
	[2595] = Vector3.new(430, 94, -130),
	[2596] = Vector3.new(443, 94, -221),
	[2597] = Vector3.new(443, 94, -208),
	[2598] = Vector3.new(443, 94, -195),
	[2599] = Vector3.new(443, 94, -182),
	[2600] = Vector3.new(443, 94, -169),
	[2601] = Vector3.new(443, 94, -156),
	[2602] = Vector3.new(443, 94, -143),
	[2603] = Vector3.new(443, 94, -130),
	[2604] = Vector3.new(456, 94, -221),
	[2605] = Vector3.new(456, 94, -208),
	[2606] = Vector3.new(456, 94, -195),
	[2607] = Vector3.new(456, 94, -182),
	[2608] = Vector3.new(456, 94, -169),
	[2609] = Vector3.new(456, 94, -156),
	[2610] = Vector3.new(456, 94, -143),
	[2611] = Vector3.new(456, 94, -130),
	[2612] = Vector3.new(469, 94, -221),
	[2613] = Vector3.new(469, 94, -208),
	[2614] = Vector3.new(469, 94, -195),
	[2615] = Vector3.new(469, 94, -182),
	[2616] = Vector3.new(469, 94, -169),
	[2617] = Vector3.new(469, 94, -156),
	[2618] = Vector3.new(469, 94, -143),
	[2619] = Vector3.new(469, 94, -130),
	[2620] = Vector3.new(-246, 2, 71),
	[2621] = Vector3.new(-246, 2, 84),
	[2622] = Vector3.new(-246, 2, 97),
	[2623] = Vector3.new(-246, 2, 110),
	[2624] = Vector3.new(-246, 2, 123),
	[2625] = Vector3.new(-246, 2, 136),
	[2626] = Vector3.new(-246, 2, 149),
	[2627] = Vector3.new(-246, 2, 162),
	[2628] = Vector3.new(-246, 2, 175),
	[2629] = Vector3.new(-246, 2, 188),
	[2630] = Vector3.new(-246, 2, 201),
	[2631] = Vector3.new(-246, 2, 214),
	[2632] = Vector3.new(-246, 2, 227),
	[2633] = Vector3.new(-246, 2, 240),
	[2635] = Vector3.new(-233, 2, 71),
	[2636] = Vector3.new(-233, 2, 84),
	[2637] = Vector3.new(-233, 2, 97),
	[2638] = Vector3.new(-233, 2, 110),
	[2639] = Vector3.new(-233, 2, 123),
	[2640] = Vector3.new(-233, 2, 136),
	[2641] = Vector3.new(-233, 2, 149),
	[2642] = Vector3.new(-233, 2, 162),
	[2643] = Vector3.new(-233, 2, 175),
	[2644] = Vector3.new(-233, 2, 188),
	[2645] = Vector3.new(-233, 2, 201),
	[2646] = Vector3.new(-233, 2, 214),
	[2647] = Vector3.new(-233, 2, 227),
	[2648] = Vector3.new(-233, 2, 240),
	[2649] = Vector3.new(-233, 2, 253),
	[2650] = Vector3.new(-220, 2, 71),
	[2651] = Vector3.new(-220, 2, 84),
	[2652] = Vector3.new(-220, 2, 97),
	[2653] = Vector3.new(-220, 2, 110),
	[2654] = Vector3.new(-220, 2, 123),
	[2655] = Vector3.new(-220, 2, 136),
	[2656] = Vector3.new(-220, 2, 149),
	[2657] = Vector3.new(-220, 2, 162),
	[2658] = Vector3.new(-220, 2, 175),
	[2659] = Vector3.new(-220, 2, 188),
	[2660] = Vector3.new(-220, 2, 201),
	[2661] = Vector3.new(-220, 2, 214),
	[2662] = Vector3.new(-220, 2, 227),
	[2663] = Vector3.new(-220, 2, 240),
	[2664] = Vector3.new(-220, 2, 253),
	[2665] = Vector3.new(-207, 2, 71),
	[2666] = Vector3.new(-207, 2, 84),
	[2667] = Vector3.new(-207, 2, 97),
	[2668] = Vector3.new(-207, 2, 110),
	[2669] = Vector3.new(-207, 2, 123),
	[2670] = Vector3.new(-207, 2, 136),
	[2671] = Vector3.new(-207, 2, 149),
	[2672] = Vector3.new(-207, 2, 162),
	[2673] = Vector3.new(-207, 2, 175),
	[2674] = Vector3.new(-207, 2, 188),
	[2675] = Vector3.new(-207, 2, 201),
	[2676] = Vector3.new(-207, 2, 214),
	[2677] = Vector3.new(-207, 2, 227),
	[2678] = Vector3.new(-207, 2, 240),
	[2679] = Vector3.new(-207, 2, 253),
	[2680] = Vector3.new(-194, 2, 71),
	[2681] = Vector3.new(-194, 2, 84),
	[2682] = Vector3.new(-194, 2, 97),
	[2683] = Vector3.new(-194, 2, 110),
	[2684] = Vector3.new(-194, 2, 123),
	[2685] = Vector3.new(-194, 2, 136),
	[2686] = Vector3.new(-194, 2, 149),
	[2687] = Vector3.new(-194, 2, 162),
	[2688] = Vector3.new(-194, 2, 175),
	[2689] = Vector3.new(-194, 2, 188),
	[2690] = Vector3.new(-194, 2, 201),
	[2691] = Vector3.new(-194, 2, 214),
	[2692] = Vector3.new(-194, 2, 227),
	[2693] = Vector3.new(-194, 2, 240),
	[2694] = Vector3.new(-194, 2, 253),
	[2695] = Vector3.new(-181, 2, 71),
	[2696] = Vector3.new(-181, 2, 84),
	[2697] = Vector3.new(-181, 2, 97),
	[2698] = Vector3.new(-181, 2, 110),
	[2699] = Vector3.new(-181, 2, 123),
	[2700] = Vector3.new(-181, 2, 136),
	[2701] = Vector3.new(-181, 2, 149),
	[2702] = Vector3.new(-181, 2, 162),
	[2703] = Vector3.new(-181, 2, 175),
	[2704] = Vector3.new(-181, 2, 188),
	[2705] = Vector3.new(-181, 2, 201),
	[2706] = Vector3.new(-181, 2, 214),
	[2707] = Vector3.new(-181, 2, 227),
	[2708] = Vector3.new(-181, 2, 240),
	[2709] = Vector3.new(-181, 2, 253),
	[2710] = Vector3.new(-168, 2, 71),
	[2711] = Vector3.new(-168, 2, 84),
	[2712] = Vector3.new(-168, 2, 97),
	[2713] = Vector3.new(-168, 2, 110),
	[2714] = Vector3.new(-168, 2, 123),
	[2715] = Vector3.new(-168, 2, 136),
	[2716] = Vector3.new(-168, 2, 149),
	[2717] = Vector3.new(-168, 2, 162),
	[2718] = Vector3.new(-168, 2, 175),
	[2719] = Vector3.new(-168, 2, 188),
	[2720] = Vector3.new(-168, 2, 201),
	[2721] = Vector3.new(-168, 2, 214),
	[2722] = Vector3.new(-168, 2, 227),
	[2723] = Vector3.new(-168, 2, 240),
	[2724] = Vector3.new(-168, 2, 253),
	[2725] = Vector3.new(-283, 17, 380),
	[2726] = Vector3.new(314, 134, 20),
	[2727] = Vector3.new(219, 2, 150),
	[2728] = Vector3.new(123, 2, 140),
	[2729] = Vector3.new(34, 6, 336),
	[2730] = Vector3.new(31, 14, 350),
	[2731] = Vector3.new(18, 14, 360),
	[2732] = Vector3.new(87, 12, 332),
	[2733] = Vector3.new(69, 12, 335),
	[2734] = Vector3.new(59, 14, 343),
	[2735] = Vector3.new(61, 14, 357),
	[2736] = Vector3.new(50, 14, 373),
	[2737] = Vector3.new(27, 14, 397),
	[2738] = Vector3.new(5, 14, 406),
	[2739] = Vector3.new(29, 14, 374),
	[2740] = Vector3.new(82, 25, 348),
	[2741] = Vector3.new(74, 26, 367),
	[2742] = Vector3.new(63, 25, 384),
	[2743] = Vector3.new(40, 33, 426),
	[2744] = Vector3.new(3, 32, 418),
	[2745] = Vector3.new(52, 32, 458),
	[2746] = Vector3.new(68, 32, 452),
	[2747] = Vector3.new(226, 45, 481),
	[2748] = Vector3.new(206, 45, 464),
	[2749] = Vector3.new(186, 45, 445),
	[2750] = Vector3.new(152, 45, 443),
	[2751] = Vector3.new(169, 45, 461),
	[2752] = Vector3.new(190, 45, 484),
	[2753] = Vector3.new(169, 45, 503),
	[2754] = Vector3.new(148, 45, 480),
	[2755] = Vector3.new(131, 45, 462),
	[2756] = Vector3.new(140, 32, 405),
	[2757] = Vector3.new(151, 32, 417),
	[2758] = Vector3.new(129, 33, 437),
	[2759] = Vector3.new(114, 33, 426),
	[2760] = Vector3.new(96, 32, 440),
	[2761] = Vector3.new(107, 32, 457),
	[2762] = Vector3.new(95, 32, 468),
	[2763] = Vector3.new(96, 32, 488),
	[2764] = Vector3.new(121, 33, 495),
	[2765] = Vector3.new(137, 33, 512),
	[2766] = Vector3.new(119, 43, 468),
	[2767] = Vector3.new(81, 32, 447),
	[2768] = Vector3.new(76, 32, 466),
	[2769] = Vector3.new(165, 32, 521),
	[2770] = Vector3.new(176, 32, 545),
	[2771] = Vector3.new(170, 32, 573),
	[2772] = Vector3.new(166, 32, 706),
	[2773] = Vector3.new(107, 32, 701),
	[2774] = Vector3.new(19, 32, 692),
	[2775] = Vector3.new(16, 50, 627),
	[2776] = Vector3.new(14, 66, 554),
	[2777] = Vector3.new(14, 66, 535),
	[2778] = Vector3.new(14, 72, 515),
	[2779] = Vector3.new(14, 73, 484),
	[2780] = Vector3.new(8, 72, 461),
	[2781] = Vector3.new(-7, 63, 460),
	[2782] = Vector3.new(32, 72, 492),
	[2783] = Vector3.new(146, 32, 527),
	[2784] = Vector3.new(150, 32, 557),
	[2785] = Vector3.new(166, 32, 558),
	[2786] = Vector3.new(135, 32, 557),
	[2787] = Vector3.new(123, 32, 556),
	[2788] = Vector3.new(122, 32, 544),
	[2789] = Vector3.new(133, 32, 544),
	[2790] = Vector3.new(122, 33, 530),
	[2791] = Vector3.new(132, 32, 530),
	[2792] = Vector3.new(33, 22, 414),
	[2793] = Vector3.new(27, 11, 348),
	[2794] = Vector3.new(16, 11, 353),
	[2795] = Vector3.new(75, 5, 293),
	[2796] = Vector3.new(-213, 13, 341),
	[2797] = Vector3.new(-222, 17, 351),
	[2798] = Vector3.new(-233, 18, 349),
	[2799] = Vector3.new(-237, 18, 339),
	[2800] = Vector3.new(-247, 18, 341),
	[2801] = Vector3.new(-245, 18, 351),
	[2802] = Vector3.new(-233, 17, 365),
	[2803] = Vector3.new(-233, 18, 387),
	[2804] = Vector3.new(-261, 17, 326),
	[2805] = Vector3.new(-232, 4, 278),
	[2806] = Vector3.new(-233, 4, 265),
	[2807] = Vector3.new(-222, 4, 270),
	[2808] = Vector3.new(-209, 4, 267),
	[2809] = Vector3.new(-131, 5, 254),
	[2810] = Vector3.new(-131, 5, 239),
	[2811] = Vector3.new(-131, 5, 227),
	[2812] = Vector3.new(-144, 5, 253),
	[2813] = Vector3.new(-144, 5, 238),
	[2814] = Vector3.new(-157, 4, 253),
	[2815] = Vector3.new(-155, 5, 238),
	[2816] = Vector3.new(-152, 4, 219),
	[2817] = Vector3.new(-141, 5, 223),
	[2818] = Vector3.new(11, 8, 146),
	[2819] = Vector3.new(-1, 8, 146),
	[2820] = Vector3.new(-14, 8, 146),
	[2821] = Vector3.new(11, 11, 132),
	[2822] = Vector3.new(-1, 11, 132),
	[2823] = Vector3.new(-14, 11, 132),
	[2824] = Vector3.new(11, 14, 117),
	[2825] = Vector3.new(-1, 14, 117),
	[2826] = Vector3.new(-14, 14, 117),
	[2827] = Vector3.new(11, 17, 102),
	[2828] = Vector3.new(-1, 17, 102),
	[2829] = Vector3.new(-14, 17, 102),
	[2830] = Vector3.new(11, 20, 87),
	[2831] = Vector3.new(-1, 20, 87),
	[2832] = Vector3.new(-14, 20, 87),
	[2833] = Vector3.new(11, 20, 72),
	[2834] = Vector3.new(-1, 20, 72),
	[2835] = Vector3.new(-11, 20, 75),
	[2836] = Vector3.new(10, 20, 58),
	[2837] = Vector3.new(-2, 20, 57),
	[2838] = Vector3.new(-21, 20, 70),
	[2839] = Vector3.new(-15, 20, 57),
	[2840] = Vector3.new(-281, 17, 362),
	[2841] = Vector3.new(-290, 19, 351),
	[2842] = Vector3.new(-281, 19, 343),
	[2843] = Vector3.new(-261, 17, 364),
	[2844] = Vector3.new(-259, 17, 342),
	[2845] = Vector3.new(-238, 17, 356),
	[2846] = Vector3.new(-200, 6, 337),
	[2847] = Vector3.new(-47, 5, 287),
	[2848] = Vector3.new(-52, 5, 278),
	[2849] = Vector3.new(-42, 5, 278),
	[2850] = Vector3.new(-221, 14, 343),
	[2851] = Vector3.new(-225, 4, 319),
	[2852] = Vector3.new(-256, 17, 337),
	[2853] = Vector3.new(-265, 17, 343),
	[2854] = Vector3.new(55, 2, 128),
	[2855] = Vector3.new(-206, 5, 323),
	[2856] = Vector3.new(-202, 3, 328),
	[2857] = Vector3.new(-221, 15, 348),
	[2858] = Vector3.new(-216, 4, 319),
	[2859] = Vector3.new(56, 5, 218),
	[2860] = Vector3.new(104, 34, 180),
	[2861] = Vector3.new(78, 23, 149),
	[2862] = Vector3.new(256, 34, 156),
	[2863] = Vector3.new(259, 33, 184),
	[2864] = Vector3.new(282, 33, 183),
	[2865] = Vector3.new(261, 45, 252),
	[2866] = Vector3.new(261, 45, 240),
	[2867] = Vector3.new(261, 45, 227),
	[2868] = Vector3.new(261, 45, 215),
	[2869] = Vector3.new(261, 40, 202),
	[2870] = Vector3.new(278, 45, 252),
	[2871] = Vector3.new(278, 46, 240),
	[2872] = Vector3.new(278, 46, 227),
	[2873] = Vector3.new(282, 40, 204),
	[2874] = Vector3.new(292, 48, 219),
	[2875] = Vector3.new(102, 19, 173),
	[2876] = Vector3.new(102, 19, 186),
	[2877] = Vector3.new(60, 4, 218),
	[2878] = Vector3.new(288, 47, 202),
	[2879] = Vector3.new(247, 4, 107),
	[2880] = Vector3.new(247, 4, 94),
	[2881] = Vector3.new(262, 4, 94),
	[2882] = Vector3.new(262, 4, 107),
	[2883] = Vector3.new(279, 4, 133),
	[2884] = Vector3.new(291, 4, 133),
	[2885] = Vector3.new(304, 4, 133),
	[2886] = Vector3.new(345, 4, 77),
	[2887] = Vector3.new(331, 4, 66),
	[2888] = Vector3.new(345, 13, 101),
	[2889] = Vector3.new(344, 24, 131),
	[2890] = Vector3.new(289, 48, 132),
	[2891] = Vector3.new(266, 58, 131),
	[2892] = Vector3.new(268, 58, 118),
	[2893] = Vector3.new(319, 58, 133),
	[2894] = Vector3.new(286, 58, 112),
	[2895] = Vector3.new(304, 62, 105),
	[2896] = Vector3.new(273, 58, 85),
	[2897] = Vector3.new(256, 58, 77),
	[2898] = Vector3.new(256, 58, 91),
	[2899] = Vector3.new(256, 58, 115),
	[2900] = Vector3.new(256, 58, 131),
	[2901] = Vector3.new(247, 49, 103),
	[2902] = Vector3.new(-76, 20, 56),
	[2903] = Vector3.new(-95, 20, 56),
	[2904] = Vector3.new(167, 20, 51),
	[2905] = Vector3.new(205, 28, 6),
	[2906] = Vector3.new(206, 36, 32),
	[2907] = Vector3.new(209, 41, 51),
	[2908] = Vector3.new(217, 41, 49),
	[2909] = Vector3.new(216, 41, 55),
	[2910] = Vector3.new(234, 41, 55),
	[2911] = Vector3.new(217, 48, 27),
	[2912] = Vector3.new(217, 54, 9),
	[2913] = Vector3.new(217, 61, -14),
	[2914] = Vector3.new(217, 68, -37),
	[2915] = Vector3.new(217, 68, -60),
	[2916] = Vector3.new(236, 49, 27),
	[2917] = Vector3.new(237, 54, 8),
	[2918] = Vector3.new(238, 62, -16),
	[2919] = Vector3.new(239, 68, -38),
	[2920] = Vector3.new(241, 68, -63),
	[2921] = Vector3.new(217, 68, -81),
	[2922] = Vector3.new(250, 68, -36),
	[2923] = Vector3.new(251, 68, -15),
	[2924] = Vector3.new(251, 68, 14),
	[2925] = Vector3.new(251, 75, 24),
	[2926] = Vector3.new(251, 71, 35),
	[2927] = Vector3.new(256, 67, 52),
	[2928] = Vector3.new(250, 64, 62),
	[2929] = Vector3.new(262, 70, 66),
	[2930] = Vector3.new(275, 70, 66),
	[2931] = Vector3.new(289, 70, 66),
	[2932] = Vector3.new(303, 70, 66),
	[2933] = Vector3.new(317, 70, 66),
	[2934] = Vector3.new(317, 84, 80),
	[2935] = Vector3.new(303, 83, 80),
	[2936] = Vector3.new(289, 83, 80),
	[2937] = Vector3.new(275, 83, 80),
	[2938] = Vector3.new(262, 83, 80),
	[2939] = Vector3.new(275, 92, 93),
	[2940] = Vector3.new(289, 92, 93),
	[2941] = Vector3.new(303, 92, 93),
	[2942] = Vector3.new(317, 92, 93),
	[2943] = Vector3.new(317, 92, 116),
	[2944] = Vector3.new(303, 92, 116),
	[2945] = Vector3.new(289, 92, 116),
	[2946] = Vector3.new(275, 92, 116),
	[2947] = Vector3.new(262, 83, 128),
	[2948] = Vector3.new(275, 83, 128),
	[2949] = Vector3.new(289, 83, 128),
	[2950] = Vector3.new(303, 83, 128),
	[2951] = Vector3.new(317, 83, 128),
	[2952] = Vector3.new(317, 70, 142),
	[2953] = Vector3.new(303, 70, 142),
	[2954] = Vector3.new(289, 70, 142),
	[2955] = Vector3.new(275, 70, 142),
	[2956] = Vector3.new(251, 20, 61),
	[2957] = Vector3.new(252, 20, 49),
	[2958] = Vector3.new(254, 20, 37),
	[2959] = Vector3.new(258, 29, 36),
	[2960] = Vector3.new(266, 29, 37),
	[2961] = Vector3.new(266, 29, 49),
	[2962] = Vector3.new(279, 29, 49),
	[2963] = Vector3.new(279, 29, 37),
	[2964] = Vector3.new(294, 37, 49),
	[2965] = Vector3.new(294, 37, 37),
	[2966] = Vector3.new(314, 37, 49),
	[2967] = Vector3.new(314, 37, 37),
	[2968] = Vector3.new(-124, 20, 20),
	[2969] = Vector3.new(-106, 33, -23),
	[2970] = Vector3.new(-115, 33, -23),
	[2971] = Vector3.new(-122, 33, -23),
	[2972] = Vector3.new(-130, 33, -23),
	[2973] = Vector3.new(-129, 33, -34),
	[2974] = Vector3.new(-122, 33, -34),
	[2975] = Vector3.new(-115, 33, -34),
	[2976] = Vector3.new(-106, 33, -34),
	[2977] = Vector3.new(-129, 28, -13),
	[2978] = Vector3.new(-118, 26, -14),
	[2979] = Vector3.new(-112, 25, -13),
	[2980] = Vector3.new(-113, 20, -4),
	[2981] = Vector3.new(163, 20, 50),
	[2982] = Vector3.new(107, 22, -64),
	[2983] = Vector3.new(69, 19, 48),
	[2984] = Vector3.new(62, 19, 52),
	[2985] = Vector3.new(66, 19, 62),
	[2986] = Vector3.new(52, 19, 56),
	[2987] = Vector3.new(72, 19, 61),
	[2988] = Vector3.new(37, 19, 59),
	[2989] = Vector3.new(31, 19, 53),
	[2990] = Vector3.new(284, 66, -72),
	[2991] = Vector3.new(284, 88, -51),
	[2992] = Vector3.new(284, 88, -46),
	[2993] = Vector3.new(284, 6, -46),
	[2994] = Vector3.new(403, 6, -37),
	[2995] = Vector3.new(166, 67, -158),
	[2996] = Vector3.new(166, 66, -68),
	[2997] = Vector3.new(148, 66, -68),
	[2998] = Vector3.new(223, 66, -154),
	[2999] = Vector3.new(234, 66, -154),
	[3000] = Vector3.new(247, 66, -154),
	[3001] = Vector3.new(260, 66, -154),
	[3002] = Vector3.new(273, 66, -154),
	[3003] = Vector3.new(286, 66, -154),
	[3004] = Vector3.new(299, 66, -154),
	[3005] = Vector3.new(312, 66, -154),
	[3006] = Vector3.new(325, 66, -154),
	[3007] = Vector3.new(338, 66, -154),
	[3008] = Vector3.new(310, 66, -142),
	[3009] = Vector3.new(326, 66, -142),
	[3010] = Vector3.new(342, 66, -142),
	[3011] = Vector3.new(296, 66, -133),
	[3012] = Vector3.new(296, 66, -120),
	[3013] = Vector3.new(296, 66, -107),
	[3014] = Vector3.new(296, 66, -94),
	[3015] = Vector3.new(296, 66, -81),
	[3016] = Vector3.new(296, 66, -72),
	[3017] = Vector3.new(272, 66, -72),
	[3018] = Vector3.new(272, 66, -62),
	[3019] = Vector3.new(279, 66, -62),
	[3020] = Vector3.new(302, 66, -35),
	[3021] = Vector3.new(283, 66, -35),
	[3022] = Vector3.new(261, 66, -36),
	[3023] = Vector3.new(261, 66, -53),
	[3024] = Vector3.new(302, 66, -62),
	[3025] = Vector3.new(293, 82, -45),
	[3026] = Vector3.new(270, 82, -45),
	[3027] = Vector3.new(342, 66, -126),
	[3028] = Vector3.new(342, 66, -112),
	[3029] = Vector3.new(359, 66, -126),
	[3030] = Vector3.new(359, 66, -112),
	[3031] = Vector3.new(374, 66, -106),
	[3032] = Vector3.new(374, 66, -84),
	[3033] = Vector3.new(395, 66, -71),
	[3034] = Vector3.new(418, 66, -74),
	[3035] = Vector3.new(431, 70, -81),
	[3036] = Vector3.new(310, 74, -120),
	[3037] = Vector3.new(326, 74, -120),
	[3038] = Vector3.new(326, 79, -104),
	[3039] = Vector3.new(310, 79, -104),
	[3040] = Vector3.new(310, 84, -90),
	[3041] = Vector3.new(326, 84, -90),
	[3042] = Vector3.new(326, 89, -75),
	[3043] = Vector3.new(310, 89, -75),
	[3044] = Vector3.new(310, 94, -60),
	[3045] = Vector3.new(326, 94, -60),
	[3046] = Vector3.new(326, 99, -45),
	[3047] = Vector3.new(310, 99, -45),
	[3048] = Vector3.new(310, 103, -28),
	[3049] = Vector3.new(326, 103, -28),
	[3050] = Vector3.new(336, 91, -76),
	[3051] = Vector3.new(336, 91, -90),
	[3052] = Vector3.new(349, 92, -84),
	[3053] = Vector3.new(364, 91, -76),
	[3054] = Vector3.new(363, 92, -90),
	[3055] = Vector3.new(349, 91, -98),
	[3056] = Vector3.new(326, 103, -18),
	[3057] = Vector3.new(310, 103, -18),
	[3058] = Vector3.new(310, 103, -5),
	[3059] = Vector3.new(326, 103, -5),
	[3060] = Vector3.new(287, 103, -25),
	[3061] = Vector3.new(287, 103, -14),
	[3062] = Vector3.new(287, 103, -2),
	[3063] = Vector3.new(275, 103, 0),
	[3064] = Vector3.new(263, 103, 0),
	[3065] = Vector3.new(285, 103, 12),
	[3066] = Vector3.new(275, 103, 12),
	[3067] = Vector3.new(263, 103, 12),
	[3068] = Vector3.new(284, 103, 26),
	[3069] = Vector3.new(275, 103, 26),
	[3070] = Vector3.new(263, 103, 26),
	[3071] = Vector3.new(275, 109, -10),
	[3072] = Vector3.new(275, 110, -30),
	[3073] = Vector3.new(264, 110, -30),
	[3074] = Vector3.new(265, 109, -11),
	[3075] = Vector3.new(264, 110, -21),
	[3076] = Vector3.new(314, 133, 4),
	[3077] = Vector3.new(314, 135, 31),
	[3078] = Vector3.new(296, 122, 12),
	[3079] = Vector3.new(296, 122, 39),
	[3080] = Vector3.new(329, 69, -184),
	[3081] = Vector3.new(329, 72, -199),
	[3082] = Vector3.new(365, 93, -215),
	[3083] = Vector3.new(370, 85, -240),
	[3084] = Vector3.new(372, 88, -250),
	[3085] = Vector3.new(374, 88, -269),
	[3086] = Vector3.new(392, 88, -271),
	[3087] = Vector3.new(411, 88, -273),
	[3088] = Vector3.new(430, 88, -275),
	[3089] = Vector3.new(447, 88, -276),
	[3090] = Vector3.new(394, 88, -259),
	[3091] = Vector3.new(413, 88, -259),
	[3092] = Vector3.new(436, 88, -259),
	[3093] = Vector3.new(478, 88, -253),
	[3094] = Vector3.new(487, 88, -240),
	[3095] = Vector3.new(443, 101, -288),
	[3096] = Vector3.new(421, 101, -286),
	[3097] = Vector3.new(400, 101, -284),
	[3098] = Vector3.new(387, 101, -283),
	[3099] = Vector3.new(402, 101, -302),
	[3100] = Vector3.new(384, 101, -323),
	[3101] = Vector3.new(404, 117, -316),
	[3102] = Vector3.new(389, 116, -331),
	[3103] = Vector3.new(384, 115, -340),
	[3104] = Vector3.new(401, 116, -358),
	[3105] = Vector3.new(417, 117, -374),
	[3106] = Vector3.new(432, 117, -389),
	[3107] = Vector3.new(448, 117, -405),
	[3108] = Vector3.new(455, 123, -413),
	[3109] = Vector3.new(461, 130, -408),
	[3110] = Vector3.new(462, 130, -381),
	[3111] = Vector3.new(402, 130, -334),
	[3112] = Vector3.new(417, 130, -353),
	[3113] = Vector3.new(432, 130, -372),
	[3114] = Vector3.new(447, 130, -391),
	[3115] = Vector3.new(417, 130, -323),
	[3116] = Vector3.new(423, 131, -333),
	[3117] = Vector3.new(431, 130, -314),
	[3118] = Vector3.new(485, 130, -406),
	[3119] = Vector3.new(457, 130, -356),
	[3120] = Vector3.new(445, 133, -303),
	[3121] = Vector3.new(444, 130, -338),
	[3122] = Vector3.new(447, 130, -332),
	[3123] = Vector3.new(460, 137, -320),
	[3124] = Vector3.new(461, 137, -313),
	[3125] = Vector3.new(494, 138, -345),
	[3126] = Vector3.new(504, 138, -324),
	[3127] = Vector3.new(496, 138, -365),
	[3128] = Vector3.new(523, 138, -316),
	[3129] = Vector3.new(554, 142, -363),
	[3130] = Vector3.new(535, 138, -384),
	[3131] = Vector3.new(464, 130, -295),
	[3132] = Vector3.new(475, 130, -289),
	[3133] = Vector3.new(514, 130, -276),
	[3134] = Vector3.new(562, 130, -300),
	[3135] = Vector3.new(609, 130, -324),
	[3136] = Vector3.new(613, 123, -332),
	[3137] = Vector3.new(609, 112, -340),
	[3138] = Vector3.new(600, 104, -352),
	[3139] = Vector3.new(599, 104, -362),
	[3140] = Vector3.new(617, 104, -372),
	[3141] = Vector3.new(603, 104, -382),
	[3142] = Vector3.new(-304, 66, -65),
	[3143] = Vector3.new(-396, 66, -107),
	[3144] = Vector3.new(-402, 66, -96),
	[3145] = Vector3.new(-447, 68, -103),
	[3146] = Vector3.new(-422, 68, -91),
	[3147] = Vector3.new(-405, 79, -110),
	[3148] = Vector3.new(-411, 79, -110),
	[3149] = Vector3.new(-424, 79, -110),
	[3150] = Vector3.new(-437, 79, -110),
	[3151] = Vector3.new(-416, 79, -102),
	[3152] = Vector3.new(-407, 88, -206),
	[3153] = Vector3.new(-418, 88, -206),
	[3154] = Vector3.new(-407, 88, -219),
	[3155] = Vector3.new(-418, 88, -219),
	[3156] = Vector3.new(-428, 89, -225),
	[3157] = Vector3.new(-417, 89, -233),
	[3158] = Vector3.new(-415, 89, -246),
	[3159] = Vector3.new(-423, 96, -247),
	[3160] = Vector3.new(-424, 96, -235),
	[3161] = Vector3.new(-431, 96, -236),
	[3162] = Vector3.new(-433, 96, -245),
	[3163] = Vector3.new(-441, 103, -233),
	[3164] = Vector3.new(-436, 103, -206),
	[3165] = Vector3.new(-432, 110, -196),
	[3166] = Vector3.new(-406, 110, -196),
	[3167] = Vector3.new(-194, 87, -224),
	[3168] = Vector3.new(-141, 110, -224),
	[3169] = Vector3.new(-116, 118, -224),
	[3170] = Vector3.new(-117, 118, -186),
	[3171] = Vector3.new(-117, 118, -169),
	[3172] = Vector3.new(-95, 118, -166),
	[3173] = Vector3.new(-87, 118, -147),
	[3174] = Vector3.new(-87, 118, -95),
	[3175] = Vector3.new(-79, 118, -86),
	[3176] = Vector3.new(-103, 119, -81),
	[3177] = Vector3.new(17, 148, -83),
	[3178] = Vector3.new(84, 176, -81),
	[3179] = Vector3.new(99, 177, -71),
	[3180] = Vector3.new(45, 161, -71),
	[3181] = Vector3.new(17, 148, -71),
	[3182] = Vector3.new(-34, 125, -71),
	[3183] = Vector3.new(17, 148, -60),
	[3184] = Vector3.new(17, 88, -60),
	[3185] = Vector3.new(-88, 118, -125),
	[3186] = Vector3.new(-97, 127, -103),
	[3187] = Vector3.new(-97, 127, -122),
	[3188] = Vector3.new(-105, 128, -114),
	[3189] = Vector3.new(-118, 127, -114),
	[3190] = Vector3.new(-113, 119, -81),
	[3191] = Vector3.new(-113, 119, -71),
	[3192] = Vector3.new(-103, 119, -71),
	[3193] = Vector3.new(-454, 66, -8),
	[3194] = Vector3.new(-454, 66, 6),
	[3195] = Vector3.new(-365, 68, -66),
	[3196] = Vector3.new(-360, 68, -55),
	[3197] = Vector3.new(-358, 68, 55),
	[3198] = Vector3.new(-358, 68, 73),
	[3199] = Vector3.new(-378, 68, 70),
	[3200] = Vector3.new(-414, 63, 81),
	[3201] = Vector3.new(-327, 68, -70),
	[3202] = Vector3.new(-351, 68, -69),
	[3203] = Vector3.new(-317, 68, -65),
	[3204] = Vector3.new(-328, 54, -26),
	[3205] = Vector3.new(-328, 36, 21),
	[3206] = Vector3.new(-328, 20, 77),
	[3207] = Vector3.new(-350, 54, -26),
	[3208] = Vector3.new(-350, 36, 21),
	[3209] = Vector3.new(-350, 20, 77),
	[3210] = Vector3.new(-445, 42, 111),
	[3211] = Vector3.new(-392, 20, 111),
	[3212] = Vector3.new(-392, 20, 97),
	[3213] = Vector3.new(-419, 25, 103),
	[3214] = Vector3.new(-420, 23, 154),
	[3215] = Vector3.new(-420, 25, 140),
	[3216] = Vector3.new(-435, 41, 131),
	[3217] = Vector3.new(-436, 37, 157),
	[3218] = Vector3.new(-460, 41, 132),
	[3219] = Vector3.new(-472, 47, 130),
	[3220] = Vector3.new(-474, 60, 112),
	[3221] = Vector3.new(-449, 41, 143),
	[3222] = Vector3.new(-477, 48, 143),
	[3223] = Vector3.new(-446, 37, 160),
	[3224] = Vector3.new(-462, 37, 158),
	[3225] = Vector3.new(-483, 37, 162),
	[3226] = Vector3.new(-446, 30, 172),
	[3227] = Vector3.new(-464, 30, 168),
	[3228] = Vector3.new(-491, 30, 172),
	[3229] = Vector3.new(-456, 30, 165),
	[3230] = Vector3.new(-429, 30, 95),
	[3231] = Vector3.new(-439, 37, 91),
	[3232] = Vector3.new(-450, 37, 86),
	[3233] = Vector3.new(-464, 37, 86),
	[3234] = Vector3.new(-483, 37, 83),
	[3235] = Vector3.new(-426, 30, 85),
	[3236] = Vector3.new(-414, 26, 90),
	[3237] = Vector3.new(-407, 26, 126),
	[3238] = Vector3.new(-438, 30, 79),
	[3239] = Vector3.new(-458, 30, 81),
	[3240] = Vector3.new(-468, 30, 81),
	[3241] = Vector3.new(-263, 18, 159),
	[3242] = Vector3.new(-263, 18, 174),
	[3243] = Vector3.new(-278, 18, 174),
	[3244] = Vector3.new(-263, 18, 189),
	[3245] = Vector3.new(-278, 18, 189),
	[3246] = Vector3.new(-263, 18, 204),
	[3247] = Vector3.new(-278, 18, 204),
	[3248] = Vector3.new(-263, 18, 219),
	[3249] = Vector3.new(-278, 18, 219),
	[3250] = Vector3.new(-263, 18, 234),
	[3251] = Vector3.new(-278, 18, 234),
	[3252] = Vector3.new(-285, 18, 189),
	[3253] = Vector3.new(-285, 18, 204),
	[3254] = Vector3.new(-285, 18, 221),
	[3255] = Vector3.new(-268, 18, 247),
	[3256] = Vector3.new(-262, 18, 245),
	[3257] = Vector3.new(-268, 27, 262),
	[3258] = Vector3.new(-249, 27, 270),
	[3259] = Vector3.new(-251, 27, 253),
	[3260] = Vector3.new(-282, 20, 245),
	[3261] = Vector3.new(-263, 30, 134),
	[3262] = Vector3.new(-263, 50, 88),
	[3263] = Vector3.new(-238, 34, 77),
	[3264] = Vector3.new(-206, 34, 77),
	[3265] = Vector3.new(-194, 29, 63),
	[3266] = Vector3.new(-269, 51, 70),
	[3267] = Vector3.new(-275, 51, 58),
	[3268] = Vector3.new(-293, 51, 52),
	[3269] = Vector3.new(-312, 51, 52),
	[3270] = Vector3.new(-312, 69, 36),
	[3271] = Vector3.new(-315, 68, 5),
	[3272] = Vector3.new(-308, 68, 5),
	[3273] = Vector3.new(-280, 74, 0),
	[3274] = Vector3.new(-268, 74, 0),
	[3275] = Vector3.new(-251, 55, -1),
	[3276] = Vector3.new(-228, 55, -1),
	[3277] = Vector3.new(-260, 45, -52),
	[3278] = Vector3.new(-260, 45, -23),
	[3279] = Vector3.new(-260, 45, 3),
	[3280] = Vector3.new(-259, 45, 23),
	[3281] = Vector3.new(-267, 51, 81),
	[3282] = Vector3.new(-276, 51, 74),
	[3283] = Vector3.new(-287, 51, 73),
	[3284] = Vector3.new(-298, 51, 80),
	[3285] = Vector3.new(-311, 51, 80),
	[3286] = Vector3.new(-306, 68, -13),
	[3287] = Vector3.new(-298, 74, 4),
	[3288] = Vector3.new(-285, 74, 22),
	[3289] = Vector3.new(-317, 68, -26),
	[3290] = Vector3.new(-339, 44, 271),
	[3291] = Vector3.new(-321, 44, 271),
	[3292] = Vector3.new(-339, 66, 253),
	[3293] = Vector3.new(-397, 28, 128),
	[3294] = Vector3.new(-353, 73, 222),
	[3295] = Vector3.new(-353, 73, 213),
	[3296] = Vector3.new(-353, 73, 204),
	[3297] = Vector3.new(-184, 28, 53),
	[3298] = Vector3.new(-229, 35, 50),
	[3299] = Vector3.new(-227, 68, -54),
	[3300] = Vector3.new(-318, 51, 45),
	[3301] = Vector3.new(-307, 51, 44),
	[3302] = Vector3.new(-304, 52, 52),
	[3303] = Vector3.new(-340, 46, 256),
	[3304] = Vector3.new(-331, 46, 259),
	[3305] = Vector3.new(-350, 46, 259),
	[3306] = Vector3.new(-467, 47, 125),
	[3307] = Vector3.new(-471, 47, 125),
	[3308] = Vector3.new(-483, 47, 125),
	[3309] = Vector3.new(-483, 47, 130),
	[3310] = Vector3.new(-477, 47, 133),
	[3311] = Vector3.new(-468, 47, 134),
	[3312] = Vector3.new(-471, 116, -71),
	[3313] = Vector3.new(-456, 116, -71),
	[3314] = Vector3.new(-441, 116, -71),
	[3315] = Vector3.new(-426, 116, -71),
	[3316] = Vector3.new(-411, 116, -71),
	[3317] = Vector3.new(-396, 116, -71),
	[3320] = Vector3.new(-471, 116, -56),
	[3321] = Vector3.new(-456, 116, -56),
	[3322] = Vector3.new(-441, 116, -56),
	[3323] = Vector3.new(-426, 116, -56),
	[3324] = Vector3.new(-411, 116, -56),
	[3325] = Vector3.new(-396, 116, -56),
	[3326] = Vector3.new(-381, 116, -56),
	[3328] = Vector3.new(-471, 116, -41),
	[3329] = Vector3.new(-456, 116, -41),
	[3330] = Vector3.new(-441, 116, -41),
	[3331] = Vector3.new(-426, 116, -41),
	[3332] = Vector3.new(-411, 116, -41),
	[3333] = Vector3.new(-396, 116, -41),
	[3334] = Vector3.new(-381, 116, -41),
	[3335] = Vector3.new(-366, 116, -41),
	[3336] = Vector3.new(-471, 116, -26),
	[3337] = Vector3.new(-456, 116, -26),
	[3338] = Vector3.new(-441, 116, -26),
	[3339] = Vector3.new(-426, 116, -26),
	[3340] = Vector3.new(-411, 116, -26),
	[3341] = Vector3.new(-396, 116, -26),
	[3342] = Vector3.new(-381, 116, -26),
	[3343] = Vector3.new(-366, 116, -26),
	[3344] = Vector3.new(-471, 116, -11),
	[3345] = Vector3.new(-456, 116, -11),
	[3346] = Vector3.new(-441, 116, -11),
	[3347] = Vector3.new(-426, 116, -11),
	[3348] = Vector3.new(-411, 116, -11),
	[3349] = Vector3.new(-396, 116, -11),
	[3350] = Vector3.new(-381, 116, -11),
	[3351] = Vector3.new(-366, 116, -11),
	[3352] = Vector3.new(-471, 116, 4),
	[3353] = Vector3.new(-456, 116, 4),
	[3354] = Vector3.new(-441, 116, 4),
	[3355] = Vector3.new(-426, 116, 4),
	[3356] = Vector3.new(-411, 116, 4),
	[3357] = Vector3.new(-396, 116, 4),
	[3358] = Vector3.new(-381, 116, 4),
	[3359] = Vector3.new(-366, 116, 4),
	[3360] = Vector3.new(-471, 116, 19),
	[3361] = Vector3.new(-456, 116, 19),
	[3362] = Vector3.new(-441, 116, 19),
	[3363] = Vector3.new(-426, 116, 19),
	[3364] = Vector3.new(-411, 116, 19),
	[3365] = Vector3.new(-396, 116, 19),
	[3366] = Vector3.new(-381, 116, 19),
	[3367] = Vector3.new(-366, 116, 19),
	[3368] = Vector3.new(-471, 116, 34),
	[3370] = Vector3.new(-441, 116, 34),
	[3371] = Vector3.new(-426, 116, 34),
	[3372] = Vector3.new(-411, 116, 34),
	[3373] = Vector3.new(-396, 116, 34),
	[3374] = Vector3.new(-381, 116, 34),
	[3375] = Vector3.new(-366, 116, 34),
	[3376] = Vector3.new(-471, 116, 49),
	[3377] = Vector3.new(-456, 116, 49),
	[3378] = Vector3.new(-441, 116, 49),
	[3379] = Vector3.new(-426, 116, 49),
	[3380] = Vector3.new(-411, 116, 49),
	[3381] = Vector3.new(-396, 116, 49),
	[3382] = Vector3.new(-381, 116, 49),
	[3383] = Vector3.new(-366, 116, 49),
	[3384] = Vector3.new(-471, 116, 64),
	[3385] = Vector3.new(-456, 116, 64),
	[3386] = Vector3.new(-441, 116, 64),
	[3387] = Vector3.new(-426, 116, 64),
	[3388] = Vector3.new(-411, 116, 64),
	[3389] = Vector3.new(-396, 116, 64),
	[3390] = Vector3.new(-381, 116, 64),
	[3392] = Vector3.new(-463, 116, 40),
	[3393] = Vector3.new(-451, 116, 28),
	[3394] = Vector3.new(-457, 116, 33),
	[3395] = Vector3.new(16, 176, -88),
	[3396] = Vector3.new(-17, 176, -179),
	[3397] = Vector3.new(-39, 177, -189),
	[3398] = Vector3.new(-4, 176, -189),
	[3399] = Vector3.new(-51, 184, -210),
	[3400] = Vector3.new(-29, 184, -210),
	[3401] = Vector3.new(-2, 184, -210),
	[3402] = Vector3.new(-2, 184, -224),
	[3403] = Vector3.new(-34, 184, -227),
	[3404] = Vector3.new(-11, 184, -238),
	[3405] = Vector3.new(-39, 194, -241),
	[3406] = Vector3.new(-38, 206, -250),
	[3407] = Vector3.new(-130, 232, -250),
	[3408] = Vector3.new(-340, 134, -250),
	[3409] = Vector3.new(-340, 132, -265),
	[3410] = Vector3.new(-340, 132, -292),
	[3411] = Vector3.new(-340, 132, -301),
	[3412] = Vector3.new(-340, 132, -338),
	[3413] = Vector3.new(-340, 132, -349),
	[3414] = Vector3.new(-340, 132, -380),
	[3415] = Vector3.new(-20, 176, -188),
	[3416] = Vector3.new(-25, 176, -198),
	[3417] = Vector3.new(10, 179, -232),
	[3418] = Vector3.new(10, 179, -208),
	[3419] = Vector3.new(142, 182, -219),
	[3420] = Vector3.new(125, 182, -232),
	[3421] = Vector3.new(201, 162, -199),
	[3422] = Vector3.new(132, 170, -179),
	[3423] = Vector3.new(132, 170, -187),
	[3424] = Vector3.new(144, 169, -182),
	[3425] = Vector3.new(153, 160, -185),
	[3426] = Vector3.new(163, 160, -154),
	[3427] = Vector3.new(200, 160, -162),
	[3428] = Vector3.new(225, 160, -196),
	[3429] = Vector3.new(147, 160, -162),
	[3430] = Vector3.new(49, 229, -408),
	[3431] = Vector3.new(44, 232, -418),
	[3432] = Vector3.new(23, 229, -409),
	[3433] = Vector3.new(21, 232, -418),
	[3434] = Vector3.new(94, 229, -424),
	[3435] = Vector3.new(140, 229, -455),
	[3436] = Vector3.new(152, 231, -450),
	[3437] = Vector3.new(163, 231, -444),
	[3438] = Vector3.new(173, 241, -429),
	[3439] = Vector3.new(182, 241, -422),
	[3440] = Vector3.new(187, 248, -398),
	[3441] = Vector3.new(187, 248, -387),
	[3442] = Vector3.new(186, 256, -368),
	[3443] = Vector3.new(185, 256, -354),
	[3444] = Vector3.new(184, 263, -340),
	[3445] = Vector3.new(179, 263, -329),
	[3446] = Vector3.new(172, 273, -318),
	[3447] = Vector3.new(163, 273, -309),
	[3448] = Vector3.new(154, 279, -295),
	[3449] = Vector3.new(144, 279, -289),
	[3450] = Vector3.new(131, 285, -277),
	[3451] = Vector3.new(119, 285, -278),
	[3452] = Vector3.new(90, 310, -284),
	[3453] = Vector3.new(34, 304, -298),
	[3454] = Vector3.new(-18, 310, -283),
	[3455] = Vector3.new(-17, 313, -270),
	[3456] = Vector3.new(34, 304, -325),
	[3457] = Vector3.new(35, 199, -330),
	[3458] = Vector3.new(21, 192, -300),
	[3459] = Vector3.new(11, 195, -301),
	[3460] = Vector3.new(-46, 195, -303),
	[3461] = Vector3.new(-86, 183, -323),
	[3462] = Vector3.new(-92, 183, -296),
	[3463] = Vector3.new(-60, 183, -305),
	[3464] = Vector3.new(33, 236, -512),
	[3465] = Vector3.new(-494, 52, 410),
	[3466] = Vector3.new(-300, 17, 343),
	[3467] = Vector3.new(-324, 33, 349),
	[3468] = Vector3.new(-413, 50, 412),
	[3469] = Vector3.new(-434, 50, 407),
	[3470] = Vector3.new(-380, 72, 458),
	[3471] = Vector3.new(-381, 72, 446),
	[3472] = Vector3.new(-406, 50, 387),
	[3473] = Vector3.new(-320, 95, 471),
	[3474] = Vector3.new(-320, 95, 481),
	[3475] = Vector3.new(-320, 95, 491),
	[3476] = Vector3.new(-320, 95, 501),
	[3477] = Vector3.new(-320, 95, 511),
	[3478] = Vector3.new(-328, 95, 471),
	[3479] = Vector3.new(-328, 95, 481),
	[3480] = Vector3.new(-328, 95, 491),
	[3481] = Vector3.new(-328, 95, 501),
	[3482] = Vector3.new(-328, 95, 511),
	[3483] = Vector3.new(-328, 95, 521),
	[3484] = Vector3.new(-336, 95, 471),
	[3485] = Vector3.new(-336, 95, 481),
	[3486] = Vector3.new(-336, 95, 491),
	[3487] = Vector3.new(-336, 95, 501),
	[3488] = Vector3.new(-336, 95, 511),
	[3489] = Vector3.new(-336, 95, 521),
	[3490] = Vector3.new(-344, 95, 471),
	[3491] = Vector3.new(-344, 95, 481),
	[3492] = Vector3.new(-344, 95, 491),
	[3493] = Vector3.new(-344, 95, 501),
	[3494] = Vector3.new(-344, 95, 511),
	[3495] = Vector3.new(-344, 95, 521),
	[3496] = Vector3.new(-352, 95, 471),
	[3497] = Vector3.new(-352, 95, 481),
	[3498] = Vector3.new(-352, 95, 491),
	[3499] = Vector3.new(-352, 95, 501),
	[3500] = Vector3.new(-352, 95, 511),
	[3501] = Vector3.new(-352, 95, 521),
	[3502] = Vector3.new(-360, 95, 471),
	[3503] = Vector3.new(-360, 95, 481),
	[3504] = Vector3.new(-360, 95, 491),
	[3505] = Vector3.new(-360, 95, 501),
	[3506] = Vector3.new(-360, 95, 511),
	[3507] = Vector3.new(-360, 95, 521),
	[3508] = Vector3.new(-368, 95, 471),
	[3509] = Vector3.new(-368, 95, 481),
	[3510] = Vector3.new(-368, 95, 491),
	[3511] = Vector3.new(-368, 95, 501),
	[3512] = Vector3.new(-368, 95, 511),
	[3513] = Vector3.new(-376, 95, 471),
	[3514] = Vector3.new(-376, 95, 481),
	[3515] = Vector3.new(-376, 95, 491),
	[3516] = Vector3.new(-376, 95, 501),
	[3517] = Vector3.new(-376, 95, 511),
	[3518] = Vector3.new(-384, 95, 471),
	[3519] = Vector3.new(-384, 95, 481),
	[3520] = Vector3.new(-384, 95, 491),
	[3521] = Vector3.new(-384, 95, 501),
	[3522] = Vector3.new(-392, 95, 471),
	[3523] = Vector3.new(-392, 95, 481),
	[3524] = Vector3.new(-392, 95, 491),
	[3525] = Vector3.new(-392, 95, 501),
	[3526] = Vector3.new(-400, 95, 471),
	[3527] = Vector3.new(-400, 95, 481),
	[3528] = Vector3.new(-400, 95, 491),
	[3529] = Vector3.new(-400, 95, 501),
	[3530] = Vector3.new(-408, 95, 471),
	[3531] = Vector3.new(-408, 95, 481),
	[3532] = Vector3.new(-408, 95, 491),
	[3533] = Vector3.new(-416, 95, 471),
	[3534] = Vector3.new(-416, 95, 481),
	[3535] = Vector3.new(-416, 95, 491),
	[3536] = Vector3.new(-424, 95, 471),
	[3537] = Vector3.new(-424, 95, 481),
	[3538] = Vector3.new(-432, 95, 471),
	[3539] = Vector3.new(-432, 95, 481),
	[3540] = Vector3.new(-344, 95, 528),
	[3541] = Vector3.new(-433, 109, 604),
	[3542] = Vector3.new(-433, 109, 594),
	[3543] = Vector3.new(-433, 109, 584),
	[3544] = Vector3.new(-433, 109, 574),
	[3545] = Vector3.new(-433, 109, 564),
	[3546] = Vector3.new(-433, 109, 554),
	[3547] = Vector3.new(-433, 109, 544),
	[3548] = Vector3.new(-433, 109, 534),
	[3549] = Vector3.new(-433, 109, 524),
	[3550] = Vector3.new(-433, 109, 514),
	[3551] = Vector3.new(-433, 109, 504),
	[3552] = Vector3.new(-433, 109, 494),
	[3553] = Vector3.new(-423, 109, 604),
	[3554] = Vector3.new(-423, 109, 594),
	[3555] = Vector3.new(-423, 109, 584),
	[3556] = Vector3.new(-423, 109, 574),
	[3557] = Vector3.new(-423, 109, 564),
	[3558] = Vector3.new(-423, 109, 554),
	[3559] = Vector3.new(-423, 109, 544),
	[3560] = Vector3.new(-423, 109, 534),
	[3561] = Vector3.new(-423, 109, 524),
	[3562] = Vector3.new(-423, 109, 514),
	[3563] = Vector3.new(-423, 109, 504),
	[3564] = Vector3.new(-413, 109, 594),
	[3565] = Vector3.new(-413, 109, 584),
	[3566] = Vector3.new(-413, 109, 574),
	[3568] = Vector3.new(-413, 109, 554),
	[3569] = Vector3.new(-413, 109, 544),
	[3570] = Vector3.new(-413, 109, 534),
	[3571] = Vector3.new(-413, 109, 524),
	[3572] = Vector3.new(-413, 109, 514),
	[3573] = Vector3.new(-403, 109, 584),
	[3574] = Vector3.new(-403, 109, 574),
	[3576] = Vector3.new(-403, 109, 554),
	[3577] = Vector3.new(-403, 109, 544),
	[3578] = Vector3.new(-403, 109, 534),
	[3579] = Vector3.new(-403, 109, 524),
	[3580] = Vector3.new(-403, 109, 514),
	[3581] = Vector3.new(-393, 109, 574),
	[3583] = Vector3.new(-393, 109, 554),
	[3584] = Vector3.new(-393, 109, 544),
	[3585] = Vector3.new(-393, 109, 534),
	[3586] = Vector3.new(-393, 109, 524),
	[3587] = Vector3.new(-393, 109, 514),
	[3588] = Vector3.new(-383, 109, 564),
	[3589] = Vector3.new(-383, 109, 554),
	[3590] = Vector3.new(-383, 109, 544),
	[3591] = Vector3.new(-383, 109, 534),
	[3592] = Vector3.new(-383, 109, 524),
	[3593] = Vector3.new(-373, 109, 554),
	[3594] = Vector3.new(-373, 109, 544),
	[3595] = Vector3.new(-373, 109, 534),
	[3596] = Vector3.new(-373, 109, 524),
	[3597] = Vector3.new(-363, 109, 544),
	[3598] = Vector3.new(-363, 109, 534),
	[3599] = Vector3.new(-353, 109, 534),
	[3600] = Vector3.new(-413, 109, 504),
	[3601] = Vector3.new(-184, 72, 509),
	[3602] = Vector3.new(-138, 72, 499),
	[3603] = Vector3.new(-178, 73, 533),
	[3604] = Vector3.new(-368, 81, 459),
	[3605] = Vector3.new(-368, 81, 449),
	[3606] = Vector3.new(-483, 142, 411),
	[3607] = Vector3.new(-543, 123, 462),
	[3608] = Vector3.new(-534, 123, 462),
	[3609] = Vector3.new(-525, 123, 462),
	[3610] = Vector3.new(-516, 123, 462),
	[3611] = Vector3.new(-507, 123, 462),
	[3612] = Vector3.new(-498, 123, 462),
	[3613] = Vector3.new(-489, 123, 462),
	[3614] = Vector3.new(-480, 123, 462),
	[3615] = Vector3.new(-471, 123, 462),
	[3616] = Vector3.new(-462, 123, 462),
	[3617] = Vector3.new(-453, 123, 462),
	[3618] = Vector3.new(-444, 123, 462),
	[3619] = Vector3.new(-204, 17, 370),
	[3620] = Vector3.new(-315, 82, 415),
	[3621] = Vector3.new(-285, 79, 416),
	[3622] = Vector3.new(-370, 88, 436),
	[3623] = Vector3.new(-352, 89, 431),
	[3624] = Vector3.new(-334, 89, 423),
	[3625] = Vector3.new(-335, 88, 406),
	[3626] = Vector3.new(-350, 88, 411),
	[3627] = Vector3.new(-371, 87, 420),
	[3628] = Vector3.new(-378, 81, 410),
	[3629] = Vector3.new(-387, 81, 395),
	[3630] = Vector3.new(-393, 81, 374),
	[3631] = Vector3.new(-398, 92, 361),
	[3632] = Vector3.new(-410, 101, 349),
	[3633] = Vector3.new(-394, 91, 348),
	[3634] = Vector3.new(-394, 90, 308),
	[3635] = Vector3.new(-353, 46, 350),
	[3636] = Vector3.new(-458, 122, 347),
	[3637] = Vector3.new(131, 65, 281),
	[3638] = Vector3.new(142, 65, 270),
	[3639] = Vector3.new(114, 65, 296),
	[3640] = Vector3.new(152, 65, 259),
	[3641] = Vector3.new(121, 65, 259),
	[3642] = Vector3.new(127, 65, 311),
	[3643] = Vector3.new(146, 65, 297),
	[3644] = Vector3.new(129, 65, 335),
	[3645] = Vector3.new(173, 66, 309),
	[3646] = Vector3.new(175, 65, 329),
	[3647] = Vector3.new(157, 65, 345),
	[3648] = Vector3.new(165, 71, 353),
	[3649] = Vector3.new(182, 71, 338),
	[3650] = Vector3.new(192, 71, 351),
	[3651] = Vector3.new(177, 71, 364),
	[3652] = Vector3.new(197, 77, 357),
	[3653] = Vector3.new(183, 77, 370),
	[3654] = Vector3.new(204, 77, 391),
	[3655] = Vector3.new(216, 77, 381),
	[3656] = Vector3.new(221, 84, 387),
	[3657] = Vector3.new(209, 84, 397),
	[3658] = Vector3.new(236, 84, 407),
	[3659] = Vector3.new(228, 84, 414),
	[3660] = Vector3.new(242, 89, 414),
	[3661] = Vector3.new(234, 89, 420),
	[3662] = Vector3.new(252, 91, 435),
	[3663] = Vector3.new(158, 65, 327),
	[3664] = Vector3.new(276, 25251, -715),
	[3665] = Vector3.new(284, 25253, -723),
	[3666] = Vector3.new(277, 25255, -730),
	[3667] = Vector3.new(271, 25257, -725),
	[3668] = Vector3.new(263, 25255, -730),
	[3669] = Vector3.new(256, 25253, -723),
	[3670] = Vector3.new(264, 25251, -714),
	[3671] = Vector3.new(271, 25283, -837),
	[3672] = Vector3.new(271, 25292, -844),
	[3673] = Vector3.new(258, 25285, -846),
	[3674] = Vector3.new(263, 25292, -848),
	[3675] = Vector3.new(285, 25285, -846),
	[3676] = Vector3.new(280, 25292, -848),
	[3677] = Vector3.new(286, 25290, -866),
	[3678] = Vector3.new(258, 25290, -866),
	[3679] = Vector3.new(271, 25292, -866),
}
end a.X=function()local c=a.cache.X if not c then c={c=b()}a.cache.X=c end return c.c end end do local function b()a.a()

const d = a.W()

const e= a.X()
local f

const g= {
	workspace.Map,
	workspace.Gates,
	workspace:FindFirstChild"Leaderboards",
}

for h, i in workspace.Decorations:GetDescendants() do
	if i:IsA"Model"then
		table.insert(g, i)
	end
end

const h = RaycastParams.new()
h.FilterDescendantsInstances = g
h.FilterType = Enum.RaycastFilterType.Include

const i = 100
const j = i * i

const function k(
	l,
	m,
	n,
	o
)	
if n == e then
		const p = f or d(e)
		f = p

		const q = p(l, i, h, o)
		return q, if q and m then p(m, nil, nil, o) else nil
	end

	local p	
local q = j

	local r	
local s = math.huge

	for t, u in n do
		if o and o[t] then
			continue
		end

		const v = u - l
		const w = v:Dot(v)

		if w < q and not workspace:Raycast(l, v, h) then
			p = t
			q = w
		end

		if m then
			const x = m - u
			const y = x:Dot(x)

			if y < s then
				r = t
				s = y
			end
		end
	end

	return p, r
end

return k
end a.Y=function()local c=a.cache.Y if not c then c={c=b()}a.cache.Y=c end return c.c end end do local function b()
const c = a.f()
const d = c.Context

const e = a.b()
const f = e.UserInputService
const g = e.RunService.Heartbeat
const h = e.RunService.PreRender

const function i(j, k)	
if k.Jump then
		return true
	end

	const l = k:GetState()
	return l == Enum.HumanoidStateType.Freefall
		or l == Enum.HumanoidStateType.Landed
		or j:FindFirstChild"Glider"~= nil
end

const function j(k, l)	
const m, n = l.X - k.X, l.Z - k.Z
	return m * m + n * n
end

const function k(l)	
return l.Health == 0 or d.Cancelled == true
end

const function l()
	const m= {}
	for n, o in getconnections(f.JumpRequest) do
		table.insert(m, o)
		o:Disable()
	end

	
	c.Humanoid.Jump = true
	for n, o in m do o:Enable() end
end

const function m(n, o)	
const p = os.clock() + 4

	while not k(o) and os.clock() < p do
		if not i(n, o) then
			return true
		end

		g:Wait()
	end

	return false
end

const function n(o, p, q, r)	
const s, t = q.X, q.Z

	while not k(o) do
		const u = p.Position
		const v, w = s - u.X, t - u.Z

		if v * v + w * w < 16 or r <= 0 then
			return true
		end

		o:Move(Vector3.new(v, 0, w).Unit, false)
		r -= h:Wait()
	end

	return false
end

const function o(
	p,
	q,
	r,
	s,
	t,
	u,
	v,
	w
)	
const x = s * s
	const y = not v and not w
	const z, A, B = r.X, r.Y, r.Z
	local C, D = 0, 0
	local E = q.Position
	local F = E

	while not k(p) and not (w and d.Cancelled2) do
		const G, H = z - F.X, B - F.Z
		const I = if t then A - F.Y else 0
		const J = G * G + H * H

		if J + I * I < x then
			return true
		end

		if u and v and v > F.Y + 2 then
			if J > j(F, u) then
				return true
			end
		end

		if (y and C >= 6) or D > 0.1 or J == 0 then
			break
		end

		p:Move(Vector3.new(G, 0, H).Unit, false)
		const K = h:Wait()
		C += K

		F = q.Position
		if C > 0.2 and (F - E).Magnitude < 0.1 then
			D += K
			if not y and D > 0.1 then
				break
			end
		else
			E = F
			D = 0
		end
	end

	return false
end

return {
	InAir = i,
	HorizontalDistanceSquared = j,
	Stopped = k,
	Jump = l,
	WaitUntilLanded = m,

	MoveTowardFor = n,
	WalkTo = o,
}
end a.Z=function()local c=a.cache.Z if not c then c={c=b()}a.cache.Z=c end return c.c end end do local function b()
const c = a.f()
const d = a.b()
.LocalPlayer

const e = a.d()
.Button
const f = a.Z().WalkTo

return function(g)	const h = c.Humanoid
	const i = c.Root

	const j = workspace.Toys:FindFirstChild(g)
	const k = if j then j:FindFirstChild"Platform"else nil

	if not j or not k or not k:IsA"BasePart"then
		return false
	end

	const l = k.Position
	const m = i.Position - l

	if m:Dot(m) > 144 and not f(h, i, l, 8, true) then
		return false
	end
local n, o =e("Toys", true, d, j)
	if o == "Red" then
		return false
	end

	e("Toys", nil, d, j)
	task.wait(if g == "Red Cannon" then 0.1 else 1)
	return true
end
end a._=function()local c=a.cache._ if not c then c={c=b()}a.cache._=c end return c.c end end do local function b()
const c = a.f()
const d = a.b()
.WaitWhile
const e = a._()

const f = a.Z()const g = f.HorizontalDistanceSquared
const h = f.Stopped
const i = f.MoveTowardFor
const j = f.WaitUntilLanded

return function(k, l, m)	
if not e"Red Cannon"then
		return false
	end

	const n = c.Character
	const o = c.Humanoid
	const p = c.Root

	if m == 0 then
		
		d(function()
			return g(p.Position, k) > 16
				and not h(o)
		end, l)
	else
		task.wait(l)

		if h(o) then
			return false
		end

		o.Jump = true
		o.Jump = false
		o.Jump = true
		o.Jump = false

		if not i(o, p, k, m) then
			return false
		end

		o.Jump = true
	end

	return j(n, o)
end
end a.aa=function()local c=a.cache.aa if not c then c={c=b()}a.cache.aa=c end return c.c end end do local function b()
const c = a.f()

const d = a.Z()
const e = d.Stopped
const f = d.WalkTo
const g = d.Jump

const h = Vector3.new(219, 4, 125)
const i = Vector3.new(227, 4, 120)
const j = Vector3.new(219, 18, 132)

return function(k)	
const l, m = c.Humanoid, c.Root
	const n = workspace.Decorations.Misc:FindFirstChild"Blue Flower 5"
	
if not f(l, m, if n then i else h, 2) then
		return false
	end

	
	task.wait(0.35)
	if e(l) then return false end
	g()
	

	if n and not f(l, m, j, 2) then
		return false
	end

	return f(l, m, k, 2)
end
end a.ab=function()local c=a.cache.ab if not c then c={c=b()}a.cache.ab=c end return c.c end end do local function b()
const c = a.f()
const d = a.Z().Stopped

const e = a.b()
const f = e.UserInputService
const g = e.RunService.Heartbeat
const h = e.LocalPlayer

const function i()	
return f.MouseBehavior == Enum.MouseBehavior.LockCenter
end

const function j()	
const k = h.PlayerGui.ShiftLockButton.MouseLockLabel

	if k.Visible then
		return k
	else
		const l = h.PlayerGui:FindFirstChild"ControlGui"		
const m = l and l:FindFirstChild"BottomLeftControl"		
const n = m and m:FindFirstChild"MouseLockLabel"
		
if n and n:IsA"ImageButton"then
			return n
		end
	end

	return nil
end

const function k(l)	
if l == i() then
		return true
	end

	const m = c.Humanoid
	local n = j()

	if not n then
		UserSettings().GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
		const o = os.clock() + 1

		while not n and os.clock() < o and g:Wait() do
			if d(m) then
				return false
			end

			n = j()
		end
	end

	if n then
		firesignal(n.MouseButton1Click)
	end

	return false
end

return {
	ShiftLock = k,
}
end a.ac=function()local c=a.cache.ac if not c then c={c=b()}a.cache.ac=c end return c.c end end do local function b()
const c = a.f()
const d = a.b()
const e = d.RunService.Heartbeat

const f = a.Z()
const g = f.Stopped

const h = a.ac()
const i = h.ShiftLock

const j = Vector3.new(1, 0, 0)
const k = Vector3.new(0, 1, -0.5)
const l = Vector3.new(0, -1, -0.5)
const m = Vector3.new(-340, 132, -378)

const function n(o, p)	
const q, r, s = c.Character, c.Humanoid, c.Root
	task.wait(0.3)

	const t = os.clock() + 1
	while not q:FindFirstChild"Glider"and not g(r) and os.clock() < t do
		r.Jump = true
		e:Wait()
		r.Jump = false
		e:Wait()
	end

	if q:FindFirstChild"Glider"then
		if not f.MoveTowardFor(r, s, o, p) then
			return false
		end

		r.Jump = true
		r.Jump = false
		return f.WaitUntilLanded(q, r)
	end

	return false
end

const function o(p, q)	
const r = c.Humanoid
	const s = workspace.CurrentCamera

	if i(true) then
		s.CFrame = CFrame.fromMatrix(s.CFrame.Position, j, q)
		task.wait(0.2)

		if not g(r) and i(false) then
			return n(p, 0.8)
		end
	end

	return false
end

return {
	DiamondGlider = function(p)		
return n(p, 2.6)
	end,
	Diamond1 = function(p)		
return o(p, k)
	end,
	Diamond2 = function(p)		
return f.WalkTo(c.Humanoid, c.Root, m, 5) and o(p, l)
	end,
	Diamond3 = function(p)		
return o(p, l)
	end,
}
end a.ad=function()local c=a.cache.ad if not c then c={c=b()}a.cache.ad=c end return c.c end end do local function b()
const c = a.f()
const d = Vector3.new(0, 0, 2)

const e = a.Z()
const f = e.Stopped
const g = e.MoveTowardFor
const h = e.Jump
const i = e.WaitUntilLanded

const function j(k)	
task.wait(0.5)
	return i(c.Character, c.Humanoid)
end

const function k(l)	
task.wait(0.2)
	const m, n = c.Humanoid, c.Root
	return g(m, n, l, 0.2) and g(m, n, l + d, 0.2)
end

const function l(m)	
const n, o, p = c.Character, c.Humanoid, c.Root
	task.wait(0.25)

	if f(o) then
		return false
	end

	h()
	return g(o, p, m, 1) and i(n, o)
end

return {
	DropWait = j,
	TunnelBearDrop = k,
	Night = l,
}
end a.ae=function()local c=a.cache.ae if not c then c={c=b()}a.cache.ae=c end return c.c end end do local function b()
const c = a.f()

const d = a.b()
const e = d.RunService
const f = d.LocalPlayer

const g = a.Z()
const h = g.Stopped
const i = g.Jump

const function j(k)	
c.Humanoid.Health = 0
	f.CharacterAdded:Wait()

	task.wait(1)
	return not h(c.Humanoid)
end

const function k(l, m)	
const n, o = c.Humanoid, c.Root
	const p, q, r = l.X, l.Y, l.Z + (if m then 10 else 0)
	const s = os.clock() + 2

	while not h(n) and os.clock() < s do
		const t = o.Position
		const u = math.abs(t.Y - q)

		const v = p - t.X
		const w = r - t.Z
		const x = v * v + w * w

		if
			m and u < 2 and n:GetState() == Enum.HumanoidStateType.Landed
			or not m and x < 16
		then
			return true
		end

		if m or u > 2 then
			i()
		end

		n:Move(Vector3.new(v, 0, w).Unit, false)
		e.PreRender:Wait()
	end

	return false
end

const function l(m)	
return k(m, false)
end

const function m(n)	
return k(n, true)
end

return {
	Reset = j,
	MultiJump = l,
	CoconutJump = m,
}
end a.af=function()local c=a.cache.af if not c then c={c=b()}a.cache.af=c end return c.c end end do local function b()
const c = a.aa()
const d = a._()




const e= {
	KingBeetle = a.ab(),
}

const f = {
a.ad(),
a.ae(),
a.af(),
}

for g, h in f do
	for i, j in h do
		e[i] = j
	end
end

const g= {
	BluePortal = "Blue Portal",
	RedPortal = "Red Portal",
	BlueCannon = "Blue Cannon",
	YellowCannon = "Yellow Cannon",
	Slingshot = "Slingshot",
}

const h= {
	["20BeeGate"] = { Delay = 0.6, Duration = 5 },
	["Badge Guild"] = { Delay = 0.95, Duration = 4.7 },
	["Bamboo Field"] = { Delay = 1.25, Duration = 2 },
	["Blue Flower Field"] = { Delay = 0.7, Duration = 3.3 },
	["Blue HQ"] = { Delay = 0.4, Duration = 4.4 },
	["Brown Bear"] = { Delay = 1.4, Duration = 6 },
	["Cactus Field"] = { Delay = 0.95, Duration = 2.7 },
	["Clover Field"] = { Delay = 0.5, Duration = 4 },
	["Honey Bee"] = { Delay = 1.15, Duration = 6 },
	["Mountain Top Field"] = { Delay = 2.25, Duration = 0 },
	["Mythic Meteor Shower"] = { Delay = 0.95, Duration = 6 },
	["Pine Tree Forest"] = { Delay = 0.925, Duration = 5 },
	["Pineapple Patch"] = { Delay = 1.85, Duration = 3 },
	["Polar Bear"] = { Delay = 1.2, Duration = 1.4 },
	["Pumpkin Patch"] = { Delay = 0.95, Duration = 3.5 },
	["Rose Field"] = { Delay = 0.55, Duration = 3 },
	["Spider Field"] = { Delay = 0.9, Duration = 0.3 },
	["Star Hall"] = { Delay = 0.75, Duration = 4.15 },
	["Strawberry Field"] = { Delay = 0.7, Duration = 1.8 },
	["Stump Field"] = { Delay = 1.85, Duration = 5.4 },
	["Treat Dispenser"] = { Delay = 1.6, Duration = 2.3 },
}



return function(i, j)	
const k = e[i]
	if k then
		return k(j)
	end

	const l = h[i]
	if l then
		return c(j, l.Delay, l.Duration)
	end

	const m = g[i]
	if m then
		return d(m)
	end

	return nil
end
end a.ag=function()local c=a.cache.ag if not c then c={c=b()}a.cache.ag=c end return c.c end end do local function b()
return {
	{ [8] = "", [2] = "", [2745] = "", [9] = "" },
	{ "", [3] = "", [9] = "", [8] = "", [10] = "" },
	{ [10] = "", [2] = "", [11] = "", [9] = "", [4] = "" },
	{ [12] = "", [10] = "", [11] = "", [5] = "", [3] = "" },
	{ [6] = "", [13] = "", [11] = "", [12] = "", [4] = "" },
	{ [7] = "", [13] = "", [12] = "", [5] = "", [14] = "" },
	{ [6] = "", [14] = "", [13] = "" },
	{ "", "", [9] = "", [15] = "", [2768] = "", [2745] = "", [16] = "" },
	{ "", "", "", [17] = "", [15] = "", [8] = "", [10] = "", [16] = "" },
	{ [17] = "", [9] = "", [16] = "", [2] = "", [3] = "", [11] = "", [18] = "", [4] = "" },
	{ [10] = "", [17] = "", [5] = "", [12] = "", [19] = "", [3] = "", [18] = "", [4] = "" },
	{ [6] = "", [18] = "", [13] = "", [20] = "", [19] = "", [11] = "", [5] = "", [4] = "" },
	{ [12] = "", [19] = "", [7] = "", [14] = "", [21] = "", [20] = "", [5] = "", [6] = "" },
	{ [6] = "", [13] = "", [21] = "", [20] = "", [7] = "" },
	{ [9] = "", [23] = "", [2768] = "", [8] = "", [2745] = "", [22] = "", [16] = "" },
	{ [17] = "", [9] = "", [23] = "", [15] = "", [8] = "", [10] = "", [22] = "", [24] = "" },
	{ [10] = "", [9] = "", [23] = "", [24] = "", [25] = "", [11] = "", [18] = "", [16] = "" },
	{ [17] = "", [24] = "", [12] = "", [25] = "", [19] = "", [11] = "", [26] = "", [10] = "" },
	{ [12] = "", [20] = "", [13] = "", [25] = "", [26] = "", [11] = "", [18] = "", [27] = "" },
	{ [12] = "", [26] = "", [13] = "", [21] = "", [19] = "", [28] = "", [14] = "", [27] = "" },
	{ [28] = "", [13] = "", [20] = "", [14] = "", [27] = "" },
	{ [2763] = "", [15] = "", [2768] = "", [23] = "", [2762] = "", [16] = "" },
	{ [17] = "", [31] = "", [2763] = "", [15] = "", [24] = "", [22] = "", [16] = "" },
	{ [17] = "", [23] = "", [25] = "", [18] = "", [32] = "", [31] = "", [16] = "" },
	{ [32] = "", [31] = "", [19] = "", [24] = "", [26] = "", [33] = "", [18] = "", [17] = "" },
	{ [32] = "", [34] = "", [19] = "", [25] = "", [33] = "", [20] = "", [18] = "", [27] = "" },
	{ [28] = "", [34] = "", [33] = "", [35] = "", [26] = "", [20] = "", [21] = "", [19] = "" },
	{ [34] = "", [35] = "", [21] = "", [20] = "", [27] = "" },
	[31] = { [32] = "", [23] = "", [25] = "", [38] = "", [39] = "", [2763] = "", [24] = "" },
	[32] = { [38] = "", [40] = "", [26] = "", [24] = "", [33] = "", [39] = "", [31] = "", [25] = "" },
	[33] = { [32] = "", [40] = "", [34] = "", [25] = "", [26] = "", [39] = "", [41] = "", [27] = "" },
	[34] = { [28] = "", [42] = "", [40] = "", [35] = "", [33] = "", [26] = "", [41] = "", [27] = "" },
	[35] = { [28] = "", [42] = "", [34] = "", [41] = "", [27] = "" },
	[38] = { [2764] = "", [2765] = "", [2763] = "", [2790] = "", [32] = "", [39] = "", [31] = "", [2791] = "" },
	[39] = { [32] = "", [40] = "", [2790] = "", [33] = "", [38] = "", [2765] = "", [31] = "", [2791] = "" },
	[40] = { [32] = "", [34] = "", [2790] = "", [2788] = "", [33] = "", [39] = "", [41] = "", [2765] = "" },
	[41] = { [2790] = "", [40] = "", [2787] = "", [35] = "", [33] = "", [2788] = "", [34] = "", [42] = "" },
	[42] = { [34] = "", [2787] = "", [35] = "", [41] = "", [2788] = "" },
	[43] = { [50] = "", [49] = "", [44] = "" },
	[44] = { [45] = "", [43] = "", [51] = "", [139] = "", [130] = "", [50] = "", [140] = "" },
	[45] = { [52] = "", [44] = "", [140] = "", [139] = "", [51] = "", [130] = "", [46] = "", [141] = "", [50] = "" },
	[46] = { [45] = "", [51] = "", [53] = "", [142] = "", [47] = "", [52] = "", [141] = "", [140] = "" },
	[47] = { [143] = "", [142] = "", [53] = "", [48] = "", [52] = "", [46] = "", [141] = "", [54] = "" },
	[48] = { [53] = "", [54] = "", [47] = "", [144] = "", [143] = "", [142] = "" },
	[49] = { [43] = "", [56] = "", [2982] = "", [50] = "" },
	[50] = { [43] = "", [56] = "", [51] = "", [45] = "", [57] = "", [49] = "", [44] = "" },
	[51] = { [57] = "", [56] = "", [46] = "", [58] = "", [52] = "", [50] = "", [44] = "", [45] = "" },
	[52] = { [58] = "", [57] = "", [51] = "", [59] = "", [47] = "", [46] = "", [53] = "", [45] = "" },
	[53] = { [59] = "", [60] = "", [58] = "", [54] = "", [47] = "", [52] = "", [48] = "", [46] = "" },
	[54] = { [59] = "", [142] = "", [144] = "", [60] = "", [53] = "", [143] = "", [47] = "", [48] = "" },
	[55] = { [56] = "", [62] = "", [61] = "" },
	[56] = { [57] = "", [55] = "", [51] = "", [62] = "", [63] = "", [50] = "", [49] = "", [61] = "" },
	[57] = { [58] = "", [56] = "", [51] = "", [63] = "", [62] = "", [50] = "", [52] = "", [64] = "" },
	[58] = { [57] = "", [64] = "", [51] = "", [63] = "", [53] = "", [52] = "", [65] = "", [59] = "" },
	[59] = { [58] = "", [60] = "", [53] = "", [54] = "", [66] = "", [65] = "", [64] = "", [52] = "" },
	[60] = { [59] = "", [53] = "", [54] = "", [66] = "", [65] = "" },
	[61] = { [56] = "", [62] = "", [67] = "", [55] = "", [68] = "" },
	[62] = { [57] = "", [56] = "", [69] = "", [68] = "", [63] = "", [67] = "", [55] = "", [61] = "" },
	[63] = { [57] = "", [56] = "", [69] = "", [62] = "", [70] = "", [68] = "", [58] = "", [64] = "" },
	[64] = { [57] = "", [59] = "", [69] = "", [63] = "", [70] = "", [65] = "", [71] = "", [58] = "" },
	[65] = { [58] = "", [64] = "", [70] = "", [60] = "", [71] = "", [72] = "", [66] = "", [59] = "" },
	[66] = { [72] = "", [60] = "", [71] = "", [65] = "", [59] = "" },
	[67] = { [68] = "", [62] = "", [73] = "", [74] = "", [61] = "" },
	[68] = { [73] = "", [63] = "", [69] = "", [62] = "", [75] = "", [67] = "", [74] = "", [61] = "" },
	[69] = { [68] = "", [64] = "", [75] = "", [62] = "", [70] = "", [63] = "", [76] = "", [74] = "" },
	[70] = { [75] = "", [64] = "", [69] = "", [63] = "", [71] = "", [65] = "", [76] = "", [77] = "" },
	[71] = { [72] = "", [64] = "", [76] = "", [66] = "", [70] = "", [65] = "", [77] = "", [78] = "" },
	[72] = { [78] = "", [71] = "", [65] = "", [77] = "", [66] = "" },
	[73] = { [80] = "", [79] = "", [67] = "", [68] = "", [74] = "" },
	[74] = { [81] = "", [69] = "", [75] = "", [68] = "", [79] = "", [73] = "", [80] = "", [67] = "" },
	[75] = { [81] = "", [80] = "", [69] = "", [68] = "", [70] = "", [82] = "", [76] = "", [74] = "" },
	[76] = { [81] = "", [83] = "", [69] = "", [71] = "", [70] = "", [75] = "", [77] = "", [82] = "" },
	[77] = { [78] = "", [83] = "", [71] = "", [72] = "", [70] = "", [84] = "", [76] = "", [82] = "" },
	[78] = { [72] = "", [83] = "", [71] = "", [163] = "", [77] = "", [84] = "" },
	[79] = { [85] = "", [80] = "", [73] = "", [86] = "", [74] = "" },
	[80] = { [81] = "", [85] = "", [75] = "", [87] = "", [79] = "", [73] = "", [86] = "", [74] = "" },
	[81] = { [86] = "", [82] = "", [75] = "", [80] = "", [87] = "", [88] = "", [76] = "", [74] = "" },
	[82] = { [81] = "", [83] = "", [75] = "", [87] = "", [89] = "", [77] = "", [76] = "", [88] = "" },
	[83] = { [78] = "", [90] = "", [88] = "", [84] = "", [89] = "", [76] = "", [77] = "", [82] = "" },
	[84] = { [78] = "", [83] = "", [167] = "", [90] = "", [163] = "", [77] = "", [89] = "" },
	[85] = { [80] = "", [79] = "", [91] = "", [86] = "" },
	[86] = { [85] = "", [93] = "", [81] = "", [80] = "", [79] = "", [87] = "", [92] = "" },
	[87] = { [81] = "", [92] = "", [88] = "", [80] = "", [82] = "", [94] = "", [86] = "", [93] = "" },
	[88] = { [81] = "", [83] = "", [93] = "", [95] = "", [87] = "", [94] = "", [89] = "", [82] = "" },
	[89] = { [94] = "", [83] = "", [88] = "", [96] = "", [90] = "", [95] = "", [84] = "", [82] = "" },
	[90] = { [83] = "", [96] = "", [167] = "", [163] = "", [89] = "", [95] = "", [84] = "", [171] = "" },
	[91] = { [85] = "", [97] = "", [92] = "" },
	[92] = { [99] = "", [98] = "", [87] = "", [91] = "", [86] = "", [93] = "" },
	[93] = { [98] = "", [100] = "", [88] = "", [94] = "", [87] = "", [99] = "", [86] = "", [92] = "" },
	[94] = { [99] = "", [101] = "", [88] = "", [89] = "", [87] = "", [95] = "", [100] = "", [93] = "" },
	[95] = { [102] = "", [101] = "", [88] = "", [96] = "", [89] = "", [94] = "", [90] = "", [100] = "" },
	[96] = { [102] = "", [101] = "", [90] = "", [89] = "", [95] = "", [167] = "", [171] = "" },
	[97] = { [91] = "", [98] = "" },
	[98] = { [97] = "", [93] = "", [99] = "", [92] = "" },
	[99] = { [98] = "", [100] = "", [94] = "", [93] = "", [92] = "" },
	[100] = { [101] = "", [94] = "", [95] = "", [99] = "", [2905] = "", [93] = "" },
	[101] = { [102] = "", [96] = "", [95] = "", [94] = "", [100] = "" },
	[102] = { [96] = "", [95] = "", [101] = "", [171] = "" },
	[103] = { [2462] = "", [112] = "", [104] = "", [113] = "", [2461] = "", [2460] = "" },
	[104] = { [2462] = "", [103] = "", [2461] = "", [113] = "", [105] = "", [114] = "", [112] = "", [2463] = "" },
	[105] = { [2462] = "", [106] = "", [104] = "", [114] = "", [113] = "", [2463] = "", [2464] = "", [115] = "" },
	[106] = { [2465] = "", [114] = "", [2463] = "", [107] = "", [105] = "", [116] = "", [2464] = "", [115] = "" },
	[107] = { [2466] = "", [106] = "", [117] = "", [115] = "", [2465] = "", [116] = "", [2464] = "", [108] = "" },
	[108] = { [2467] = "", [2466] = "", [117] = "", [107] = "", [118] = "", [116] = "", [109] = "", [2465] = "" },
	[109] = { [2468] = "", [119] = "", [110] = "", [2467] = "", [118] = "", [2466] = "", [117] = "", [108] = "" },
	[110] = { [2468] = "", [119] = "", [2467] = "", [118] = "", [2989] = "", [109] = "" },
	[112] = { [122] = "", [104] = "", [113] = "", [121] = "", [103] = "" },
	[113] = { [121] = "", [112] = "", [104] = "", [114] = "", [123] = "", [105] = "", [122] = "", [103] = "" },
	[114] = { [122] = "", [106] = "", [104] = "", [113] = "", [123] = "", [124] = "", [105] = "", [115] = "" },
	[115] = { [125] = "", [106] = "", [123] = "", [114] = "", [124] = "", [116] = "", [107] = "", [105] = "" },
	[116] = { [125] = "", [106] = "", [117] = "", [107] = "", [124] = "", [108] = "", [126] = "", [115] = "" },
	[117] = { [125] = "", [126] = "", [127] = "", [107] = "", [118] = "", [116] = "", [109] = "", [108] = "" },
	[118] = { [126] = "", [119] = "", [117] = "", [110] = "", [128] = "", [127] = "", [109] = "", [108] = "" },
	[119] = { [127] = "", [110] = "", [118] = "", [128] = "", [109] = "" },
	[121] = { [112] = "", [131] = "", [113] = "", [130] = "", [122] = "" },
	[122] = { [123] = "", [112] = "", [132] = "", [113] = "", [121] = "", [114] = "", [130] = "", [131] = "" },
	[123] = { [131] = "", [122] = "", [132] = "", [113] = "", [124] = "", [114] = "", [133] = "", [115] = "" },
	[124] = { [125] = "", [134] = "", [132] = "", [114] = "", [133] = "", [116] = "", [123] = "", [115] = "" },
	[125] = { [133] = "", [126] = "", [117] = "", [134] = "", [124] = "", [116] = "", [135] = "", [115] = "" },
	[126] = { [125] = "", [135] = "", [117] = "", [134] = "", [118] = "", [116] = "", [136] = "", [127] = "" },
	[127] = { [135] = "", [126] = "", [136] = "", [119] = "", [118] = "", [128] = "", [137] = "", [117] = "" },
	[128] = { [136] = "", [119] = "", [127] = "", [118] = "", [137] = "" },
	[130] = { [139] = "", [122] = "", [45] = "", [131] = "", [121] = "", [44] = "", [140] = "" },
	[131] = { [139] = "", [122] = "", [132] = "", [123] = "", [121] = "", [141] = "", [130] = "", [140] = "" },
	[132] = { [133] = "", [122] = "", [124] = "", [131] = "", [123] = "", [142] = "", [141] = "", [140] = "" },
	[133] = { [125] = "", [134] = "", [132] = "", [142] = "", [123] = "", [143] = "", [141] = "", [124] = "" },
	[134] = { [125] = "", [135] = "", [142] = "", [143] = "", [133] = "", [144] = "", [126] = "", [124] = "" },
	[135] = { [125] = "", [126] = "", [136] = "", [134] = "", [143] = "", [144] = "", [127] = "" },
	[136] = { [135] = "", [126] = "", [127] = "", [128] = "", [144] = "", [137] = "" },
	[137] = { [127] = "", [128] = "", [136] = "" },
	[139] = { [131] = "", [45] = "", [44] = "", [130] = "", [140] = "" },
	[140] = { [139] = "", [44] = "", [132] = "", [131] = "", [45] = "", [46] = "", [130] = "", [141] = "" },
	[141] = { [45] = "", [47] = "", [132] = "", [131] = "", [133] = "", [46] = "", [142] = "", [140] = "" },
	[142] = { [132] = "", [134] = "", [133] = "", [54] = "", [143] = "", [47] = "", [46] = "", [141] = "", [48] = "" },
	[143] = { [54] = "", [135] = "", [48] = "", [134] = "", [133] = "", [144] = "", [47] = "", [142] = "" },
	[144] = { [48] = "", [135] = "", [136] = "", [134] = "", [54] = "", [143] = "" },
	[146] = { [147] = "", [2983] = "", [2987] = "" },
	[147] = { [290] = "", [295] = "", [146] = "", [2987] = "", [2983] = "", [300] = "" },
	[148] = { [2551] = "", [2553] = "", [2980] = "", [149] = "", [153] = "", [2552] = "", [154] = "" },
	[149] = { [2552] = "", [2968] = "", [2554] = "", [2553] = "", [148] = "", [153] = "", [154] = "" },
	[151] = { [152] = "", [2555] = "", [156] = "", [157] = "", [2546] = "" },
	[152] = { [3297] = "", [1224] = "", [2555] = "", [151] = "", [156] = "", [1213] = "", [157] = "", [2546] = "" },
	[153] = {
		[2552] = "",
		[2393] = "",
		[148] = "",
		[2551] = "",
		[158] = "",
		[2980] = "",
		[149] = "",
		[2553] = "",
		[159] = "",
		[154] = "",
	},
	[154] = { [155] = "", [158] = "", [2968] = "", [159] = "", [149] = "", [153] = "", [148] = "", [160] = "" },
	[155] = { [159] = "", [2968] = "", [156] = "", [161] = "", [160] = "", [154] = "" },
	[156] = { [155] = "", [162] = "", [152] = "", [151] = "", [161] = "", [157] = "", [160] = "" },
	[157] = {
		[1224] = "",
		[151] = "",
		[156] = "",
		[162] = "",
		[152] = "",
		[161] = "",
		[1246] = "",
		[2555] = "",
		[1235] = "",
	},
	[158] = { [159] = "", [2393] = "", [2980] = "", [2392] = "", [153] = "", [2394] = "", [154] = "" },
	[159] = { [155] = "", [158] = "", [2393] = "", [160] = "", [2394] = "", [153] = "", [2395] = "", [154] = "" },
	[160] = { [159] = "", [155] = "", [2396] = "", [2394] = "", [161] = "", [156] = "", [2395] = "", [154] = "" },
	[161] = {
		[155] = "",
		[2405] = "",
		[156] = "",
		[157] = "",
		[160] = "",
		[162] = "",
		[2396] = "",
		[2903] = "",
		[2395] = "",
	},
	[162] = { [2903] = "", [1257] = "", [2396] = "", [1246] = "", [161] = "", [156] = "", [157] = "", [1235] = "" },
	[163] = { [78] = "", [168] = "", [90] = "", [84] = "", [167] = "", [164] = "" },
	[164] = { [163] = "", [169] = "", [168] = "", [165] = "", [167] = "" },
	[165] = { [164] = "", [166] = "", [2904] = "", [168] = "", [169] = "" },
	[166] = {
		[334] = "",
		[169] = "",
		[340] = "",
		[339] = "",
		[335] = "",
		[2904] = "",
		[329] = "",
		[330] = "",
		[345] = "",
		[165] = "",
	},
	[167] = { [164] = "", [163] = "", [96] = "", [168] = "", [90] = "", [172] = "", [84] = "", [171] = "" },
	[168] = { [164] = "", [172] = "", [169] = "", [171] = "", [163] = "", [165] = "", [167] = "", [173] = "" },
	[169] = { [164] = "", [166] = "", [2904] = "", [168] = "", [172] = "", [165] = "", [174] = "", [173] = "" },
	[171] = { [102] = "", [172] = "", [168] = "", [90] = "", [167] = "", [96] = "" },
	[172] = { [169] = "", [168] = "", [173] = "", [167] = "", [171] = "" },
	[173] = { [172] = "", [169] = "", [168] = "", [174] = "" },
	[174] = {
		[169] = "",
		[350] = "",
		[344] = "",
		[173] = "",
		[339] = "",
		[349] = "",
		[335] = "",
		[345] = "",
		[340] = "",
	},
	[176] = { [177] = "", [135] = "", [146] = "", [180] = "", [181] = "" },
	[177] = {
		[147] = "",
		[290] = "",
		[178] = "",
		[146] = "",
		[176] = "",
		[182] = "",
		[137] = "",
		[181] = "",
		[180] = "",
	},
	[178] = { [147] = "", [310] = "", [295] = "", [300] = "", [177] = "", [305] = "", [181] = "", [182] = "" },
	[179] = { [48] = "", [54] = "", [183] = "", [180] = "", [184] = "" },
	[180] = { [177] = "", [179] = "", [176] = "", [183] = "", [185] = "", [181] = "", [184] = "" },
	[181] = { [177] = "", [184] = "", [178] = "", [182] = "", [185] = "", [176] = "", [180] = "", [186] = "" },
	[182] = { [177] = "", [310] = "", [178] = "", [315] = "", [185] = "", [305] = "", [181] = "", [186] = "" },
	[183] = { [179] = "", [188] = "", [54] = "", [66] = "", [60] = "", [180] = "", [184] = "" },
	[184] = { [179] = "", [188] = "", [183] = "", [185] = "", [181] = "", [180] = "", [189] = "" },
	[185] = { [190] = "", [182] = "", [188] = "", [186] = "", [189] = "", [180] = "", [181] = "", [184] = "" },
	[186] = { [315] = "", [310] = "", [182] = "", [189] = "", [190] = "", [185] = "", [181] = "", [320] = "" },
	[188] = { [185] = "", [193] = "", [183] = "", [189] = "", [192] = "", [184] = "" },
	[189] = { [193] = "", [194] = "", [188] = "", [186] = "", [185] = "", [190] = "", [192] = "", [184] = "" },
	[190] = { [185] = "", [194] = "", [193] = "", [320] = "", [189] = "", [325] = "", [315] = "", [186] = "" },
	[192] = { [189] = "", [188] = "", [197] = "", [193] = "", [196] = "" },
	[193] = { [198] = "", [194] = "", [188] = "", [196] = "", [189] = "", [190] = "", [192] = "", [197] = "" },
	[194] = { [198] = "", [320] = "", [193] = "", [190] = "", [189] = "", [330] = "", [197] = "", [325] = "" },
	[195] = { [72] = "", [163] = "", [90] = "", [196] = "", [164] = "", [168] = "", [165] = "", [167] = "", [78] = "" },
	[196] = {
		[163] = "",
		[195] = "",
		[90] = "",
		[164] = "",
		[169] = "",
		[197] = "",
		[168] = "",
		[167] = "",
		[165] = "",
		[192] = "",
		[193] = "",
	},
	[197] = {
		[198] = "",
		[166] = "",
		[193] = "",
		[196] = "",
		[164] = "",
		[2904] = "",
		[168] = "",
		[165] = "",
		[192] = "",
		[194] = "",
	},
	[198] = {
		[166] = "",
		[193] = "",
		[169] = "",
		[335] = "",
		[194] = "",
		[197] = "",
		[165] = "",
		[330] = "",
		[325] = "",
	},
	[199] = { [2728] = "", [200] = "", [207] = "", [208] = "" },
	[200] = { [209] = "", [201] = "", [208] = "", [199] = "", [207] = "" },
	[201] = { [202] = "", [210] = "", [200] = "", [208] = "", [209] = "" },
	[202] = { [209] = "", [210] = "", [201] = "", [211] = "", [203] = "" },
	[203] = { [202] = "", [210] = "", [204] = "", [211] = "", [212] = "" },
	[204] = { [203] = "", [213] = "", [205] = "", [212] = "", [211] = "" },
	[205] = { [214] = "", [204] = "", [212] = "", [206] = "", [213] = "" },
	[206] = { [214] = "", [213] = "", [205] = "" },
	[207] = { [215] = "", [200] = "", [2728] = "", [208] = "", [199] = "", [216] = "" },
	[208] = { [209] = "", [217] = "", [201] = "", [215] = "", [216] = "", [200] = "", [207] = "", [199] = "" },
	[209] = { [202] = "", [217] = "", [201] = "", [216] = "", [200] = "", [208] = "", [210] = "", [218] = "" },
	[210] = { [209] = "", [203] = "", [201] = "", [211] = "", [219] = "", [217] = "", [202] = "", [218] = "" },
	[211] = { [202] = "", [210] = "", [204] = "", [203] = "", [219] = "", [220] = "", [212] = "", [218] = "" },
	[212] = { [205] = "", [203] = "", [204] = "", [211] = "", [219] = "", [220] = "", [213] = "", [221] = "" },
	[213] = { [220] = "", [214] = "", [204] = "", [205] = "", [212] = "", [206] = "", [222] = "", [221] = "" },
	[214] = { [213] = "", [205] = "", [222] = "", [206] = "", [221] = "" },
	[215] = { [223] = "", [224] = "", [216] = "", [207] = "", [208] = "" },
	[216] = { [209] = "", [217] = "", [215] = "", [224] = "", [223] = "", [208] = "", [207] = "", [225] = "" },
	[217] = { [209] = "", [210] = "", [226] = "", [225] = "", [224] = "", [216] = "", [208] = "", [218] = "" },
	[218] = { [209] = "", [217] = "", [226] = "", [211] = "", [219] = "", [225] = "", [227] = "", [210] = "" },
	[219] = { [227] = "", [210] = "", [228] = "", [211] = "", [212] = "", [220] = "", [226] = "", [218] = "" },
	[220] = { [227] = "", [229] = "", [228] = "", [211] = "", [219] = "", [213] = "", [212] = "", [221] = "" },
	[221] = { [228] = "", [229] = "", [213] = "", [230] = "", [212] = "", [220] = "", [214] = "", [222] = "" },
	[222] = { [214] = "", [213] = "", [230] = "", [229] = "", [221] = "" },
	[223] = { [232] = "", [231] = "", [224] = "", [216] = "", [215] = "" },
	[224] = { [231] = "", [223] = "", [215] = "", [225] = "", [217] = "", [216] = "", [233] = "", [232] = "" },
	[225] = { [232] = "", [217] = "", [226] = "", [224] = "", [233] = "", [216] = "", [234] = "", [218] = "" },
	[226] = { [227] = "", [217] = "", [234] = "", [225] = "", [219] = "", [233] = "", [235] = "", [218] = "" },
	[227] = { [234] = "", [236] = "", [226] = "", [228] = "", [219] = "", [220] = "", [235] = "", [218] = "" },
	[228] = { [227] = "", [236] = "", [235] = "", [237] = "", [219] = "", [220] = "", [229] = "", [221] = "" },
	[229] = { [238] = "", [236] = "", [228] = "", [237] = "", [222] = "", [220] = "", [230] = "", [221] = "" },
	[230] = { [229] = "", [237] = "", [222] = "", [238] = "", [221] = "" },
	[231] = { [232] = "", [224] = "", [239] = "", [240] = "", [223] = "" },
	[232] = { [225] = "", [223] = "", [231] = "", [224] = "", [241] = "", [239] = "", [233] = "", [240] = "" },
	[233] = { [240] = "", [232] = "", [234] = "", [224] = "", [241] = "", [226] = "", [242] = "", [225] = "" },
	[234] = { [227] = "", [241] = "", [226] = "", [225] = "", [242] = "", [243] = "", [233] = "", [235] = "" },
	[235] = { [227] = "", [236] = "", [234] = "", [228] = "", [242] = "", [243] = "", [244] = "", [226] = "" },
	[236] = { [227] = "", [229] = "", [228] = "", [237] = "", [243] = "", [244] = "", [245] = "", [235] = "" },
	[237] = { [244] = "", [236] = "", [228] = "", [246] = "", [230] = "", [238] = "", [245] = "", [229] = "" },
	[238] = { [229] = "", [230] = "", [246] = "", [245] = "", [237] = "" },
	[239] = { [240] = "", [231] = "", [247] = "", [232] = "", [248] = "" },
	[240] = { [247] = "", [232] = "", [231] = "", [248] = "", [241] = "", [239] = "", [233] = "", [249] = "" },
	[241] = { [250] = "", [232] = "", [249] = "", [233] = "", [242] = "", [248] = "", [234] = "", [240] = "" },
	[242] = { [250] = "", [249] = "", [234] = "", [233] = "", [241] = "", [243] = "", [251] = "", [235] = "" },
	[243] = { [250] = "", [236] = "", [234] = "", [252] = "", [242] = "", [244] = "", [251] = "", [235] = "" },
	[244] = { [251] = "", [236] = "", [253] = "", [237] = "", [252] = "", [243] = "", [245] = "", [235] = "" },
	[245] = { [252] = "", [236] = "", [253] = "", [237] = "", [238] = "", [244] = "", [254] = "", [246] = "" },
	[246] = { [253] = "", [237] = "", [238] = "", [245] = "", [254] = "" },
	[247] = { [240] = "", [248] = "", [239] = "", [256] = "", [255] = "" },
	[248] = { [255] = "", [240] = "", [249] = "", [247] = "", [241] = "", [239] = "", [257] = "", [256] = "" },
	[249] = { [250] = "", [240] = "", [256] = "", [248] = "", [241] = "", [242] = "", [257] = "", [258] = "" },
	[250] = { [259] = "", [242] = "", [249] = "", [257] = "", [241] = "", [243] = "", [251] = "", [258] = "" },
	[251] = { [250] = "", [258] = "", [244] = "", [259] = "", [242] = "", [243] = "", [252] = "", [260] = "" },
	[252] = { [259] = "", [245] = "", [253] = "", [261] = "", [244] = "", [243] = "", [251] = "", [260] = "" },
	[253] = { [260] = "", [254] = "", [252] = "", [246] = "", [262] = "", [244] = "", [245] = "", [261] = "" },
	[254] = { [253] = "", [246] = "", [262] = "", [245] = "", [261] = "" },
	[255] = { [263] = "", [247] = "", [2727] = "", [248] = "", [264] = "", [256] = "" },
	[256] = {
		[249] = "",
		[248] = "",
		[264] = "",
		[265] = "",
		[2727] = "",
		[257] = "",
		[263] = "",
		[247] = "",
		[255] = "",
	},
	[257] = { [250] = "", [265] = "", [249] = "", [248] = "", [264] = "", [258] = "", [266] = "", [256] = "" },
	[258] = { [250] = "", [265] = "", [249] = "", [257] = "", [267] = "", [251] = "", [266] = "", [259] = "" },
	[259] = { [250] = "", [266] = "", [252] = "", [260] = "", [267] = "", [268] = "", [251] = "", [258] = "" },
	[260] = { [259] = "", [252] = "", [253] = "", [269] = "", [267] = "", [268] = "", [251] = "", [261] = "" },
	[261] = { [268] = "", [254] = "", [253] = "", [270] = "", [262] = "", [252] = "", [269] = "", [260] = "" },
	[262] = { [253] = "", [269] = "", [270] = "", [254] = "", [261] = "" },
	[263] = { [271] = "", [2727] = "", [256] = "", [272] = "", [264] = "", [255] = "" },
	[264] = {
		[263] = "",
		[271] = "",
		[265] = "",
		[2727] = "",
		[257] = "",
		[273] = "",
		[272] = "",
		[256] = "",
		[255] = "",
	},
	[265] = { [272] = "", [274] = "", [258] = "", [257] = "", [266] = "", [273] = "", [264] = "", [256] = "" },
	[266] = { [259] = "", [265] = "", [273] = "", [257] = "", [267] = "", [275] = "", [274] = "", [258] = "" },
	[267] = { [259] = "", [274] = "", [260] = "", [268] = "", [276] = "", [275] = "", [266] = "", [258] = "" },
	[268] = { [259] = "", [276] = "", [261] = "", [277] = "", [267] = "", [275] = "", [269] = "", [260] = "" },
	[269] = { [276] = "", [261] = "", [278] = "", [270] = "", [262] = "", [268] = "", [277] = "", [260] = "" },
	[270] = { [277] = "", [262] = "", [278] = "", [269] = "", [261] = "" },
	[271] = { [264] = "", [263] = "", [272] = "" },
	[272] = { [271] = "", [265] = "", [263] = "", [264] = "", [273] = "" },
	[273] = { [265] = "", [266] = "", [274] = "", [264] = "", [272] = "" },
	[274] = { [265] = "", [267] = "", [275] = "", [266] = "", [273] = "" },
	[275] = { [274] = "", [276] = "", [268] = "", [266] = "", [267] = "" },
	[276] = { [269] = "", [267] = "", [275] = "", [277] = "", [268] = "" },
	[277] = { [270] = "", [276] = "", [268] = "", [278] = "", [269] = "" },
	[278] = { [270] = "", [269] = "", [277] = "" },
	[279] = { [285] = "", [280] = "", [284] = "" },
	[280] = { [285] = "", [281] = "", [286] = "", [279] = "", [284] = "" },
	[281] = { [285] = "", [287] = "", [286] = "", [282] = "", [280] = "" },
	[282] = { [283] = "", [281] = "", [286] = "", [288] = "", [287] = "" },
	[283] = { [288] = "", [287] = "", [2363] = "", [282] = "", [2361] = "" },
	[284] = { [290] = "", [285] = "", [279] = "", [289] = "", [280] = "" },
	[285] = { [291] = "", [290] = "", [279] = "", [281] = "", [286] = "", [289] = "", [280] = "", [284] = "" },
	[286] = { [290] = "", [285] = "", [281] = "", [292] = "", [282] = "", [287] = "", [280] = "", [291] = "" },
	[287] = { [293] = "", [288] = "", [281] = "", [292] = "", [286] = "", [283] = "", [282] = "", [291] = "" },
	[288] = { [2854] = "", [283] = "", [287] = "", [292] = "", [2361] = "", [2363] = "", [293] = "", [282] = "" },
	[289] = { [290] = "", [295] = "", [294] = "", [285] = "", [284] = "" },
	[290] = { [294] = "", [285] = "", [295] = "", [296] = "", [286] = "", [289] = "", [291] = "", [284] = "" },
	[291] = { [295] = "", [290] = "", [287] = "", [292] = "", [286] = "", [297] = "", [285] = "", [296] = "" },
	[292] = { [296] = "", [297] = "", [287] = "", [288] = "", [286] = "", [298] = "", [293] = "", [291] = "" },
	[293] = { [288] = "", [287] = "", [292] = "", [2854] = "", [2363] = "", [297] = "", [298] = "" },
	[294] = { [290] = "", [295] = "", [299] = "", [289] = "", [300] = "" },
	[295] = { [299] = "", [290] = "", [289] = "", [300] = "", [296] = "", [294] = "", [301] = "", [291] = "" },
	[296] = { [300] = "", [290] = "", [295] = "", [292] = "", [302] = "", [297] = "", [301] = "", [291] = "" },
	[297] = { [301] = "", [296] = "", [298] = "", [292] = "", [302] = "", [303] = "", [293] = "", [291] = "" },
	[298] = { [297] = "", [2854] = "", [292] = "", [302] = "", [293] = "", [303] = "" },
	[299] = { [304] = "", [295] = "", [300] = "", [294] = "", [305] = "" },
	[300] = { [304] = "", [296] = "", [295] = "", [299] = "", [306] = "", [294] = "", [301] = "", [305] = "" },
	[301] = { [307] = "", [296] = "", [295] = "", [300] = "", [297] = "", [305] = "", [306] = "", [302] = "" },
	[302] = { [307] = "", [297] = "", [298] = "", [306] = "", [308] = "", [296] = "", [301] = "", [303] = "" },
	[303] = { [307] = "", [297] = "", [298] = "", [308] = "", [302] = "" },
	[304] = { [309] = "", [299] = "", [305] = "", [300] = "", [310] = "" },
	[305] = { [309] = "", [304] = "", [306] = "", [299] = "", [311] = "", [310] = "", [301] = "", [300] = "" },
	[306] = { [307] = "", [310] = "", [312] = "", [300] = "", [311] = "", [305] = "", [301] = "", [302] = "" },
	[307] = { [313] = "", [303] = "", [306] = "", [312] = "", [311] = "", [308] = "", [301] = "", [302] = "" },
	[308] = { [307] = "", [312] = "", [303] = "", [313] = "", [302] = "" },
	[309] = { [310] = "", [314] = "", [305] = "", [315] = "", [304] = "" },
	[310] = { [316] = "", [304] = "", [306] = "", [314] = "", [311] = "", [305] = "", [315] = "", [309] = "" },
	[311] = { [316] = "", [310] = "", [306] = "", [312] = "", [315] = "", [305] = "", [317] = "", [307] = "" },
	[312] = { [307] = "", [316] = "", [306] = "", [308] = "", [311] = "", [313] = "", [317] = "", [318] = "" },
	[313] = { [307] = "", [312] = "", [317] = "", [308] = "", [318] = "" },
	[314] = { [309] = "", [319] = "", [310] = "", [315] = "", [320] = "" },
	[315] = { [316] = "", [309] = "", [314] = "", [319] = "", [311] = "", [321] = "", [310] = "", [320] = "" },
	[316] = { [310] = "", [321] = "", [317] = "", [312] = "", [311] = "", [322] = "", [315] = "", [320] = "" },
	[317] = { [316] = "", [321] = "", [323] = "", [312] = "", [311] = "", [322] = "", [313] = "", [318] = "" },
	[318] = { [323] = "", [312] = "", [322] = "", [313] = "", [317] = "" },
	[319] = { [314] = "", [324] = "", [325] = "", [315] = "", [320] = "" },
	[320] = { [316] = "", [321] = "", [319] = "", [324] = "", [326] = "", [314] = "", [315] = "", [325] = "" },
	[321] = { [316] = "", [325] = "", [317] = "", [327] = "", [326] = "", [322] = "", [315] = "", [320] = "" },
	[322] = { [316] = "", [321] = "", [323] = "", [328] = "", [326] = "", [318] = "", [317] = "", [327] = "" },
	[323] = { [328] = "", [327] = "", [322] = "", [317] = "", [318] = "" },
	[324] = { [319] = "", [329] = "", [330] = "", [320] = "", [325] = "" },
	[325] = { [331] = "", [321] = "", [319] = "", [324] = "", [329] = "", [330] = "", [326] = "", [320] = "" },
	[326] = { [330] = "", [321] = "", [331] = "", [322] = "", [327] = "", [332] = "", [325] = "", [320] = "" },
	[327] = { [331] = "", [321] = "", [333] = "", [328] = "", [323] = "", [322] = "", [326] = "", [332] = "" },
	[328] = { [323] = "", [332] = "", [322] = "", [333] = "", [327] = "" },
	[329] = { [334] = "", [335] = "", [324] = "", [330] = "", [325] = "" },
	[330] = { [334] = "", [331] = "", [335] = "", [324] = "", [329] = "", [336] = "", [326] = "", [325] = "" },
	[331] = { [332] = "", [327] = "", [335] = "", [336] = "", [337] = "", [330] = "", [326] = "", [325] = "" },
	[332] = { [336] = "", [338] = "", [331] = "", [328] = "", [337] = "", [333] = "", [326] = "", [327] = "" },
	[333] = { [328] = "", [337] = "", [332] = "", [338] = "", [327] = "" },
	[334] = { [339] = "", [335] = "", [329] = "", [330] = "", [340] = "" },
	[335] = { [334] = "", [341] = "", [331] = "", [336] = "", [329] = "", [330] = "", [339] = "", [340] = "" },
	[336] = { [331] = "", [341] = "", [335] = "", [342] = "", [337] = "", [330] = "", [332] = "", [340] = "" },
	[337] = { [333] = "", [341] = "", [331] = "", [336] = "", [343] = "", [332] = "", [338] = "", [342] = "" },
	[338] = { [333] = "", [343] = "", [337] = "", [332] = "", [342] = "" },
	[339] = { [334] = "", [345] = "", [344] = "", [335] = "", [340] = "" },
	[340] = { [339] = "", [341] = "", [335] = "", [336] = "", [346] = "", [344] = "", [334] = "", [345] = "" },
	[341] = { [346] = "", [345] = "", [335] = "", [336] = "", [337] = "", [347] = "", [342] = "", [340] = "" },
	[342] = { [346] = "", [341] = "", [343] = "", [336] = "", [337] = "", [348] = "", [338] = "", [347] = "" },
	[343] = { [342] = "", [348] = "", [337] = "", [338] = "", [347] = "" },
	[344] = { [339] = "", [349] = "", [345] = "", [350] = "", [340] = "" },
	[345] = { [339] = "", [341] = "", [349] = "", [350] = "", [351] = "", [344] = "", [346] = "", [340] = "" },
	[346] = { [351] = "", [341] = "", [345] = "", [342] = "", [350] = "", [352] = "", [347] = "", [340] = "" },
	[347] = { [352] = "", [341] = "", [351] = "", [342] = "", [348] = "", [343] = "", [353] = "", [346] = "" },
	[348] = { [352] = "", [353] = "", [342] = "", [343] = "", [347] = "" },
	[349] = { [354] = "", [350] = "", [344] = "", [345] = "", [355] = "" },
	[350] = { [351] = "", [349] = "", [345] = "", [355] = "", [354] = "", [344] = "", [356] = "", [346] = "" },
	[351] = { [346] = "", [357] = "", [345] = "", [350] = "", [355] = "", [352] = "", [356] = "", [347] = "" },
	[352] = { [351] = "", [357] = "", [346] = "", [353] = "", [348] = "", [358] = "", [356] = "", [347] = "" },
	[353] = { [352] = "", [357] = "", [348] = "", [358] = "", [347] = "" },
	[354] = { [360] = "", [349] = "", [355] = "", [350] = "", [359] = "" },
	[355] = { [360] = "", [349] = "", [354] = "", [350] = "", [359] = "", [351] = "", [356] = "", [361] = "" },
	[356] = { [351] = "", [361] = "", [360] = "", [350] = "", [362] = "", [352] = "", [357] = "", [355] = "" },
	[357] = { [351] = "", [353] = "", [361] = "", [363] = "", [362] = "", [358] = "", [356] = "", [352] = "" },
	[358] = { [352] = "", [357] = "", [2727] = "KingBeetle", [362] = "", [363] = "", [353] = "" },
	[359] = { [360] = "", [354] = "", [355] = "" },
	[360] = { [359] = "", [361] = "", [354] = "", [355] = "", [356] = "", [2880] = "" },
	[361] = { [360] = "", [357] = "", [355] = "", [362] = "", [2880] = "", [356] = "", [2879] = "" },
	[362] = { [2880] = "", [361] = "", [357] = "", [363] = "", [358] = "", [356] = "", [2879] = "" },
	[363] = { [362] = "", [357] = "", [358] = "", [2879] = "" },
	[364] = { [368] = "", [369] = "", [365] = "", [2881] = "" },
	[365] = { [369] = "", [2882] = "", [2881] = "", [370] = "", [364] = "", [368] = "", [366] = "" },
	[366] = { [371] = "", [367] = "", [365] = "", [2881] = "", [370] = "", [2882] = "", [369] = "" },
	[367] = { [371] = "", [370] = "", [2883] = "", [366] = "" },
	[368] = { [372] = "", [369] = "", [373] = "", [364] = "", [365] = "" },
	[369] = { [374] = "", [372] = "", [365] = "", [373] = "", [370] = "", [364] = "", [368] = "", [366] = "" },
	[370] = { [374] = "", [369] = "", [365] = "", [373] = "", [375] = "", [367] = "", [371] = "", [366] = "" },
	[371] = { [374] = "", [367] = "", [2883] = "", [375] = "", [370] = "", [2884] = "", [366] = "" },
	[372] = { [369] = "", [373] = "", [377] = "", [376] = "", [368] = "" },
	[373] = {
		[374] = "",
		[377] = "",
		[370] = "",
		[372] = "",
		[369] = "",
		[2885] = "",
		[376] = "",
		[368] = "",
		[378] = "",
	},
	[374] = { [371] = "", [369] = "", [373] = "", [377] = "", [375] = "", [370] = "", [379] = "", [378] = "" },
	[375] = { [374] = "", [2885] = "", [2884] = "", [379] = "", [370] = "", [371] = "", [378] = "" },
	[376] = { [372] = "", [381] = "", [377] = "", [380] = "", [373] = "" },
	[377] = { [372] = "", [380] = "", [381] = "", [382] = "", [374] = "", [376] = "", [373] = "", [378] = "" },
	[378] = { [374] = "", [381] = "", [373] = "", [382] = "", [377] = "", [375] = "", [383] = "", [379] = "" },
	[379] = { [374] = "", [383] = "", [382] = "", [375] = "", [2885] = "", [378] = "" },
	[380] = { [385] = "", [381] = "", [377] = "", [384] = "", [376] = "", [2887] = "" },
	[381] = { [385] = "", [384] = "", [376] = "", [382] = "", [377] = "", [380] = "", [386] = "", [378] = "" },
	[382] = { [385] = "", [379] = "", [381] = "", [386] = "", [377] = "", [383] = "", [378] = "" },
	[383] = { [382] = "", [379] = "", [378] = "" },
	[384] = { [385] = "", [381] = "", [2886] = "", [380] = "", [2887] = "" },
	[385] = { [381] = "", [386] = "", [380] = "", [382] = "", [384] = "" },
	[386] = { [385] = "", [381] = "", [382] = "", [387] = "" },
	[387] = { [386] = "" },
	[388] = { [392] = "", [391] = "", [389] = "" },
	[389] = { [392] = "", [393] = "", [388] = "", [391] = "", [390] = "" },
	[390] = { [2892] = "", [392] = "", [2896] = "", [2895] = "Jump1", [2894] = "", [393] = "", [389] = "" },
	[391] = { [394] = "", [392] = "", [395] = "", [388] = "", [389] = "" },
	[392] = { [394] = "", [390] = "", [396] = "", [393] = "", [395] = "", [388] = "", [391] = "", [389] = "" },
	[393] = { [2895] = "Jump1", [392] = "", [395] = "", [396] = "", [390] = "", [389] = "" },
	[394] = { [392] = "", [398] = "", [395] = "", [397] = "", [391] = "" },
	[395] = { [394] = "", [392] = "", [398] = "", [397] = "", [399] = "", [396] = "", [391] = "", [393] = "" },
	[396] = { [2895] = "Jump1", [392] = "", [398] = "", [395] = "", [399] = "", [393] = "" },
	[397] = { [394] = "", [398] = "", [395] = "" },
	[398] = { [394] = "", [395] = "", [399] = "", [396] = "", [397] = "" },
	[399] = { [395] = "", [396] = "", [398] = "" },
	[400] = { [1485] = "", [401] = "", [412] = "", [413] = "", [1488] = "", [1484] = "" },
	[401] = { [1485] = "", [412] = "", [413] = "", [414] = "", [400] = "", [402] = "" },
	[402] = { [403] = "", [401] = "", [413] = "", [414] = "", [415] = "" },
	[403] = { [402] = "", [404] = "", [416] = "", [414] = "", [415] = "" },
	[404] = { [405] = "", [417] = "", [416] = "", [403] = "", [415] = "" },
	[405] = { [417] = "", [418] = "", [406] = "", [416] = "", [404] = "" },
	[406] = { [419] = "", [417] = "", [418] = "", [405] = "", [407] = "" },
	[407] = { [420] = "", [1587] = "", [418] = "", [406] = "", [408] = "", [419] = "" },
	[408] = { [419] = "", [1587] = "", [407] = "", [420] = "", [1588] = "", [409] = "", [421] = "" },
	[409] = { [422] = "", [1587] = "", [421] = "", [1588] = "", [1589] = "", [420] = "", [408] = "", [410] = "" },
	[410] = {
		[1556] = "",
		[409] = "",
		[1589] = "",
		[411] = "",
		[422] = "",
		[1588] = "",
		[421] = "",
		[423] = "",
		[1586] = "",
	},
	[411] = { [1556] = "", [410] = "", [3195] = "", [1589] = "", [423] = "", [1557] = "", [422] = "" },
	[412] = { [1485] = "", [401] = "", [425] = "", [413] = "", [1488] = "", [1491] = "", [400] = "", [424] = "" },
	[413] = { [425] = "", [401] = "", [412] = "", [402] = "", [426] = "", [414] = "", [400] = "", [424] = "" },
	[414] = { [403] = "", [401] = "", [425] = "", [402] = "", [413] = "", [427] = "", [426] = "", [415] = "" },
	[415] = { [403] = "", [426] = "", [416] = "", [402] = "", [428] = "", [427] = "", [414] = "", [404] = "" },
	[416] = { [403] = "", [417] = "", [429] = "", [405] = "", [428] = "", [427] = "", [415] = "", [404] = "" },
	[417] = { [405] = "", [428] = "", [429] = "", [418] = "", [406] = "", [416] = "", [430] = "", [404] = "" },
	[418] = { [405] = "", [417] = "", [429] = "", [419] = "", [406] = "", [431] = "", [430] = "", [407] = "" },
	[419] = { [420] = "", [430] = "", [408] = "", [418] = "", [406] = "", [432] = "", [431] = "", [407] = "" },
	[420] = { [419] = "", [409] = "", [421] = "", [431] = "", [432] = "", [433] = "", [408] = "", [407] = "" },
	[421] = { [420] = "", [409] = "", [410] = "", [432] = "", [433] = "", [434] = "", [408] = "", [422] = "" },
	[422] = { [411] = "", [409] = "", [421] = "", [435] = "", [433] = "", [434] = "", [423] = "", [410] = "" },
	[423] = {
		[1556] = "",
		[3202] = "",
		[435] = "",
		[3195] = "",
		[434] = "",
		[422] = "",
		[410] = "",
		[3196] = "",
		[411] = "",
	},
	[424] = { [436] = "", [1491] = "", [425] = "", [413] = "", [1488] = "", [1494] = "", [437] = "", [412] = "" },
	[425] = { [438] = "", [436] = "", [412] = "", [413] = "", [414] = "", [437] = "", [426] = "", [424] = "" },
	[426] = { [438] = "", [437] = "", [425] = "", [413] = "", [439] = "", [427] = "", [414] = "", [415] = "" },
	[427] = { [439] = "", [438] = "", [416] = "", [426] = "", [428] = "", [440] = "", [414] = "", [415] = "" },
	[428] = { [439] = "", [417] = "", [441] = "", [429] = "", [440] = "", [427] = "", [416] = "", [415] = "" },
	[429] = { [440] = "", [417] = "", [442] = "", [418] = "", [428] = "", [416] = "", [430] = "", [441] = "" },
	[430] = { [419] = "", [417] = "", [441] = "", [418] = "", [443] = "", [442] = "", [431] = "", [429] = "" },
	[431] = { [419] = "", [444] = "", [420] = "", [418] = "", [432] = "", [442] = "", [430] = "", [443] = "" },
	[432] = { [419] = "", [444] = "", [421] = "", [443] = "", [433] = "", [420] = "", [431] = "", [445] = "" },
	[433] = { [420] = "", [444] = "", [421] = "", [422] = "", [432] = "", [434] = "", [446] = "", [445] = "" },
	[434] = { [422] = "", [445] = "", [421] = "", [435] = "", [433] = "", [423] = "", [447] = "", [446] = "" },
	[435] = { [422] = "", [3202] = "", [423] = "", [434] = "", [447] = "", [446] = "" },
	[436] = { [448] = "", [449] = "", [437] = "", [1494] = "", [1491] = "", [425] = "", [1497] = "", [424] = "" },
	[437] = { [436] = "", [449] = "", [425] = "", [448] = "", [438] = "", [450] = "", [426] = "", [424] = "" },
	[438] = { [439] = "", [449] = "", [425] = "", [427] = "", [451] = "", [450] = "", [426] = "", [437] = "" },
	[439] = { [438] = "", [450] = "", [440] = "", [452] = "", [428] = "", [451] = "", [426] = "", [427] = "" },
	[440] = { [439] = "", [451] = "", [429] = "", [453] = "", [428] = "", [452] = "", [427] = "", [441] = "" },
	[441] = { [452] = "", [428] = "", [454] = "", [442] = "", [453] = "", [440] = "", [430] = "", [429] = "" },
	[442] = { [453] = "", [431] = "", [441] = "", [443] = "", [454] = "", [455] = "", [430] = "", [429] = "" },
	[443] = { [454] = "", [444] = "", [456] = "", [455] = "", [432] = "", [442] = "", [430] = "", [431] = "" },
	[444] = { [445] = "", [433] = "", [456] = "", [457] = "", [432] = "", [455] = "", [431] = "", [443] = "" },
	[445] = { [434] = "", [444] = "", [456] = "", [457] = "", [432] = "", [458] = "", [433] = "", [446] = "" },
	[446] = { [457] = "", [434] = "", [459] = "", [435] = "", [433] = "", [458] = "", [447] = "", [445] = "" },
	[447] = { [3201] = "", [459] = "", [435] = "", [434] = "", [458] = "", [446] = "" },
	[448] = { [436] = "", [449] = "", [461] = "", [1500] = "", [437] = "", [1494] = "", [1497] = "", [460] = "" },
	[449] = { [436] = "", [460] = "", [437] = "", [438] = "", [462] = "", [450] = "", [461] = "", [448] = "" },
	[450] = { [438] = "", [449] = "", [462] = "", [461] = "", [463] = "", [451] = "", [439] = "", [437] = "" },
	[451] = { [438] = "", [464] = "", [462] = "", [440] = "", [463] = "", [450] = "", [452] = "", [439] = "" },
	[452] = { [439] = "", [464] = "", [463] = "", [440] = "", [453] = "", [451] = "", [465] = "", [441] = "" },
	[453] = { [465] = "", [464] = "", [442] = "", [466] = "", [454] = "", [452] = "", [440] = "", [441] = "" },
	[454] = { [465] = "", [443] = "", [467] = "", [455] = "", [466] = "", [442] = "", [453] = "", [441] = "" },
	[455] = { [466] = "", [444] = "", [456] = "", [468] = "", [467] = "", [442] = "", [454] = "", [443] = "" },
	[456] = { [445] = "", [444] = "", [468] = "", [457] = "", [467] = "", [455] = "", [469] = "", [443] = "" },
	[457] = { [468] = "", [444] = "", [456] = "", [469] = "", [470] = "", [458] = "", [446] = "", [445] = "" },
	[458] = { [469] = "", [446] = "", [459] = "", [457] = "", [470] = "", [471] = "", [447] = "", [445] = "" },
	[459] = { [3201] = "", [3203] = "", [470] = "", [471] = "", [458] = "", [447] = "", [446] = "" },
	[460] = { [1500] = "", [449] = "", [472] = "", [461] = "", [1497] = "", [1503] = "", [473] = "", [448] = "" },
	[461] = { [460] = "", [449] = "", [462] = "", [472] = "", [474] = "", [450] = "", [473] = "", [448] = "" },
	[462] = { [474] = "", [449] = "", [461] = "", [451] = "", [463] = "", [450] = "", [473] = "", [475] = "" },
	[463] = { [474] = "", [464] = "", [462] = "", [452] = "", [475] = "", [451] = "", [476] = "", [450] = "" },
	[464] = { [465] = "", [476] = "", [475] = "", [453] = "", [463] = "", [452] = "", [477] = "", [451] = "" },
	[465] = { [476] = "", [464] = "", [454] = "", [478] = "", [453] = "", [477] = "", [466] = "", [452] = "" },
	[466] = { [465] = "", [479] = "", [477] = "", [455] = "", [453] = "", [478] = "", [467] = "", [454] = "" },
	[467] = { [478] = "", [479] = "", [468] = "", [456] = "", [466] = "", [455] = "", [480] = "", [454] = "" },
	[468] = { [457] = "", [479] = "", [456] = "", [469] = "", [480] = "", [455] = "", [467] = "", [481] = "" },
	[469] = { [480] = "", [458] = "", [456] = "", [457] = "", [470] = "", [482] = "", [468] = "", [481] = "" },
	[470] = { [469] = "", [459] = "", [483] = "", [457] = "", [471] = "", [458] = "", [482] = "", [481] = "" },
	[471] = { [3142] = "", [483] = "", [459] = "", [470] = "", [458] = "", [482] = "", [3203] = "" },
	[472] = { [460] = "", [461] = "", [484] = "", [1506] = "", [1500] = "", [1503] = "", [473] = "", [485] = "" },
	[473] = { [460] = "", [486] = "", [472] = "", [484] = "", [462] = "", [474] = "", [485] = "", [461] = "" },
	[474] = { [485] = "", [486] = "", [461] = "", [463] = "", [475] = "", [487] = "", [473] = "", [462] = "" },
	[475] = { [474] = "", [476] = "", [462] = "", [486] = "", [463] = "", [488] = "", [464] = "", [487] = "" },
	[476] = { [465] = "", [464] = "", [489] = "", [487] = "", [475] = "", [488] = "", [477] = "", [463] = "" },
	[477] = { [465] = "", [476] = "", [489] = "", [488] = "", [466] = "", [478] = "", [490] = "", [464] = "" },
	[478] = { [465] = "", [479] = "", [489] = "", [467] = "", [466] = "", [477] = "", [490] = "", [491] = "" },
	[479] = { [467] = "", [492] = "", [468] = "", [480] = "", [466] = "", [478] = "", [490] = "", [491] = "" },
	[480] = { [491] = "", [492] = "", [468] = "", [469] = "", [467] = "", [479] = "", [493] = "", [481] = "" },
	[481] = { [470] = "", [492] = "", [468] = "", [469] = "", [480] = "", [482] = "", [493] = "", [494] = "" },
	[482] = { [494] = "", [471] = "", [483] = "", [469] = "", [470] = "", [495] = "", [493] = "", [481] = "" },
	[483] = { [3142] = "", [494] = "", [470] = "", [482] = "", [471] = "", [495] = "" },
	[484] = { [1509] = "", [497] = "", [472] = "", [1506] = "", [473] = "", [1503] = "", [485] = "", [496] = "" },
	[485] = { [474] = "", [497] = "", [472] = "", [484] = "", [498] = "", [486] = "", [473] = "", [496] = "" },
	[486] = { [474] = "", [497] = "", [487] = "", [499] = "", [475] = "", [498] = "", [485] = "", [473] = "" },
	[487] = { [474] = "", [486] = "", [499] = "", [476] = "", [475] = "", [488] = "", [498] = "", [500] = "" },
	[488] = { [501] = "", [476] = "", [500] = "", [499] = "", [475] = "", [477] = "", [489] = "", [487] = "" },
	[489] = { [501] = "", [476] = "", [500] = "", [502] = "", [478] = "", [477] = "", [490] = "", [488] = "" },
	[490] = { [503] = "", [479] = "", [489] = "", [502] = "", [501] = "", [477] = "", [478] = "", [491] = "" },
	[491] = { [503] = "", [479] = "", [504] = "", [502] = "", [480] = "", [478] = "", [490] = "", [492] = "" },
	[492] = { [504] = "", [479] = "", [505] = "", [503] = "", [480] = "", [481] = "", [493] = "", [491] = "" },
	[493] = { [506] = "", [492] = "", [505] = "", [494] = "", [480] = "", [482] = "", [504] = "", [481] = "" },
	[494] = { [506] = "", [505] = "", [507] = "", [483] = "", [495] = "", [482] = "", [493] = "", [481] = "" },
	[495] = { [506] = "", [483] = "", [494] = "", [482] = "", [3142] = "", [507] = "" },
	[496] = { [509] = "", [497] = "", [484] = "", [1506] = "", [1512] = "", [1509] = "", [485] = "" },
	[497] = { [509] = "", [486] = "", [484] = "", [498] = "", [510] = "", [485] = "", [496] = "" },
	[498] = { [509] = "", [497] = "", [499] = "", [511] = "", [487] = "", [510] = "", [485] = "", [486] = "" },
	[499] = { [512] = "", [486] = "", [487] = "", [511] = "", [510] = "", [488] = "", [498] = "", [500] = "" },
	[500] = { [512] = "", [489] = "", [499] = "", [511] = "", [488] = "", [501] = "", [487] = "" },
	[501] = { [512] = "", [514] = "", [500] = "", [502] = "", [488] = "", [490] = "", [489] = "" },
	[502] = { [501] = "", [515] = "", [489] = "", [514] = "", [503] = "", [490] = "", [491] = "" },
	[503] = { [504] = "", [515] = "", [514] = "", [502] = "", [492] = "", [516] = "", [490] = "", [491] = "" },
	[504] = { [503] = "", [492] = "", [505] = "", [516] = "", [517] = "", [493] = "", [491] = "" },
	[505] = { [504] = "", [517] = "", [516] = "", [518] = "", [494] = "", [506] = "", [493] = "", [492] = "" },
	[506] = { [517] = "", [519] = "", [505] = "", [494] = "", [518] = "", [507] = "", [493] = "", [495] = "" },
	[507] = { [506] = "", [519] = "", [494] = "", [518] = "", [495] = "" },
	[509] = { [497] = "", [520] = "", [522] = "", [521] = "", [510] = "", [498] = "", [496] = "" },
	[510] = { [509] = "", [522] = "", [499] = "", [511] = "", [523] = "", [521] = "", [498] = "", [497] = "" },
	[511] = { [512] = "", [522] = "", [499] = "", [500] = "", [523] = "", [510] = "", [498] = "", [524] = "" },
	[512] = { [501] = "", [523] = "", [500] = "", [511] = "", [524] = "", [499] = "" },
	[514] = { [501] = "", [515] = "", [525] = "", [502] = "", [527] = "", [503] = "", [526] = "" },
	[515] = { [503] = "", [514] = "", [502] = "", [526] = "", [527] = "" },
	[516] = { [503] = "", [505] = "", [517] = "", [529] = "", [527] = "", [528] = "", [504] = "" },
	[517] = { [504] = "", [529] = "", [505] = "", [516] = "", [530] = "", [506] = "", [528] = "", [518] = "" },
	[518] = { [506] = "", [517] = "", [505] = "", [530] = "", [529] = "", [507] = "", [519] = "", [531] = "" },
	[519] = { [506] = "", [507] = "", [518] = "", [3275] = "", [530] = "", [531] = "" },
	[520] = { [533] = "", [521] = "", [532] = "", [1512] = "", [1514] = "", [1515] = "", [509] = "" },
	[521] = { [533] = "", [522] = "", [520] = "", [532] = "", [534] = "", [510] = "", [509] = "" },
	[522] = { [509] = "", [521] = "", [533] = "", [511] = "", [523] = "", [510] = "", [535] = "", [534] = "" },
	[523] = { [536] = "", [522] = "", [534] = "", [511] = "", [535] = "", [510] = "", [524] = "", [512] = "" },
	[524] = { [536] = "", [535] = "", [511] = "", [523] = "", [525] = "", [537] = "", [512] = "" },
	[525] = { [536] = "", [514] = "", [526] = "", [538] = "", [524] = "", [537] = "" },
	[526] = { [527] = "", [515] = "", [514] = "", [539] = "", [525] = "", [538] = "", [537] = "" },
	[527] = { [516] = "", [515] = "", [539] = "", [540] = "", [526] = "", [538] = "", [528] = "", [514] = "" },
	[528] = { [517] = "", [539] = "", [516] = "", [541] = "", [527] = "", [529] = "", [540] = "" },
	[529] = { [540] = "", [517] = "", [518] = "", [516] = "", [541] = "", [542] = "", [528] = "", [530] = "" },
	[530] = { [543] = "", [529] = "", [519] = "", [518] = "", [541] = "", [517] = "", [542] = "", [531] = "" },
	[531] = { [519] = "", [3275] = "", [518] = "", [3299] = "", [542] = "", [543] = "", [530] = "" },
	[532] = { [533] = "", [521] = "", [544] = "", [545] = "", [1515] = "", [520] = "" },
	[533] = { [544] = "", [521] = "", [520] = "", [545] = "", [522] = "", [546] = "", [534] = "", [532] = "" },
	[534] = { [533] = "", [522] = "", [545] = "", [546] = "", [535] = "", [523] = "", [547] = "", [521] = "" },
	[535] = { [536] = "", [534] = "", [524] = "", [546] = "", [547] = "", [523] = "", [548] = "", [522] = "" },
	[536] = { [547] = "", [549] = "", [525] = "", [537] = "", [535] = "", [523] = "", [524] = "", [548] = "" },
	[537] = { [536] = "", [549] = "", [548] = "", [526] = "", [525] = "", [538] = "", [524] = "", [550] = "" },
	[538] = { [527] = "", [549] = "", [539] = "", [526] = "", [525] = "", [551] = "", [537] = "", [550] = "" },
	[539] = { [550] = "", [527] = "", [552] = "", [540] = "", [526] = "", [538] = "", [528] = "", [551] = "" },
	[540] = { [551] = "", [529] = "", [539] = "", [552] = "", [541] = "", [527] = "", [528] = "", [553] = "" },
	[541] = { [552] = "", [529] = "", [530] = "", [540] = "", [553] = "", [554] = "", [528] = "", [542] = "" },
	[542] = { [553] = "", [554] = "", [529] = "", [530] = "", [541] = "", [555] = "", [543] = "", [531] = "" },
	[543] = { [542] = "", [3275] = "", [530] = "", [555] = "", [3299] = "", [554] = "", [531] = "" },
	[544] = { [533] = "", [556] = "", [532] = "", [545] = "", [557] = "" },
	[545] = { [533] = "", [558] = "", [544] = "", [546] = "", [556] = "", [534] = "", [557] = "", [532] = "" },
	[546] = { [533] = "", [558] = "", [557] = "", [545] = "", [547] = "", [535] = "", [559] = "", [534] = "" },
	[547] = { [536] = "", [534] = "", [558] = "", [546] = "", [559] = "", [535] = "", [548] = "", [560] = "" },
	[548] = { [536] = "", [549] = "", [559] = "", [535] = "", [547] = "", [561] = "", [537] = "", [560] = "" },
	[549] = { [536] = "", [561] = "", [537] = "", [550] = "", [562] = "", [538] = "", [548] = "", [560] = "" },
	[550] = { [561] = "", [549] = "", [539] = "", [551] = "", [563] = "", [538] = "", [537] = "", [562] = "" },
	[551] = { [562] = "", [540] = "", [539] = "", [552] = "", [563] = "", [538] = "", [550] = "", [564] = "" },
	[552] = { [563] = "", [541] = "", [539] = "", [540] = "", [553] = "", [551] = "", [565] = "", [564] = "" },
	[553] = { [564] = "", [554] = "", [565] = "", [540] = "", [541] = "", [542] = "", [566] = "", [552] = "" },
	[554] = { [542] = "", [566] = "", [565] = "", [553] = "", [543] = "", [555] = "", [541] = "" },
	[555] = { [543] = "", [566] = "", [542] = "", [554] = "" },
	[556] = { [557] = "", [545] = "", [569] = "", [568] = "", [544] = "" },
	[557] = { [568] = "", [556] = "", [544] = "", [545] = "", [569] = "", [546] = "", [570] = "", [558] = "" },
	[558] = { [569] = "", [547] = "", [557] = "", [545] = "", [559] = "", [571] = "", [570] = "", [546] = "" },
	[559] = { [570] = "", [558] = "", [547] = "", [546] = "", [571] = "", [572] = "", [548] = "", [560] = "" },
	[560] = { [571] = "", [561] = "", [549] = "", [573] = "", [559] = "", [572] = "", [548] = "", [547] = "" },
	[561] = { [572] = "", [549] = "", [550] = "", [574] = "", [562] = "", [573] = "", [548] = "", [560] = "" },
	[562] = { [573] = "", [561] = "", [574] = "", [549] = "", [563] = "", [551] = "", [550] = "", [575] = "" },
	[563] = { [552] = "", [574] = "", [576] = "", [564] = "", [562] = "", [551] = "", [550] = "", [575] = "" },
	[564] = { [576] = "", [553] = "", [565] = "", [552] = "", [563] = "", [551] = "", [577] = "", [575] = "" },
	[565] = { [576] = "", [554] = "", [566] = "", [552] = "", [577] = "", [578] = "", [553] = "", [564] = "" },
	[566] = { [554] = "", [565] = "", [577] = "", [553] = "", [578] = "", [555] = "", [579] = "" },
	[568] = { [556] = "", [581] = "", [569] = "", [580] = "", [557] = "" },
	[569] = { [580] = "", [556] = "", [581] = "", [570] = "", [568] = "", [558] = "", [582] = "", [557] = "" },
	[570] = { [581] = "", [558] = "", [557] = "", [559] = "", [569] = "", [583] = "", [582] = "", [571] = "" },
	[571] = { [584] = "", [558] = "", [559] = "", [570] = "", [583] = "", [572] = "", [582] = "", [560] = "" },
	[572] = { [585] = "", [561] = "", [583] = "", [573] = "", [571] = "", [584] = "", [559] = "", [560] = "" },
	[573] = { [585] = "", [561] = "", [584] = "", [586] = "", [574] = "", [572] = "", [562] = "", [560] = "" },
	[574] = { [585] = "", [561] = "", [587] = "", [586] = "", [563] = "", [573] = "", [562] = "", [575] = "" },
	[575] = { [586] = "", [574] = "", [564] = "", [576] = "", [563] = "", [588] = "", [562] = "", [587] = "" },
	[576] = { [587] = "", [589] = "", [565] = "", [564] = "", [588] = "", [577] = "", [563] = "", [575] = "" },
	[577] = { [588] = "", [589] = "", [565] = "", [564] = "", [590] = "", [578] = "", [566] = "", [576] = "" },
	[578] = { [579] = "", [589] = "", [565] = "", [591] = "", [590] = "", [577] = "", [566] = "" },
	[579] = { [566] = "", [591] = "", [590] = "", [578] = "" },
	[580] = { [592] = "", [581] = "", [568] = "", [569] = "", [593] = "" },
	[581] = { [582] = "", [592] = "", [594] = "", [570] = "", [568] = "", [569] = "", [580] = "", [593] = "" },
	[582] = { [583] = "", [571] = "", [581] = "", [570] = "", [569] = "", [595] = "", [594] = "", [593] = "" },
	[583] = { [594] = "", [572] = "", [596] = "", [570] = "", [595] = "", [584] = "", [582] = "", [571] = "" },
	[584] = { [585] = "", [595] = "", [573] = "", [597] = "", [583] = "", [572] = "", [596] = "", [571] = "" },
	[585] = { [596] = "", [574] = "", [572] = "", [586] = "", [597] = "", [573] = "", [598] = "", [584] = "" },
	[586] = { [585] = "", [574] = "", [599] = "", [597] = "", [575] = "", [573] = "", [598] = "", [587] = "" },
	[587] = { [600] = "", [574] = "", [599] = "", [586] = "", [588] = "", [576] = "", [598] = "", [575] = "" },
	[588] = { [577] = "", [589] = "", [599] = "", [576] = "", [601] = "", [600] = "", [587] = "", [575] = "" },
	[589] = { [600] = "", [590] = "", [602] = "", [576] = "", [588] = "", [578] = "", [577] = "", [601] = "" },
	[590] = { [579] = "", [589] = "", [601] = "", [591] = "", [602] = "", [578] = "", [603] = "", [577] = "" },
	[591] = { [579] = "", [590] = "", [603] = "", [602] = "", [578] = "" },
	[592] = { [604] = "", [581] = "", [605] = "", [580] = "", [593] = "" },
	[593] = { [604] = "", [592] = "", [581] = "", [606] = "", [582] = "", [594] = "", [580] = "", [605] = "" },
	[594] = { [607] = "", [605] = "", [581] = "", [606] = "", [595] = "", [583] = "", [582] = "", [593] = "" },
	[595] = { [607] = "", [608] = "", [596] = "", [606] = "", [583] = "", [584] = "", [594] = "", [582] = "" },
	[596] = { [585] = "", [607] = "", [609] = "", [597] = "", [595] = "", [584] = "", [583] = "", [608] = "" },
	[597] = { [585] = "", [610] = "", [609] = "", [586] = "", [608] = "", [584] = "", [596] = "", [598] = "" },
	[598] = { [585] = "", [609] = "", [599] = "", [586] = "", [611] = "", [597] = "", [610] = "", [587] = "" },
	[599] = { [610] = "", [612] = "", [611] = "", [586] = "", [588] = "", [600] = "", [598] = "", [587] = "" },
	[600] = { [611] = "", [589] = "", [599] = "", [613] = "", [588] = "", [601] = "", [612] = "", [587] = "" },
	[601] = { [602] = "", [589] = "", [590] = "", [600] = "", [588] = "", [614] = "", [612] = "", [613] = "" },
	[602] = { [613] = "", [589] = "", [591] = "", [615] = "", [601] = "", [603] = "", [590] = "", [614] = "" },
	[603] = {
		[2541] = "",
		[591] = "",
		[590] = "",
		[2551] = "",
		[2531] = "",
		[615] = "",
		[2522] = "",
		[2540] = "",
		[602] = "",
		[614] = "",
	},
	[604] = { [592] = "", [617] = "", [593] = "", [616] = "", [605] = "" },
	[605] = { [616] = "", [604] = "", [592] = "", [606] = "", [617] = "", [618] = "", [594] = "", [593] = "" },
	[606] = { [607] = "", [617] = "", [605] = "", [618] = "", [595] = "", [619] = "", [594] = "", [593] = "" },
	[607] = { [618] = "", [596] = "", [620] = "", [606] = "", [595] = "", [619] = "", [594] = "", [608] = "" },
	[608] = { [607] = "", [619] = "", [609] = "", [597] = "", [595] = "", [621] = "", [596] = "", [620] = "" },
	[609] = { [620] = "", [598] = "", [622] = "", [610] = "", [608] = "", [621] = "", [596] = "", [597] = "" },
	[610] = { [621] = "", [599] = "", [609] = "", [623] = "", [622] = "", [597] = "", [598] = "", [611] = "" },
	[611] = { [622] = "", [600] = "", [599] = "", [624] = "", [623] = "", [612] = "", [598] = "", [610] = "" },
	[612] = { [623] = "", [624] = "", [599] = "", [600] = "", [601] = "", [613] = "", [625] = "", [611] = "" },
	[613] = { [624] = "", [602] = "", [626] = "", [600] = "", [601] = "", [614] = "", [612] = "", [625] = "" },
	[614] = { [625] = "", [615] = "", [602] = "", [613] = "", [601] = "", [603] = "", [626] = "", [627] = "" },
	[615] = { [2531] = "", [602] = "", [2540] = "", [2549] = "", [614] = "", [603] = "", [626] = "", [627] = "" },
	[616] = { [604] = "", [629] = "", [617] = "", [628] = "", [605] = "" },
	[617] = { [628] = "", [604] = "", [606] = "", [618] = "", [629] = "", [630] = "", [616] = "", [605] = "" },
	[618] = { [607] = "", [630] = "", [629] = "", [606] = "", [617] = "", [619] = "", [631] = "", [605] = "" },
	[619] = { [607] = "", [630] = "", [632] = "", [606] = "", [608] = "", [631] = "", [620] = "", [618] = "" },
	[620] = { [607] = "", [609] = "", [633] = "", [631] = "", [608] = "", [619] = "", [632] = "", [621] = "" },
	[621] = { [632] = "", [610] = "", [609] = "", [634] = "", [608] = "", [622] = "", [620] = "", [633] = "" },
	[622] = { [633] = "", [611] = "", [609] = "", [623] = "", [634] = "", [621] = "", [610] = "", [635] = "" },
	[623] = { [634] = "", [612] = "", [611] = "", [624] = "", [622] = "", [610] = "", [635] = "" },
	[624] = { [623] = "", [625] = "", [611] = "", [613] = "", [637] = "", [612] = "", [635] = "" },
	[625] = { [638] = "", [626] = "", [613] = "", [614] = "", [637] = "", [612] = "", [624] = "" },
	[626] = { [638] = "", [615] = "", [613] = "", [614] = "", [637] = "", [625] = "", [627] = "" },
	[627] = { [638] = "", [2540] = "", [2549] = "", [2548] = "", [615] = "", [2531] = "", [626] = "", [614] = "" },
	[628] = { [629] = "", [616] = "", [617] = "" },
	[629] = { [630] = "", [618] = "", [617] = "", [628] = "", [616] = "" },
	[630] = { [618] = "", [629] = "", [619] = "", [617] = "", [631] = "" },
	[631] = { [630] = "", [618] = "", [619] = "", [632] = "", [620] = "" },
	[632] = { [633] = "", [631] = "", [619] = "", [620] = "", [621] = "" },
	[633] = { [622] = "", [634] = "", [621] = "", [632] = "", [620] = "" },
	[634] = { [633] = "", [622] = "", [621] = "", [623] = "", [635] = "" },
	[635] = { [624] = "", [622] = "", [623] = "", [634] = "" },
	[637] = { [638] = "", [624] = "", [625] = "", [626] = "" },
	[638] = { [627] = "", [625] = "", [637] = "", [626] = "" },
	[640] = { [318] = "", [650] = "", [313] = "", [641] = "", [308] = "", [651] = "" },
	[641] = { [642] = "", [650] = "", [652] = "", [640] = "", [651] = "" },
	[642] = { [2861] = "", [2381] = "", [641] = "", [643] = "", [651] = "", [653] = "", [652] = "" },
	[643] = { [2860] = "", [2381] = "", [642] = "", [653] = "", [2382] = "", [652] = "", [654] = "", [644] = "" },
	[644] = { [2860] = "", [655] = "", [654] = "", [653] = "", [643] = "", [2383] = "", [645] = "", [2382] = "" },
	[645] = { [655] = "", [654] = "", [646] = "", [2383] = "", [2384] = "", [656] = "", [644] = "" },
	[646] = { [655] = "", [647] = "", [657] = "", [2385] = "", [2384] = "", [656] = "", [645] = "" },
	[647] = { [646] = "", [658] = "", [657] = "", [2386] = "", [2385] = "", [656] = "", [648] = "" },
	[648] = { [659] = "", [647] = "", [657] = "", [658] = "", [649] = "", [2386] = "" },
	[649] = { [659] = "", [658] = "", [648] = "" },
	[650] = { [313] = "", [318] = "", [323] = "", [641] = "", [661] = "", [660] = "", [640] = "", [651] = "" },
	[651] = { [660] = "", [662] = "", [642] = "", [641] = "", [661] = "", [650] = "", [640] = "", [652] = "" },
	[652] = { [661] = "", [662] = "", [642] = "", [641] = "", [643] = "", [653] = "", [663] = "", [651] = "" },
	[653] = {
		[664] = "",
		[654] = "",
		[2860] = "",
		[663] = "",
		[662] = "",
		[643] = "",
		[642] = "",
		[644] = "",
		[652] = "",
	},
	[654] = {
		[664] = "",
		[655] = "",
		[653] = "",
		[645] = "",
		[665] = "",
		[643] = "",
		[2860] = "",
		[663] = "",
		[644] = "",
	},
	[655] = { [664] = "", [646] = "", [654] = "", [666] = "", [656] = "", [665] = "", [645] = "", [644] = "" },
	[656] = { [646] = "", [655] = "", [647] = "", [657] = "", [667] = "", [666] = "", [645] = "", [665] = "" },
	[657] = { [666] = "", [646] = "", [647] = "", [668] = "", [667] = "", [658] = "", [656] = "", [648] = "" },
	[658] = { [659] = "", [667] = "", [647] = "", [657] = "", [669] = "", [668] = "", [649] = "", [648] = "" },
	[659] = { [658] = "", [668] = "", [669] = "", [649] = "", [648] = "" },
	[660] = { [328] = "", [318] = "", [323] = "", [650] = "", [661] = "", [670] = "", [671] = "", [651] = "" },
	[661] = { [670] = "", [672] = "", [652] = "", [650] = "", [660] = "", [662] = "", [671] = "", [651] = "" },
	[662] = { [671] = "", [672] = "", [673] = "", [653] = "", [661] = "", [652] = "", [663] = "", [651] = "" },
	[663] = { [664] = "", [672] = "", [654] = "", [653] = "", [673] = "", [674] = "", [662] = "", [652] = "" },
	[664] = { [674] = "", [655] = "", [654] = "", [653] = "", [673] = "", [675] = "", [663] = "", [665] = "" },
	[665] = { [664] = "", [655] = "", [654] = "", [674] = "", [656] = "", [676] = "", [666] = "", [675] = "" },
	[666] = { [676] = "", [655] = "", [675] = "", [657] = "", [677] = "", [667] = "", [656] = "", [665] = "" },
	[667] = { [677] = "", [676] = "", [658] = "", [657] = "", [678] = "", [668] = "", [656] = "", [666] = "" },
	[668] = { [678] = "", [677] = "", [658] = "", [657] = "", [669] = "", [659] = "", [667] = "", [679] = "" },
	[669] = { [659] = "", [658] = "", [668] = "", [679] = "", [678] = "" },
	[670] = { [681] = "", [333] = "", [323] = "", [671] = "", [660] = "", [328] = "", [661] = "", [680] = "" },
	[671] = { [681] = "", [672] = "", [680] = "", [670] = "", [660] = "", [661] = "", [682] = "", [662] = "" },
	[672] = { [681] = "", [682] = "", [683] = "", [671] = "", [661] = "", [673] = "", [663] = "", [662] = "" },
	[673] = { [674] = "", [672] = "", [664] = "", [682] = "", [683] = "", [684] = "", [663] = "", [662] = "" },
	[674] = { [664] = "", [683] = "", [665] = "", [685] = "", [673] = "", [684] = "", [663] = "", [675] = "" },
	[675] = { [674] = "", [676] = "", [666] = "", [686] = "", [684] = "", [664] = "", [685] = "", [665] = "" },
	[676] = { [677] = "", [685] = "", [667] = "", [687] = "", [686] = "", [675] = "", [666] = "", [665] = "" },
	[677] = { [687] = "", [686] = "", [676] = "", [668] = "", [678] = "", [688] = "", [666] = "", [667] = "" },
	[678] = { [677] = "", [687] = "", [669] = "", [668] = "", [689] = "", [688] = "", [667] = "", [679] = "" },
	[679] = { [678] = "", [668] = "", [689] = "", [688] = "", [669] = "" },
	[680] = { [681] = "", [690] = "", [333] = "", [670] = "", [338] = "", [328] = "", [691] = "", [671] = "" },
	[681] = { [680] = "", [672] = "", [690] = "", [670] = "", [682] = "", [692] = "", [691] = "", [671] = "" },
	[682] = { [681] = "", [672] = "", [673] = "", [671] = "", [683] = "", [692] = "", [691] = "", [693] = "" },
	[683] = { [694] = "", [672] = "", [692] = "", [682] = "", [673] = "", [693] = "", [674] = "", [684] = "" },
	[684] = { [694] = "", [674] = "", [683] = "", [695] = "", [673] = "", [693] = "", [685] = "", [675] = "" },
	[685] = { [695] = "", [694] = "", [676] = "", [696] = "", [684] = "", [674] = "", [686] = "", [675] = "" },
	[686] = { [676] = "", [695] = "", [677] = "", [697] = "", [687] = "", [696] = "", [685] = "", [675] = "" },
	[687] = { [676] = "", [696] = "", [678] = "", [697] = "", [698] = "", [688] = "", [686] = "", [677] = "" },
	[688] = { [677] = "", [697] = "", [678] = "", [699] = "", [689] = "", [698] = "", [679] = "", [687] = "" },
	[689] = { [678] = "", [699] = "", [688] = "", [679] = "", [698] = "" },
	[690] = { [680] = "", [701] = "", [700] = "", [343] = "", [338] = "", [333] = "", [691] = "", [681] = "" },
	[691] = { [680] = "", [701] = "", [702] = "", [682] = "", [700] = "", [692] = "", [681] = "", [690] = "" },
	[692] = { [681] = "", [701] = "", [702] = "", [682] = "", [703] = "", [693] = "", [691] = "", [683] = "" },
	[693] = { [694] = "", [684] = "", [702] = "", [682] = "", [703] = "", [692] = "", [683] = "", [704] = "" },
	[694] = { [695] = "", [703] = "", [705] = "", [684] = "", [683] = "", [693] = "", [685] = "", [704] = "" },
	[695] = { [694] = "", [696] = "", [705] = "", [686] = "", [684] = "", [706] = "", [685] = "", [704] = "" },
	[696] = { [706] = "", [705] = "", [707] = "", [697] = "", [687] = "", [695] = "", [685] = "", [686] = "" },
	[697] = { [687] = "", [706] = "", [707] = "", [688] = "", [686] = "", [698] = "", [696] = "", [708] = "" },
	[698] = { [687] = "", [709] = "", [707] = "", [697] = "", [689] = "", [688] = "", [699] = "", [708] = "" },
	[699] = { [709] = "", [689] = "", [698] = "", [688] = "", [708] = "" },
	[700] = { [710] = "", [701] = "", [343] = "", [711] = "", [348] = "", [338] = "", [691] = "", [690] = "" },
	[701] = { [710] = "", [690] = "", [700] = "", [711] = "", [712] = "", [692] = "", [691] = "", [702] = "" },
	[702] = { [713] = "", [701] = "", [693] = "", [711] = "", [703] = "", [692] = "", [691] = "", [712] = "" },
	[703] = { [694] = "", [712] = "", [702] = "", [714] = "", [692] = "", [693] = "", [713] = "", [704] = "" },
	[704] = { [694] = "", [715] = "", [705] = "", [713] = "", [703] = "", [693] = "", [714] = "", [695] = "" },
	[705] = { [694] = "", [715] = "", [716] = "", [714] = "", [695] = "", [706] = "", [696] = "", [704] = "" },
	[706] = { [695] = "", [715] = "", [705] = "", [697] = "", [716] = "", [707] = "", [696] = "", [717] = "" },
	[707] = { [706] = "", [708] = "", [716] = "", [697] = "", [718] = "", [698] = "", [696] = "", [717] = "" },
	[708] = { [709] = "", [699] = "", [707] = "", [697] = "", [718] = "", [698] = "", [719] = "", [717] = "" },
	[709] = { [699] = "", [718] = "", [698] = "", [719] = "", [708] = "" },
	[710] = { [721] = "", [701] = "", [700] = "", [711] = "", [720] = "" },
	[711] = { [721] = "", [701] = "", [700] = "", [720] = "", [702] = "", [712] = "", [722] = "", [710] = "" },
	[712] = { [721] = "", [701] = "", [702] = "", [711] = "", [703] = "", [723] = "", [722] = "", [713] = "" },
	[713] = { [722] = "", [712] = "", [723] = "", [702] = "", [703] = "", [724] = "", [714] = "", [704] = "" },
	[714] = { [723] = "", [715] = "", [705] = "", [725] = "", [703] = "", [724] = "", [713] = "", [704] = "" },
	[715] = { [706] = "", [716] = "", [705] = "", [725] = "", [726] = "", [724] = "", [714] = "", [704] = "" },
	[716] = { [706] = "", [715] = "", [705] = "", [726] = "", [725] = "", [707] = "", [727] = "", [717] = "" },
	[717] = { [706] = "", [707] = "", [716] = "", [726] = "", [718] = "", [728] = "", [727] = "", [708] = "" },
	[718] = { [728] = "", [717] = "", [707] = "", [719] = "", [729] = "", [709] = "", [727] = "", [708] = "" },
	[719] = { [728] = "", [729] = "", [709] = "", [718] = "", [708] = "" },
	[720] = { [721] = "", [730] = "", [731] = "", [711] = "", [710] = "" },
	[721] = { [720] = "", [712] = "", [730] = "", [711] = "", [732] = "", [710] = "", [722] = "", [731] = "" },
	[722] = { [721] = "", [712] = "", [723] = "", [711] = "", [731] = "", [713] = "", [732] = "", [733] = "" },
	[723] = { [732] = "", [712] = "", [733] = "", [714] = "", [713] = "", [724] = "", [722] = "", [734] = "" },
	[724] = { [733] = "", [715] = "", [723] = "", [725] = "", [735] = "", [713] = "", [714] = "", [734] = "" },
	[725] = { [736] = "", [715] = "", [716] = "", [726] = "", [734] = "", [724] = "", [714] = "", [735] = "" },
	[726] = { [736] = "", [715] = "", [716] = "", [725] = "", [735] = "", [717] = "", [727] = "", [737] = "" },
	[727] = { [728] = "", [736] = "", [716] = "", [726] = "", [718] = "", [738] = "", [737] = "", [717] = "" },
	[728] = { [738] = "", [737] = "", [729] = "", [719] = "", [718] = "", [727] = "", [717] = "" },
	[729] = { [728] = "", [719] = "", [718] = "", [738] = "" },
	[730] = { [720] = "", [731] = "", [741] = "", [721] = "", [740] = "", [2879] = "" },
	[731] = { [720] = "", [740] = "", [730] = "", [742] = "", [741] = "", [722] = "", [732] = "", [721] = "" },
	[732] = { [721] = "", [723] = "", [733] = "", [731] = "", [741] = "", [743] = "", [722] = "", [742] = "" },
	[733] = { [743] = "", [744] = "", [723] = "", [742] = "", [732] = "", [724] = "", [722] = "", [734] = "" },
	[734] = { [723] = "", [744] = "", [733] = "", [725] = "", [745] = "", [724] = "", [743] = "", [735] = "" },
	[735] = { [736] = "", [745] = "", [746] = "", [725] = "", [744] = "", [724] = "", [726] = "", [734] = "" },
	[736] = { [726] = "", [745] = "", [746] = "", [725] = "", [747] = "", [737] = "", [727] = "", [735] = "" },
	[737] = { [736] = "", [746] = "", [747] = "", [726] = "", [748] = "", [728] = "", [727] = "", [738] = "" },
	[738] = { [728] = "", [729] = "", [747] = "", [748] = "", [727] = "", [737] = "" },
	[740] = {
		[352] = "",
		[357] = "",
		[363] = "",
		[2879] = "",
		[751] = "",
		[730] = "",
		[731] = "",
		[741] = "",
		[750] = "",
	},
	[741] = { [751] = "", [742] = "", [730] = "", [731] = "", [732] = "", [750] = "", [740] = "" },
	[742] = { [733] = "", [753] = "", [731] = "", [741] = "", [743] = "", [732] = "", [752] = "" },
	[743] = { [752] = "", [744] = "", [733] = "", [742] = "", [754] = "", [753] = "", [732] = "", [734] = "" },
	[744] = { [753] = "", [745] = "", [733] = "", [755] = "", [754] = "", [735] = "", [743] = "", [734] = "" },
	[745] = { [736] = "", [744] = "", [746] = "", [755] = "", [754] = "", [756] = "", [735] = "", [734] = "" },
	[746] = { [736] = "", [745] = "", [747] = "", [755] = "", [737] = "", [756] = "", [757] = "", [735] = "" },
	[747] = { [736] = "", [756] = "", [746] = "", [738] = "", [748] = "", [757] = "", [758] = "", [737] = "" },
	[748] = { [738] = "", [757] = "", [747] = "", [758] = "", [737] = "" },
	[750] = { [751] = "", [741] = "", [363] = "", [740] = "", [2879] = "" },
	[751] = { [760] = "", [2862] = "", [741] = "", [750] = "", [740] = "", [752] = "" },
	[752] = { [751] = "", [760] = "", [753] = "", [742] = "", [761] = "", [743] = "", [2862] = "" },
	[753] = { [744] = "", [761] = "", [742] = "", [754] = "", [2863] = "", [743] = "", [752] = "" },
	[754] = { [744] = "", [753] = "", [755] = "", [2863] = "", [743] = "", [745] = "" },
	[755] = { [745] = "", [746] = "", [754] = "", [756] = "", [744] = "" },
	[756] = { [745] = "", [746] = "", [755] = "", [757] = "", [747] = "" },
	[757] = { [746] = "", [748] = "", [756] = "", [758] = "", [747] = "" },
	[758] = { [747] = "", [748] = "", [757] = "" },
	[760] = { [751] = "", [761] = "", [762] = "", [2862] = "", [752] = "", [763] = "" },
	[761] = { [2864] = "", [760] = "", [753] = "", [2862] = "", [762] = "", [2863] = "", [752] = "", [763] = "" },
	[762] = { [760] = "", [765] = "", [761] = "", [763] = "", [764] = "" },
	[763] = { [761] = "", [765] = "", [762] = "", [2864] = "", [760] = "", [764] = "" },
	[764] = { [766] = "", [765] = "", [762] = "", [767] = "", [763] = "" },
	[765] = { [766] = "", [764] = "", [762] = "", [767] = "", [763] = "" },
	[766] = { [765] = "", [769] = "", [768] = "", [767] = "", [764] = "" },
	[767] = { [766] = "", [765] = "", [769] = "", [768] = "", [764] = "" },
	[768] = { [766] = "", [769] = "", [767] = "", [771] = "", [770] = "" },
	[769] = { [766] = "", [768] = "", [770] = "", [767] = "", [771] = "" },
	[770] = { [769] = "", [768] = "", [772] = "", [773] = "", [771] = "" },
	[771] = { [770] = "", [769] = "", [768] = "", [772] = "", [773] = "" },
	[772] = { [774] = "", [770] = "", [771] = "", [773] = "", [775] = "" },
	[773] = { [771] = "", [774] = "", [770] = "", [772] = "", [775] = "" },
	[774] = { [772] = "", [775] = "", [773] = "" },
	[775] = { [772] = "", [773] = "", [774] = "" },
	[776] = { [779] = "", [761] = "", [765] = "", [2863] = "", [777] = "", [778] = "", [763] = "" },
	[777] = { [776] = "", [2878] = "", [2874] = "", [778] = "", [2863] = "", [779] = "" },
	[778] = { [779] = "", [765] = "", [780] = "", [781] = "", [777] = "", [767] = "", [776] = "" },
	[779] = { [776] = "", [2878] = "", [780] = "", [781] = "", [778] = "", [777] = "" },
	[780] = { [782] = "", [769] = "", [767] = "", [781] = "", [778] = "", [783] = "", [779] = "" },
	[781] = { [779] = "", [780] = "", [782] = "", [778] = "", [783] = "" },
	[782] = { [771] = "", [769] = "", [780] = "", [781] = "", [783] = "" },
	[783] = { [782] = "", [780] = "", [781] = "" },
	[786] = { [789] = "", [779] = "", [781] = "", [777] = "", [787] = "", [788] = "" },
	[787] = { [789] = "", [786] = "", [788] = "" },
	[788] = { [779] = "", [790] = "", [781] = "", [787] = "", [783] = "", [786] = "", [791] = "", [789] = "" },
	[789] = { [790] = "", [787] = "", [788] = "", [786] = "", [791] = "" },
	[790] = { [789] = "", [781] = "", [793] = "", [788] = "", [792] = "", [791] = "", [783] = "" },
	[791] = { [789] = "", [790] = "", [793] = "", [788] = "", [792] = "" },
	[792] = { [790] = "", [783] = "", [793] = "", [791] = "" },
	[793] = { [792] = "", [790] = "", [791] = "" },
	[794] = { [798] = "", [797] = "", [786] = "", [791] = "", [789] = "", [795] = "", [787] = "", [788] = "" },
	[795] = { [798] = "", [799] = "", [796] = "", [789] = "", [787] = "", [797] = "", [794] = "" },
	[796] = { [798] = "", [795] = "", [799] = "" },
	[797] = {
		[789] = "",
		[790] = "",
		[787] = "",
		[793] = "",
		[794] = "",
		[800] = "",
		[791] = "",
		[798] = "",
		[788] = "",
		[795] = "",
	},
	[798] = { [800] = "", [797] = "", [796] = "", [802] = "", [795] = "", [799] = "", [794] = "" },
	[799] = { [798] = "", [802] = "", [796] = "", [795] = "" },
	[800] = {
		[798] = "",
		[803] = "",
		[790] = "",
		[793] = "",
		[792] = "",
		[797] = "",
		[791] = "",
		[804] = "",
		[789] = "",
	},
	[802] = { [798] = "", [805] = "", [799] = "" },
	[803] = { [804] = "", [800] = "", [791] = "", [793] = "", [792] = "" },
	[804] = { [805] = "", [803] = "", [793] = "", [800] = "" },
	[805] = { [802] = "", [804] = "" },
	[806] = { [3621] = "Jump", [807] = "", [813] = "", [2176] = "Jump1", [3620] = "Jump", [814] = "" },
	[807] = { [814] = "", [813] = "", [815] = "", [806] = "", [2177] = "Jump1", [808] = "", [2176] = "Jump1" },
	[808] = { [814] = "", [815] = "", [816] = "", [2178] = "Jump1", [2177] = "Jump1", [807] = "", [809] = "" },
	[809] = { [2178] = "Jump1", [810] = "", [808] = "", [815] = "", [816] = "", [817] = "" },
	[810] = { [809] = "", [811] = "", [816] = "", [818] = "", [817] = "" },
	[811] = { [819] = "", [812] = "", [810] = "", [818] = "", [817] = "" },
	[812] = { [811] = "", [819] = "", [818] = "" },
	[813] = { [3621] = "Jump", [814] = "", [820] = "", [806] = "", [3620] = "Jump", [821] = "", [807] = "" },
	[814] = { [822] = "", [807] = "", [813] = "", [820] = "", [806] = "", [815] = "", [821] = "", [808] = "" },
	[815] = { [822] = "", [814] = "", [808] = "", [821] = "", [823] = "", [809] = "", [816] = "", [807] = "" },
	[816] = { [822] = "", [810] = "", [808] = "", [824] = "", [823] = "", [815] = "", [809] = "", [817] = "" },
	[817] = { [825] = "", [810] = "", [809] = "", [824] = "", [811] = "", [823] = "", [816] = "", [818] = "" },
	[818] = { [825] = "", [810] = "", [812] = "", [824] = "", [811] = "", [826] = "", [819] = "", [817] = "" },
	[819] = { [825] = "", [811] = "", [826] = "", [818] = "", [812] = "" },
	[820] = { [3621] = "Jump", [814] = "", [813] = "", [827] = "", [828] = "", [821] = "" },
	[821] = { [822] = "", [814] = "", [820] = "", [827] = "", [828] = "", [815] = "", [829] = "", [813] = "" },
	[822] = { [830] = "", [814] = "", [828] = "", [816] = "", [823] = "", [815] = "", [821] = "", [829] = "" },
	[823] = { [830] = "", [829] = "", [822] = "", [824] = "", [831] = "", [815] = "", [816] = "", [817] = "" },
	[824] = { [825] = "", [832] = "", [830] = "", [818] = "", [823] = "", [831] = "", [816] = "", [817] = "" },
	[825] = { [831] = "", [832] = "", [819] = "", [824] = "", [833] = "", [826] = "", [818] = "", [817] = "" },
	[826] = { [825] = "", [819] = "", [833] = "", [818] = "", [832] = "" },
	[827] = { [2840] = "", [820] = "", [2843] = "", [828] = "", [835] = "", [821] = "", [834] = "" },
	[828] = { [822] = "", [829] = "", [820] = "", [827] = "", [834] = "", [835] = "", [821] = "", [836] = "" },
	[829] = { [822] = "", [835] = "", [823] = "", [837] = "", [828] = "", [836] = "", [821] = "", [830] = "" },
	[830] = { [822] = "", [829] = "", [836] = "", [837] = "", [823] = "", [831] = "", [824] = "", [838] = "" },
	[831] = { [830] = "", [832] = "", [839] = "", [824] = "", [838] = "", [837] = "", [825] = "", [823] = "" },
	[832] = { [825] = "", [826] = "", [839] = "", [824] = "", [838] = "", [831] = "", [840] = "", [833] = "" },
	[833] = { [840] = "", [832] = "", [839] = "", [826] = "", [825] = "" },
	[834] = { [2840] = "", [842] = "", [827] = "", [828] = "", [835] = "", [2843] = "", [841] = "" },
	[835] = { [841] = "", [829] = "", [842] = "", [827] = "", [828] = "", [834] = "", [836] = "", [843] = "" },
	[836] = { [844] = "", [829] = "", [842] = "", [837] = "", [828] = "", [835] = "", [830] = "", [843] = "" },
	[837] = { [844] = "", [829] = "", [845] = "", [830] = "", [838] = "", [836] = "", [831] = "", [843] = "" },
	[838] = { [830] = "", [832] = "", [845] = "", [837] = "", [846] = "", [831] = "", [844] = "", [839] = "" },
	[839] = { [840] = "", [832] = "", [845] = "", [833] = "", [846] = "", [831] = "", [838] = "", [847] = "" },
	[840] = { [832] = "", [839] = "", [833] = "", [846] = "", [847] = "" },
	[841] = { [2840] = "", [849] = "", [842] = "", [3619] = "", [835] = "", [834] = "", [2843] = "", [848] = "" },
	[842] = { [848] = "", [836] = "", [849] = "", [850] = "", [843] = "", [834] = "", [835] = "", [841] = "" },
	[843] = { [844] = "", [849] = "", [842] = "", [837] = "", [851] = "", [836] = "", [850] = "", [835] = "" },
	[844] = { [850] = "", [838] = "", [845] = "", [837] = "", [851] = "", [836] = "", [852] = "", [843] = "" },
	[845] = { [844] = "", [851] = "", [852] = "", [837] = "", [838] = "", [839] = "", [853] = "", [846] = "" },
	[846] = { [840] = "", [852] = "", [845] = "", [854] = "", [838] = "", [839] = "", [853] = "", [847] = "" },
	[847] = { [840] = "", [839] = "", [846] = "", [853] = "", [854] = "" },
	[848] = { [2840] = "", [849] = "", [855] = "", [3619] = "", [842] = "", [856] = "", [2843] = "", [841] = "" },
	[849] = { [855] = "", [843] = "", [842] = "", [857] = "", [850] = "", [856] = "", [848] = "", [841] = "" },
	[850] = { [858] = "", [856] = "", [842] = "", [844] = "", [851] = "", [857] = "", [849] = "", [843] = "" },
	[851] = { [858] = "", [857] = "", [850] = "", [845] = "", [859] = "", [852] = "", [844] = "", [843] = "" },
	[852] = { [844] = "", [858] = "", [845] = "", [846] = "", [851] = "", [860] = "", [853] = "", [859] = "" },
	[853] = { [859] = "", [845] = "", [852] = "", [854] = "", [860] = "", [861] = "", [846] = "", [847] = "" },
	[854] = { [860] = "", [846] = "", [861] = "", [853] = "", [847] = "" },
	[855] = { [856] = "", [863] = "", [862] = "", [3619] = "", [849] = "", [848] = "" },
	[856] = { [857] = "", [850] = "", [849] = "", [863] = "", [862] = "", [864] = "", [855] = "", [848] = "" },
	[857] = { [858] = "", [865] = "", [849] = "", [863] = "", [851] = "", [864] = "", [856] = "", [850] = "" },
	[858] = { [866] = "", [865] = "", [857] = "", [852] = "", [851] = "", [864] = "", [859] = "", [850] = "" },
	[859] = { [858] = "", [865] = "", [852] = "", [860] = "", [866] = "", [867] = "", [853] = "", [851] = "" },
	[860] = { [868] = "", [866] = "", [852] = "", [854] = "", [867] = "", [861] = "", [853] = "", [859] = "" },
	[861] = { [868] = "", [854] = "", [860] = "", [853] = "", [867] = "" },
	[862] = { [3619] = "", [856] = "", [855] = "", [863] = "" },
	[863] = { [855] = "", [862] = "", [864] = "", [857] = "", [856] = "" },
	[864] = { [858] = "", [865] = "", [857] = "", [863] = "", [856] = "" },
	[865] = { [858] = "", [3601] = "", [857] = "", [866] = "", [864] = "", [859] = "" },
	[866] = { [858] = "", [865] = "", [3602] = "", [867] = "", [3601] = "", [860] = "", [859] = "" },
	[867] = { [868] = "", [3601] = "", [3602] = "", [859] = "", [861] = "", [860] = "", [866] = "" },
	[868] = { [3602] = "", [3601] = "", [867] = "", [861] = "", [860] = "" },
	[869] = { [873] = "", [2811] = "", [1256] = "", [870] = "", [1234] = "", [874] = "", [1245] = "" },
	[870] = { [873] = "", [2810] = "", [871] = "", [2811] = "", [869] = "", [874] = "", [875] = "" },
	[871] = { [2811] = "", [2810] = "", [874] = "", [876] = "", [870] = "", [872] = "", [875] = "" },
	[872] = { [2245] = "", [2810] = "", [2252] = "", [871] = "", [876] = "", [2238] = "", [875] = "", [2809] = "" },
	[873] = { [1256] = "", [1267] = "", [1245] = "", [877] = "", [870] = "", [869] = "", [874] = "", [878] = "" },
	[874] = { [873] = "", [877] = "", [871] = "", [878] = "", [870] = "", [869] = "", [875] = "", [879] = "" },
	[875] = { [878] = "", [872] = "", [880] = "", [871] = "", [870] = "", [879] = "", [874] = "", [876] = "" },
	[876] = { [2245] = "", [880] = "", [871] = "", [2252] = "", [879] = "", [872] = "", [875] = "" },
	[877] = { [873] = "", [1278] = "", [1267] = "", [878] = "", [882] = "", [1256] = "", [881] = "", [874] = "" },
	[878] = { [873] = "", [881] = "", [875] = "", [877] = "", [882] = "", [879] = "", [874] = "", [883] = "" },
	[879] = { [882] = "", [876] = "", [874] = "", [878] = "", [883] = "", [880] = "", [875] = "", [884] = "" },
	[880] = { [883] = "", [876] = "", [879] = "", [875] = "", [884] = "" },
	[881] = { [1278] = "", [1289] = "", [1267] = "", [877] = "", [882] = "", [878] = "", [886] = "", [885] = "" },
	[882] = { [878] = "", [879] = "", [886] = "", [877] = "", [883] = "", [887] = "", [881] = "", [885] = "" },
	[883] = { [886] = "", [879] = "", [888] = "", [878] = "", [882] = "", [887] = "", [880] = "", [884] = "" },
	[884] = { [887] = "", [883] = "", [879] = "", [880] = "", [888] = "" },
	[885] = { [1300] = "", [1289] = "", [1278] = "", [890] = "", [882] = "", [886] = "", [881] = "", [889] = "" },
	[886] = { [889] = "", [883] = "", [891] = "", [890] = "", [882] = "", [887] = "", [881] = "", [885] = "" },
	[887] = { [890] = "", [884] = "", [892] = "", [888] = "", [882] = "", [883] = "", [886] = "", [891] = "" },
	[888] = { [892] = "", [883] = "", [887] = "", [891] = "", [884] = "" },
	[889] = { [1311] = "", [893] = "", [1300] = "", [1289] = "", [886] = "", [894] = "", [890] = "", [885] = "" },
	[890] = { [889] = "", [893] = "", [891] = "", [895] = "", [894] = "", [887] = "", [886] = "", [885] = "" },
	[891] = { [894] = "", [890] = "", [892] = "", [895] = "", [896] = "", [887] = "", [886] = "", [888] = "" },
	[892] = { [2287] = "", [2280] = "", [2273] = "", [895] = "", [891] = "", [887] = "", [896] = "", [888] = "" },
	[893] = { [1322] = "", [1311] = "", [1300] = "", [894] = "", [897] = "", [898] = "", [890] = "", [889] = "" },
	[894] = { [899] = "", [893] = "", [891] = "", [895] = "", [897] = "", [898] = "", [890] = "", [889] = "" },
	[895] = { [899] = "", [894] = "", [892] = "", [900] = "", [896] = "", [898] = "", [890] = "", [891] = "" },
	[896] = { [899] = "", [2280] = "", [892] = "", [895] = "", [2294] = "", [2287] = "", [900] = "", [891] = "" },
	[897] = { [2182] = "", [893] = "", [902] = "", [1322] = "", [1311] = "", [898] = "", [901] = "", [894] = "" },
	[898] = { [899] = "", [893] = "", [902] = "", [895] = "", [897] = "", [903] = "", [901] = "", [894] = "" },
	[899] = { [904] = "", [903] = "", [902] = "", [895] = "", [900] = "", [898] = "", [896] = "", [894] = "" },
	[900] = { [904] = "", [2294] = "", [895] = "", [2287] = "", [903] = "", [896] = "", [899] = "" },
	[901] = { [906] = "", [2186] = "", [902] = "", [2182] = "", [897] = "", [898] = "", [1322] = "", [905] = "" },
	[902] = { [906] = "", [905] = "", [907] = "", [899] = "", [897] = "", [898] = "", [901] = "", [903] = "" },
	[903] = { [899] = "", [906] = "", [907] = "", [900] = "", [904] = "", [898] = "", [908] = "", [902] = "" },
	[904] = { [899] = "", [907] = "", [900] = "", [903] = "", [908] = "" },
	[905] = { [906] = "", [2182] = "", [902] = "", [2190] = "", [910] = "", [2186] = "", [901] = "", [909] = "" },
	[906] = { [905] = "", [907] = "", [902] = "", [911] = "", [910] = "", [903] = "", [901] = "", [909] = "" },
	[907] = { [906] = "", [910] = "", [911] = "", [904] = "", [912] = "", [903] = "", [908] = "", [902] = "" },
	[908] = { [904] = "", [907] = "", [912] = "", [903] = "", [911] = "" },
	[909] = { [906] = "", [914] = "", [905] = "", [2190] = "", [910] = "", [2186] = "", [913] = "", [2194] = "" },
	[910] = { [906] = "", [914] = "", [911] = "", [913] = "", [905] = "", [907] = "", [915] = "", [909] = "" },
	[911] = { [906] = "", [914] = "", [907] = "", [908] = "", [910] = "", [916] = "", [915] = "", [912] = "" },
	[912] = { [916] = "", [907] = "", [915] = "", [908] = "", [911] = "" },
	[913] = { [2198] = "", [914] = "", [2194] = "", [2190] = "", [910] = "", [918] = "", [917] = "", [909] = "" },
	[914] = { [919] = "", [917] = "", [911] = "", [915] = "", [910] = "", [918] = "", [913] = "", [909] = "" },
	[915] = { [919] = "", [914] = "", [911] = "", [912] = "", [910] = "", [918] = "", [916] = "", [920] = "" },
	[916] = { [919] = "", [911] = "", [912] = "", [915] = "", [920] = "" },
	[917] = { [2202] = "", [922] = "", [2198] = "", [921] = "", [914] = "", [918] = "", [913] = "", [2194] = "" },
	[918] = { [919] = "", [914] = "", [921] = "", [915] = "", [913] = "", [922] = "", [917] = "", [923] = "" },
	[919] = { [924] = "", [914] = "", [922] = "", [916] = "", [920] = "", [918] = "", [915] = "", [923] = "" },
	[920] = { [924] = "", [916] = "", [919] = "", [915] = "", [923] = "" },
	[921] = { [2202] = "", [922] = "", [2859] = "", [2198] = "", [918] = "", [917] = "" },
	[922] = { [919] = "", [2859] = "", [921] = "", [918] = "", [917] = "", [923] = "" },
	[923] = { [924] = "", [922] = "", [918] = "", [919] = "", [920] = "" },
	[924] = { [919] = "", [923] = "", [920] = "" },
	[925] = { [3458] = "", [3457] = "", [936] = "", [3417] = "Jump", [937] = "" },
	[929] = { [939] = "", [3396] = "", [941] = "", [930] = "", [3398] = "", [940] = "" },
	[930] = { [931] = "", [3396] = "", [929] = "", [940] = "", [942] = "", [941] = "" },
	[931] = { [943] = "", [942] = "", [932] = "", [930] = "", [941] = "" },
	[932] = { [931] = "", [943] = "", [944] = "", [942] = "", [933] = "" },
	[933] = { [945] = "", [944] = "", [943] = "", [934] = "", [932] = "" },
	[934] = { [945] = "", [946] = "", [935] = "", [944] = "", [933] = "" },
	[935] = { [945] = "", [946] = "", [3395] = "", [934] = "" },
	[936] = { [3458] = "", [3457] = "", [925] = "", [937] = "", [947] = "", [948] = "" },
	[937] = { [938] = "", [936] = "", [949] = "", [925] = "", [947] = "", [948] = "" },
	[938] = { [939] = "", [3418] = "Jump", [949] = "", [950] = "", [937] = "", [948] = "" },
	[939] = { [938] = "", [3418] = "Jump", [929] = "", [949] = "", [950] = "", [951] = "", [940] = "" },
	[940] = { [950] = "", [939] = "", [930] = "", [929] = "", [951] = "", [952] = "", [941] = "" },
	[941] = { [951] = "", [931] = "", [953] = "", [929] = "", [942] = "", [952] = "", [930] = "", [940] = "" },
	[942] = { [954] = "", [931] = "", [943] = "", [952] = "", [953] = "", [932] = "", [930] = "", [941] = "" },
	[943] = { [954] = "", [931] = "", [953] = "", [933] = "", [944] = "", [932] = "", [942] = "", [955] = "" },
	[944] = { [945] = "", [954] = "", [943] = "", [956] = "", [934] = "", [932] = "", [955] = "", [933] = "" },
	[945] = { [955] = "", [944] = "", [956] = "", [935] = "", [934] = "", [957] = "", [946] = "", [933] = "" },
	[946] = { [945] = "", [956] = "", [934] = "", [957] = "", [935] = "" },
	[947] = { [3458] = "", [958] = "", [936] = "", [3430] = "", [3457] = "", [937] = "", [959] = "", [948] = "" },
	[948] = { [958] = "", [959] = "", [936] = "", [949] = "", [938] = "", [937] = "", [947] = "", [960] = "" },
	[949] = { [959] = "", [938] = "", [939] = "", [961] = "", [950] = "", [937] = "", [960] = "", [948] = "" },
	[950] = { [960] = "", [939] = "", [940] = "", [949] = "", [938] = "", [951] = "", [962] = "", [961] = "" },
	[951] = { [961] = "", [939] = "", [941] = "", [963] = "", [952] = "", [950] = "", [962] = "", [940] = "" },
	[952] = { [962] = "", [964] = "", [942] = "", [951] = "", [953] = "", [941] = "", [963] = "", [940] = "" },
	[953] = { [954] = "", [964] = "", [943] = "", [963] = "", [965] = "", [952] = "", [942] = "", [941] = "" },
	[954] = { [965] = "", [944] = "", [943] = "", [964] = "", [966] = "", [955] = "", [942] = "", [953] = "" },
	[955] = { [954] = "", [944] = "", [943] = "", [965] = "", [945] = "", [967] = "", [966] = "", [956] = "" },
	[956] = { [945] = "", [944] = "", [966] = "", [946] = "", [968] = "", [957] = "", [967] = "", [955] = "" },
	[957] = { [945] = "", [946] = "", [956] = "", [967] = "", [968] = "" },
	[958] = { [970] = "", [959] = "", [969] = "", [947] = "", [948] = "" },
	[959] = { [970] = "", [958] = "", [969] = "", [949] = "", [971] = "", [960] = "", [947] = "", [948] = "" },
	[960] = { [970] = "", [959] = "", [961] = "", [949] = "", [972] = "", [950] = "", [971] = "", [948] = "" },
	[961] = { [971] = "", [960] = "", [951] = "", [949] = "", [972] = "", [950] = "", [962] = "", [973] = "" },
	[962] = { [974] = "", [972] = "", [952] = "", [951] = "", [973] = "", [950] = "", [963] = "", [961] = "" },
	[963] = { [974] = "", [964] = "", [973] = "", [951] = "", [975] = "", [952] = "", [962] = "", [953] = "" },
	[964] = { [965] = "", [976] = "", [974] = "", [954] = "", [975] = "", [952] = "", [963] = "", [953] = "" },
	[965] = { [954] = "", [976] = "", [977] = "", [955] = "", [975] = "", [964] = "", [966] = "", [953] = "" },
	[966] = { [965] = "", [978] = "", [956] = "", [976] = "", [977] = "", [954] = "", [967] = "", [955] = "" },
	[967] = { [977] = "", [978] = "", [956] = "", [979] = "", [957] = "", [968] = "", [966] = "", [955] = "" },
	[968] = { [978] = "", [956] = "", [979] = "", [967] = "", [957] = "" },
	[969] = { [970] = "", [958] = "", [981] = "", [980] = "", [959] = "" },
	[970] = { [969] = "", [959] = "", [960] = "", [981] = "", [980] = "", [982] = "", [971] = "", [958] = "" },
	[971] = { [970] = "", [960] = "", [981] = "", [983] = "", [959] = "", [972] = "", [982] = "", [961] = "" },
	[972] = { [982] = "", [960] = "", [962] = "", [983] = "", [984] = "", [973] = "", [971] = "", [961] = "" },
	[973] = { [974] = "", [972] = "", [963] = "", [983] = "", [985] = "", [984] = "", [962] = "", [961] = "" },
	[974] = { [984] = "", [964] = "", [986] = "", [985] = "", [975] = "", [962] = "", [963] = "", [973] = "" },
	[975] = { [974] = "", [964] = "", [985] = "", [965] = "", [963] = "", [976] = "", [986] = "", [987] = "" },
	[976] = { [965] = "", [964] = "", [986] = "", [988] = "", [975] = "", [977] = "", [966] = "", [987] = "" },
	[977] = { [965] = "", [976] = "", [978] = "", [988] = "", [967] = "", [989] = "", [966] = "", [987] = "" },
	[978] = { [989] = "", [990] = "", [988] = "", [979] = "", [968] = "", [966] = "", [967] = "", [977] = "" },
	[979] = { [989] = "", [978] = "", [990] = "", [967] = "", [968] = "" },
	[980] = { [969] = "", [992] = "", [981] = "", [991] = "", [970] = "" },
	[981] = { [969] = "", [992] = "", [991] = "", [971] = "", [980] = "", [993] = "", [982] = "", [970] = "" },
	[982] = { [970] = "", [993] = "", [994] = "", [981] = "", [992] = "", [972] = "", [971] = "", [983] = "" },
	[983] = { [993] = "", [972] = "", [994] = "", [995] = "", [971] = "", [984] = "", [982] = "", [973] = "" },
	[984] = { [974] = "", [972] = "", [994] = "", [983] = "", [996] = "", [985] = "", [995] = "", [973] = "" },
	[985] = { [974] = "", [995] = "", [997] = "", [996] = "", [975] = "", [986] = "", [984] = "", [973] = "" },
	[986] = { [974] = "", [998] = "", [996] = "", [997] = "", [975] = "", [976] = "", [987] = "", [985] = "" },
	[987] = { [997] = "", [998] = "", [976] = "", [988] = "", [975] = "", [999] = "", [986] = "", [977] = "" },
	[988] = { [989] = "", [976] = "", [998] = "", [978] = "", [987] = "", [999] = "", [1000] = "", [977] = "" },
	[989] = { [990] = "", [978] = "", [979] = "", [988] = "", [1001] = "", [999] = "", [1000] = "", [977] = "" },
	[990] = { [989] = "", [978] = "", [3179] = "", [979] = "", [3178] = "", [1000] = "", [1001] = "" },
	[991] = { [1003] = "", [992] = "", [981] = "", [980] = "" },
	[992] = { [1003] = "", [993] = "", [982] = "", [981] = "", [980] = "", [1004] = "", [991] = "" },
	[993] = { [1003] = "", [992] = "", [994] = "", [981] = "", [983] = "", [1004] = "", [982] = "", [1005] = "" },
	[994] = { [995] = "", [993] = "", [1006] = "", [983] = "", [984] = "", [1004] = "", [982] = "", [1005] = "" },
	[995] = { [985] = "", [1005] = "", [994] = "", [983] = "", [1006] = "", [996] = "", [984] = "", [1007] = "" },
	[996] = { [1008] = "", [986] = "", [1006] = "", [995] = "", [997] = "", [1007] = "", [984] = "", [985] = "" },
	[997] = { [1008] = "", [998] = "", [1007] = "", [996] = "", [987] = "", [1009] = "", [986] = "", [985] = "" },
	[998] = { [1008] = "", [1009] = "", [988] = "", [997] = "", [1010] = "", [999] = "", [986] = "", [987] = "" },
	[999] = { [1011] = "", [998] = "", [1009] = "", [988] = "", [989] = "", [1010] = "", [1000] = "", [987] = "" },
	[1000] = { [1011] = "", [990] = "", [1010] = "", [988] = "", [1001] = "", [999] = "", [1012] = "", [989] = "" },
	[1001] = { [989] = "", [990] = "", [3179] = "", [3178] = "", [1011] = "", [1012] = "", [1000] = "" },
	[1003] = { [1015] = "", [992] = "", [993] = "", [1004] = "", [991] = "" },
	[1004] = { [1015] = "", [993] = "", [994] = "", [1016] = "", [1005] = "", [1003] = "", [992] = "" },
	[1005] = { [1015] = "", [993] = "", [994] = "", [1016] = "", [995] = "", [1004] = "", [1017] = "", [1006] = "" },
	[1006] = { [1016] = "", [1005] = "", [994] = "", [995] = "", [996] = "", [1018] = "", [1017] = "", [1007] = "" },
	[1007] = { [1008] = "", [1018] = "", [1006] = "", [995] = "", [997] = "", [1019] = "", [1017] = "", [996] = "" },
	[1008] = { [1019] = "", [1009] = "", [1018] = "", [996] = "", [998] = "", [1020] = "", [997] = "", [1007] = "" },
	[1009] = { [1020] = "", [998] = "", [1019] = "", [997] = "", [1021] = "", [999] = "", [1010] = "", [1008] = "" },
	[1010] = { [1021] = "", [1009] = "", [1020] = "", [1011] = "", [1022] = "", [999] = "", [1000] = "", [998] = "" },
	[1011] = { [1023] = "", [1010] = "", [1021] = "", [1001] = "", [1012] = "", [999] = "", [1000] = "", [1022] = "" },
	[1012] = { [1023] = "", [1022] = "", [3179] = "", [1001] = "", [3178] = "", [1000] = "", [1011] = "" },
	[1015] = { [1003] = "", [1016] = "", [1004] = "", [1005] = "", [3419] = "Jump" },
	[1016] = { [1015] = "", [1005] = "", [1006] = "", [3424] = "", [1004] = "", [1017] = "" },
	[1017] = { [1005] = "", [1006] = "", [1016] = "", [3424] = "", [3423] = "", [1018] = "", [1007] = "" },
	[1018] = { [1019] = "", [1006] = "", [3424] = "", [3422] = "", [1008] = "", [1017] = "", [1007] = "" },
	[1019] = { [1020] = "", [1009] = "", [1018] = "", [3429] = "", [1008] = "", [1007] = "" },
	[1020] = { [1019] = "", [1009] = "", [3429] = "", [3426] = "", [1010] = "", [1008] = "", [1021] = "" },
	[1021] = { [1020] = "", [1010] = "", [1011] = "", [1009] = "", [1022] = "" },
	[1022] = { [1021] = "", [1010] = "", [1011] = "", [1012] = "", [1023] = "" },
	[1023] = { [1011] = "", [1022] = "", [1012] = "" },
	[1027] = { [1034] = "", [1028] = "", [1033] = "", [1032] = "" },
	[1028] = { [1035] = "", [1027] = "", [1033] = "", [1034] = "", [1029] = "" },
	[1029] = { [1035] = "", [1028] = "", [1034] = "" },
	[1030] = { [1037] = "", [1036] = "", [1031] = "" },
	[1031] = { [1032] = "", [1036] = "", [1037] = "", [1038] = "", [1030] = "" },
	[1032] = { [1037] = "", [1039] = "", [1031] = "", [1027] = "", [1033] = "", [1038] = "" },
	[1033] = { [1032] = "", [1039] = "", [1038] = "", [1027] = "", [1040] = "", [1028] = "", [1034] = "" },
	[1034] = { [1035] = "", [1028] = "", [1039] = "", [1029] = "", [1027] = "", [1033] = "", [1040] = "", [1041] = "" },
	[1035] = { [1034] = "", [1028] = "", [1040] = "", [1041] = "", [1029] = "" },
	[1036] = { [3396] = "", [1031] = "", [1037] = "", [1030] = "" },
	[1037] = { [1032] = "", [1038] = "", [1031] = "", [1036] = "", [1030] = "" },
	[1038] = { [1032] = "", [1039] = "", [1031] = "", [1037] = "", [1033] = "" },
	[1039] = { [1032] = "", [1034] = "", [1038] = "", [1040] = "", [1033] = "" },
	[1040] = { [1034] = "", [1039] = "", [1041] = "", [1035] = "", [1033] = "" },
	[1041] = { [1034] = "", [1040] = "", [1035] = "" },
	[1048] = { [1049] = "", [1060] = "", [1059] = "" },
	[1049] = { [1060] = "", [1050] = "", [1059] = "", [1048] = "", [1061] = "" },
	[1050] = { [1060] = "", [1062] = "", [1051] = "", [1049] = "", [1061] = "" },
	[1051] = { [1050] = "", [1063] = "", [1062] = "", [1052] = "", [1061] = "" },
	[1052] = { [1064] = "", [1053] = "", [1063] = "", [1051] = "", [1062] = "" },
	[1053] = { [1064] = "", [1052] = "", [1063] = "", [1054] = "", [1065] = "" },
	[1054] = { [1055] = "", [1064] = "", [1053] = "", [1066] = "", [1065] = "" },
	[1055] = { [1054] = "", [1066] = "", [1067] = "", [1056] = "", [1065] = "" },
	[1056] = { [1055] = "", [1057] = "", [1066] = "", [1068] = "", [1067] = "" },
	[1057] = { [1067] = "", [1069] = "", [1068] = "", [1058] = "", [1056] = "" },
	[1058] = { [1068] = "", [1069] = "", [1057] = "" },
	[1059] = { [1070] = "", [1048] = "", [1071] = "", [1049] = "", [1060] = "" },
	[1060] = { [1070] = "", [1050] = "", [1048] = "", [1071] = "", [1072] = "", [1049] = "", [1061] = "", [1059] = "" },
	[1061] = { [1071] = "", [1051] = "", [1060] = "", [1050] = "", [1073] = "", [1049] = "", [1062] = "", [1072] = "" },
	[1062] = { [1072] = "", [1052] = "", [1073] = "", [1050] = "", [1063] = "", [1051] = "", [1074] = "", [1061] = "" },
	[1063] = { [1073] = "", [1053] = "", [1064] = "", [1052] = "", [1075] = "", [1051] = "", [1074] = "", [1062] = "" },
	[1064] = { [1074] = "", [1076] = "", [1075] = "", [1052] = "", [1063] = "", [1053] = "", [1054] = "", [1065] = "" },
	[1065] = { [1055] = "", [1076] = "", [1064] = "", [1053] = "", [1066] = "", [1077] = "", [1054] = "", [1075] = "" },
	[1066] = { [1055] = "", [1076] = "", [1056] = "", [1067] = "", [1078] = "", [1077] = "", [1054] = "", [1065] = "" },
	[1067] = { [1055] = "", [1077] = "", [1079] = "", [1057] = "", [1066] = "", [1068] = "", [1056] = "", [1078] = "" },
	[1068] = { [1067] = "", [1058] = "", [1079] = "", [1057] = "", [1078] = "", [1069] = "", [1056] = "", [1080] = "" },
	[1069] = { [1079] = "", [1057] = "", [1068] = "", [1058] = "", [1080] = "" },
	[1070] = { [1081] = "", [1071] = "", [1082] = "", [1060] = "", [1059] = "" },
	[1071] = { [1070] = "", [1081] = "", [1060] = "", [1072] = "", [1061] = "", [1082] = "", [1083] = "", [1059] = "" },
	[1072] = { [1083] = "", [1082] = "", [1060] = "", [1071] = "", [1084] = "", [1062] = "", [1073] = "", [1061] = "" },
	[1073] = { [1083] = "", [1085] = "", [1084] = "", [1072] = "", [1063] = "", [1062] = "", [1074] = "", [1061] = "" },
	[1074] = { [1084] = "", [1085] = "", [1075] = "", [1073] = "", [1063] = "", [1062] = "", [1064] = "", [1086] = "" },
	[1075] = { [1085] = "", [1076] = "", [1064] = "", [1086] = "", [1063] = "", [1087] = "", [1074] = "", [1065] = "" },
	[1076] = { [1088] = "", [1087] = "", [1064] = "", [1086] = "", [1066] = "", [1077] = "", [1075] = "", [1065] = "" },
	[1077] = { [1087] = "", [1076] = "", [1078] = "", [1089] = "", [1066] = "", [1088] = "", [1067] = "", [1065] = "" },
	[1078] = { [1088] = "", [1068] = "", [1079] = "", [1089] = "", [1066] = "", [1077] = "", [1067] = "", [1090] = "" },
	[1079] = { [1067] = "", [1069] = "", [1091] = "", [1089] = "", [1078] = "", [1068] = "", [1090] = "", [1080] = "" },
	[1080] = { [1079] = "", [1090] = "", [1068] = "", [1069] = "", [1091] = "" },
	[1081] = { [1070] = "", [1071] = "", [1082] = "", [1093] = "", [1092] = "" },
	[1082] = { [1070] = "", [1092] = "", [1081] = "", [1071] = "", [1072] = "", [1094] = "", [1083] = "", [1093] = "" },
	[1083] = { [1093] = "", [1073] = "", [1094] = "", [1071] = "", [1072] = "", [1082] = "", [1084] = "", [1095] = "" },
	[1084] = { [1083] = "", [1085] = "", [1094] = "", [1072] = "", [1096] = "", [1073] = "", [1074] = "", [1095] = "" },
	[1085] = { [1084] = "", [1097] = "", [1075] = "", [1073] = "", [1096] = "", [1086] = "", [1074] = "", [1095] = "" },
	[1086] = { [1096] = "", [1085] = "", [1075] = "", [1076] = "", [1097] = "", [1098] = "", [1074] = "", [1087] = "" },
	[1087] = { [1097] = "", [1076] = "", [1075] = "", [1086] = "", [1098] = "", [1088] = "", [1077] = "", [1099] = "" },
	[1088] = { [1098] = "", [1076] = "", [1099] = "", [1089] = "", [1078] = "", [1077] = "", [1100] = "", [1087] = "" },
	[1089] = { [1099] = "", [1079] = "", [1101] = "", [1090] = "", [1078] = "", [1088] = "", [1100] = "", [1077] = "" },
	[1090] = { [1100] = "", [1101] = "", [1079] = "", [1089] = "", [1078] = "", [1091] = "", [1102] = "", [1080] = "" },
	[1091] = { [1079] = "", [1101] = "", [1102] = "", [1090] = "", [1080] = "" },
	[1092] = { [1081] = "", [1082] = "", [1093] = "" },
	[1093] = { [1083] = "", [1081] = "", [1094] = "", [1082] = "", [1092] = "" },
	[1094] = { [1083] = "", [1084] = "", [1082] = "", [1095] = "", [1093] = "" },
	[1095] = { [1083] = "", [1085] = "", [1094] = "", [1084] = "", [1096] = "" },
	[1096] = { [1085] = "", [1086] = "", [1084] = "", [1097] = "", [1095] = "" },
	[1097] = { [1087] = "", [1086] = "", [1096] = "", [1098] = "", [1085] = "" },
	[1098] = { [1087] = "", [1099] = "", [1086] = "", [1097] = "", [1088] = "", [1110] = "" },
	[1099] = { [1087] = "", [1110] = "", [1089] = "", [1098] = "", [1088] = "", [1100] = "", [1111] = "" },
	[1100] = { [1110] = "", [1101] = "", [1099] = "", [1089] = "", [1112] = "", [1088] = "", [1090] = "", [1111] = "" },
	[1101] = { [1102] = "", [1113] = "", [1111] = "", [1089] = "", [1112] = "", [1091] = "", [1090] = "", [1100] = "" },
	[1102] = { [1113] = "", [1101] = "", [1112] = "", [1091] = "", [1090] = "", [3433] = "" },
	[1110] = { [1100] = "", [1099] = "", [1122] = "", [1098] = "", [1121] = "", [3464] = "Jump", [1111] = "" },
	[1111] = { [1122] = "", [1101] = "", [1099] = "", [1123] = "", [1112] = "", [1121] = "", [1100] = "", [1110] = "" },
	[1112] = { [1122] = "", [1113] = "", [1101] = "", [1102] = "", [1123] = "", [1124] = "", [1100] = "", [1111] = "" },
	[1113] = { [3433] = "", [1101] = "", [3431] = "", [1112] = "", [1124] = "", [1102] = "", [1123] = "" },
	[1121] = { [1133] = "", [1110] = "", [1111] = "", [1122] = "", [3464] = "Jump", [1132] = "" },
	[1122] = { [1134] = "", [1111] = "", [1110] = "", [1112] = "", [1123] = "", [1121] = "", [1133] = "", [1132] = "" },
	[1123] = { [1134] = "", [1113] = "", [1111] = "", [1135] = "", [1112] = "", [1124] = "", [1122] = "", [1133] = "" },
	[1124] = { [1134] = "", [1113] = "", [1135] = "", [1123] = "", [3431] = "", [3433] = "", [1112] = "" },
	[1132] = { [1143] = "", [1133] = "", [3464] = "Jump", [1121] = "", [1122] = "", [1144] = "" },
	[1133] = { [1134] = "", [1143] = "", [1145] = "", [1144] = "", [1123] = "", [1121] = "", [1122] = "", [1132] = "" },
	[1134] = { [1144] = "", [1145] = "", [1133] = "", [1135] = "", [1123] = "", [1124] = "", [1122] = "", [1146] = "" },
	[1135] = { [1134] = "", [1145] = "", [3433] = "", [1123] = "", [1124] = "", [3431] = "", [1146] = "" },
	[1143] = { [1154] = "", [1153] = "", [1133] = "", [3464] = "Jump", [1155] = "", [1144] = "", [1132] = "" },
	[1144] = { [1134] = "", [1143] = "", [1133] = "", [1154] = "", [1156] = "", [1155] = "", [1145] = "", [1132] = "" },
	[1145] = { [1134] = "", [1155] = "", [1133] = "", [1157] = "", [1135] = "", [1156] = "", [1144] = "", [1146] = "" },
	[1146] = { [1134] = "", [1145] = "", [1135] = "", [1156] = "", [3431] = "", [1157] = "" },
	[1147] = { [1159] = "", [1158] = "", [1148] = "" },
	[1148] = { [1147] = "", [1149] = "", [1158] = "", [1160] = "", [1159] = "" },
	[1149] = { [1150] = "", [1159] = "", [1160] = "", [1148] = "", [1161] = "" },
	[1150] = { [1161] = "", [1162] = "", [1160] = "", [1151] = "", [1149] = "" },
	[1151] = { [1150] = "", [1163] = "", [1152] = "", [1161] = "", [1162] = "" },
	[1152] = { [1163] = "", [1162] = "", [1151] = "", [1164] = "", [1153] = "" },
	[1153] = { [1164] = "", [1165] = "", [1152] = "", [1163] = "", [1143] = "", [1154] = "" },
	[1154] = { [1164] = "", [1153] = "", [1165] = "", [1143] = "", [1155] = "", [1144] = "", [1166] = "" },
	[1155] = { [1154] = "", [1143] = "", [1145] = "", [1165] = "", [1167] = "", [1156] = "", [1144] = "", [1166] = "" },
	[1156] = { [1167] = "", [1166] = "", [1145] = "", [1157] = "", [1168] = "", [1155] = "", [1144] = "", [1146] = "" },
	[1157] = { [1167] = "", [1145] = "", [1168] = "", [1156] = "", [3431] = "", [1146] = "" },
	[1158] = { [1169] = "", [1159] = "", [1170] = "", [1148] = "", [1147] = "" },
	[1159] = { [1169] = "", [1147] = "", [1149] = "", [1158] = "", [1160] = "", [1148] = "", [1171] = "", [1170] = "" },
	[1160] = { [1150] = "", [1159] = "", [1172] = "", [1170] = "", [1161] = "", [1148] = "", [1149] = "", [1171] = "" },
	[1161] = { [1171] = "", [1150] = "", [1172] = "", [1173] = "", [1160] = "", [1151] = "", [1149] = "", [1162] = "" },
	[1162] = { [1174] = "", [1161] = "", [1163] = "", [1152] = "", [1172] = "", [1151] = "", [1173] = "", [1150] = "" },
	[1163] = { [1174] = "", [1162] = "", [1175] = "", [1152] = "", [1173] = "", [1151] = "", [1153] = "", [1164] = "" },
	[1164] = { [1154] = "", [1153] = "", [1163] = "", [1152] = "", [1176] = "", [1174] = "", [1165] = "", [1175] = "" },
	[1165] = { [1154] = "", [1164] = "", [1175] = "", [1177] = "", [1176] = "", [1155] = "", [1153] = "", [1166] = "" },
	[1166] = { [1154] = "", [1178] = "", [1165] = "", [1156] = "", [1176] = "", [1155] = "", [1167] = "", [1177] = "" },
	[1167] = { [1177] = "", [1179] = "", [1178] = "", [1168] = "", [1157] = "", [1155] = "", [1156] = "", [1166] = "" },
	[1168] = { [1167] = "", [1179] = "", [1178] = "", [1157] = "", [1156] = "" },
	[1169] = { [1159] = "", [1158] = "", [1181] = "", [1170] = "", [1180] = "" },
	[1170] = { [1169] = "", [1159] = "", [1180] = "", [1158] = "", [1181] = "", [1160] = "", [1171] = "", [1182] = "" },
	[1171] = { [1181] = "", [1159] = "", [1172] = "", [1170] = "", [1160] = "", [1161] = "", [1183] = "", [1182] = "" },
	[1172] = { [1182] = "", [1161] = "", [1184] = "", [1162] = "", [1160] = "", [1173] = "", [1171] = "", [1183] = "" },
	[1173] = { [1174] = "", [1162] = "", [1172] = "", [1161] = "", [1163] = "", [1185] = "", [1184] = "", [1183] = "" },
	[1174] = { [1185] = "", [1173] = "", [1163] = "", [1184] = "", [1164] = "", [1175] = "", [1186] = "", [1162] = "" },
	[1175] = { [1174] = "", [1164] = "", [1163] = "", [1185] = "", [1176] = "", [1165] = "", [1186] = "", [1187] = "" },
	[1176] = { [1187] = "", [1164] = "", [1175] = "", [1188] = "", [1166] = "", [1165] = "", [1186] = "", [1177] = "" },
	[1177] = { [1167] = "", [1187] = "", [1165] = "", [1188] = "", [1176] = "", [1189] = "", [1178] = "", [1166] = "" },
	[1178] = { [1167] = "", [1179] = "", [1189] = "", [1168] = "", [1188] = "", [1177] = "", [1190] = "", [1166] = "" },
	[1179] = { [1167] = "", [1178] = "", [1168] = "", [1190] = "", [1189] = "" },
	[1180] = { [1169] = "", [1192] = "", [1170] = "", [1181] = "", [1191] = "" },
	[1181] = { [1169] = "", [1192] = "", [1191] = "", [1170] = "", [1193] = "", [1182] = "", [1171] = "", [1180] = "" },
	[1182] = { [1192] = "", [1194] = "", [1172] = "", [1170] = "", [1193] = "", [1181] = "", [1171] = "", [1183] = "" },
	[1183] = { [1195] = "", [1194] = "", [1172] = "", [1173] = "", [1193] = "", [1184] = "", [1171] = "", [1182] = "" },
	[1184] = { [1185] = "", [1173] = "", [1172] = "", [1194] = "", [1174] = "", [1196] = "", [1195] = "", [1183] = "" },
	[1185] = { [1196] = "", [1173] = "", [1184] = "", [1195] = "", [1197] = "", [1175] = "", [1186] = "", [1174] = "" },
	[1186] = { [1185] = "", [1196] = "", [1175] = "", [1176] = "", [1197] = "", [1198] = "", [1187] = "", [1174] = "" },
	[1187] = { [1197] = "", [1199] = "", [1175] = "", [1188] = "", [1176] = "", [1198] = "", [1186] = "", [1177] = "" },
	[1188] = { [1198] = "", [1199] = "", [1187] = "", [1178] = "", [1176] = "", [1200] = "", [1189] = "", [1177] = "" },
	[1189] = { [1199] = "", [1179] = "", [1178] = "", [1188] = "", [1201] = "", [1200] = "", [1190] = "", [1177] = "" },
	[1190] = { [1179] = "", [1189] = "", [1201] = "", [1200] = "", [1178] = "" },
	[1191] = { [1181] = "", [1192] = "", [1180] = "" },
	[1192] = { [1191] = "", [1193] = "", [1182] = "", [1181] = "", [1180] = "" },
	[1193] = { [1194] = "", [1181] = "", [1183] = "", [1192] = "", [1182] = "" },
	[1194] = { [1195] = "", [1184] = "", [1193] = "", [1183] = "", [1182] = "" },
	[1195] = { [1196] = "", [1194] = "", [1184] = "", [1185] = "", [1183] = "" },
	[1196] = { [1185] = "", [1195] = "", [1184] = "", [1197] = "", [1186] = "" },
	[1197] = { [1196] = "", [1198] = "", [1187] = "", [1186] = "", [1185] = "" },
	[1198] = { [1199] = "", [1187] = "", [1188] = "", [1197] = "", [1186] = "" },
	[1199] = { [1187] = "", [1188] = "", [1200] = "", [1189] = "", [1198] = "" },
	[1200] = { [1199] = "", [1189] = "", [1188] = "", [1201] = "", [1190] = "" },
	[1201] = { [3435] = "", [1200] = "", [1190] = "", [1189] = "" },
	[1202] = { [1214] = "", [1203] = "", [1213] = "" },
	[1203] = { [1204] = "", [1214] = "", [1213] = "", [1202] = "", [1215] = "" },
	[1204] = { [1205] = "", [1216] = "", [1214] = "", [1203] = "", [1215] = "" },
	[1205] = { [1217] = "", [1216] = "", [1206] = "", [1204] = "", [1215] = "" },
	[1206] = { [1218] = "", [1217] = "", [1205] = "", [1216] = "", [1207] = "" },
	[1207] = { [1218] = "", [1219] = "", [1217] = "", [1206] = "", [1208] = "" },
	[1208] = { [1220] = "", [1219] = "", [1209] = "", [2717] = "", [1218] = "", [2716] = "", [1207] = "" },
	[1209] = { [1220] = "", [1221] = "", [2718] = "", [1210] = "", [2717] = "", [2716] = "", [1208] = "", [1219] = "" },
	[1210] = { [1220] = "", [1221] = "", [1209] = "", [1211] = "", [2718] = "", [2717] = "", [1222] = "" },
	[1211] = { [1223] = "", [1221] = "", [1210] = "", [1222] = "" },
	[1213] = { [1225] = "", [1224] = "", [1214] = "", [1203] = "", [1202] = "" },
	[1214] = { [1225] = "", [1224] = "", [1204] = "", [1226] = "", [1203] = "", [1213] = "", [1202] = "", [1215] = "" },
	[1215] = { [1225] = "", [1205] = "", [1204] = "", [1214] = "", [1203] = "", [1216] = "", [1227] = "", [1226] = "" },
	[1216] = { [1226] = "", [1204] = "", [1205] = "", [1228] = "", [1217] = "", [1206] = "", [1227] = "", [1215] = "" },
	[1217] = { [1218] = "", [1227] = "", [1205] = "", [1216] = "", [1206] = "", [1207] = "", [1228] = "" },
	[1218] = { [1219] = "", [1217] = "", [1208] = "", [1206] = "", [1207] = "", [1228] = "" },
	[1219] = { [1218] = "", [1209] = "", [1208] = "", [1220] = "", [1207] = "", [1231] = "" },
	[1220] = { [1232] = "", [1219] = "", [1209] = "", [1210] = "", [1221] = "", [1208] = "", [1231] = "" },
	[1221] = { [1220] = "", [1231] = "", [1209] = "", [1210] = "", [1233] = "", [1211] = "", [1232] = "", [1222] = "" },
	[1222] = { [1232] = "", [1221] = "", [1211] = "", [1210] = "", [1233] = "", [1234] = "", [1223] = "" },
	[1223] = { [1211] = "", [1233] = "", [1234] = "", [1222] = "" },
	[1224] = { [1225] = "", [1236] = "", [1214] = "", [1213] = "", [1235] = "" },
	[1225] = { [1235] = "", [1224] = "", [1214] = "", [1215] = "", [1237] = "", [1213] = "", [1236] = "", [1226] = "" },
	[1226] = { [1225] = "", [1236] = "", [1214] = "", [1238] = "", [1216] = "", [1237] = "", [1227] = "", [1215] = "" },
	[1227] = { [1238] = "", [1228] = "", [1217] = "", [1226] = "", [1216] = "", [1237] = "", [1239] = "", [1215] = "" },
	[1228] = { [1218] = "", [1238] = "", [1217] = "", [1240] = "", [1216] = "", [1227] = "", [1239] = "" },
	[1231] = { [1220] = "", [1219] = "", [1232] = "", [1221] = "", [1241] = "", [1243] = "", [1242] = "" },
	[1232] = { [1220] = "", [1221] = "", [1242] = "", [1222] = "", [1243] = "", [1244] = "", [1233] = "", [1231] = "" },
	[1233] = { [1243] = "", [1221] = "", [1232] = "", [1223] = "", [1245] = "", [1244] = "", [1234] = "", [1222] = "" },
	[1234] = { [869] = "", [1223] = "", [1245] = "", [1244] = "", [1233] = "", [1222] = "" },
	[1235] = { [1225] = "", [1236] = "", [1246] = "", [1224] = "", [1247] = "" },
	[1236] = { [1225] = "", [1247] = "", [1224] = "", [1226] = "", [1246] = "", [1237] = "", [1248] = "", [1235] = "" },
	[1237] = { [1225] = "", [1236] = "", [1249] = "", [1247] = "", [1227] = "", [1238] = "", [1248] = "", [1226] = "" },
	[1238] = { [1248] = "", [1228] = "", [1249] = "", [1239] = "", [1250] = "", [1237] = "", [1227] = "", [1226] = "" },
	[1239] = { [1238] = "", [1249] = "", [1240] = "", [1250] = "", [1251] = "", [1227] = "", [1228] = "" },
	[1240] = { [1251] = "", [1250] = "", [1252] = "", [1241] = "", [1239] = "", [1228] = "" },
	[1241] = { [1253] = "", [1251] = "", [1240] = "", [1252] = "", [1242] = "", [1231] = "" },
	[1242] = { [1253] = "", [1252] = "", [1232] = "", [1243] = "", [1241] = "", [1254] = "", [1231] = "" },
	[1243] = { [1253] = "", [1233] = "", [1232] = "", [1255] = "", [1242] = "", [1244] = "", [1254] = "", [1231] = "" },
	[1244] = { [1256] = "", [1245] = "", [1232] = "", [1234] = "", [1243] = "", [1255] = "", [1254] = "", [1233] = "" },
	[1245] = { [1256] = "", [873] = "", [869] = "", [1233] = "", [1244] = "", [1255] = "", [1234] = "" },
	[1246] = { [1257] = "", [1247] = "", [1236] = "", [1258] = "", [1235] = "" },
	[1247] = { [1257] = "", [1236] = "", [1237] = "", [1259] = "", [1246] = "", [1258] = "", [1248] = "", [1235] = "" },
	[1248] = { [1238] = "", [1247] = "", [1249] = "", [1258] = "", [1236] = "", [1237] = "", [1260] = "", [1259] = "" },
	[1249] = { [1238] = "", [1248] = "", [1239] = "", [1261] = "", [1250] = "", [1237] = "", [1260] = "", [1259] = "" },
	[1250] = { [1238] = "", [1260] = "", [1249] = "", [1240] = "", [1251] = "", [1261] = "", [1239] = "", [1262] = "" },
	[1251] = { [1261] = "", [1252] = "", [1240] = "", [1263] = "", [1250] = "", [1241] = "", [1239] = "", [1262] = "" },
	[1252] = { [1251] = "", [1253] = "", [1240] = "", [1242] = "", [1263] = "", [1241] = "", [1264] = "", [1262] = "" },
	[1253] = { [1263] = "", [1243] = "", [1265] = "", [1242] = "", [1252] = "", [1264] = "", [1254] = "", [1241] = "" },
	[1254] = { [1253] = "", [1264] = "", [1244] = "", [1265] = "", [1242] = "", [1255] = "", [1243] = "", [1266] = "" },
	[1255] = { [1256] = "", [1265] = "", [1245] = "", [1267] = "", [1243] = "", [1244] = "", [1254] = "", [1266] = "" },
	[1256] = { [873] = "", [877] = "", [869] = "", [1267] = "", [1245] = "", [1255] = "", [1244] = "", [1266] = "" },
	[1257] = { [1247] = "", [1246] = "", [1258] = "", [1269] = "", [1268] = "" },
	[1258] = { [1247] = "", [1257] = "", [1248] = "", [1270] = "", [1246] = "", [1268] = "", [1269] = "", [1259] = "" },
	[1259] = { [1271] = "", [1247] = "", [1249] = "", [1270] = "", [1269] = "", [1258] = "", [1248] = "", [1260] = "" },
	[1260] = { [1271] = "", [1272] = "", [1249] = "", [1270] = "", [1250] = "", [1261] = "", [1248] = "", [1259] = "" },
	[1261] = { [1272] = "", [1271] = "", [1249] = "", [1251] = "", [1250] = "", [1273] = "", [1260] = "", [1262] = "" },
	[1262] = { [1251] = "", [1272] = "", [1252] = "", [1263] = "", [1250] = "", [1261] = "", [1274] = "", [1273] = "" },
	[1263] = { [1251] = "", [1273] = "", [1253] = "", [1275] = "", [1252] = "", [1264] = "", [1274] = "", [1262] = "" },
	[1264] = { [1253] = "", [1274] = "", [1265] = "", [1276] = "", [1252] = "", [1275] = "", [1254] = "", [1263] = "" },
	[1265] = { [1253] = "", [1277] = "", [1275] = "", [1255] = "", [1276] = "", [1264] = "", [1254] = "", [1266] = "" },
	[1266] = { [1256] = "", [1277] = "", [1276] = "", [1267] = "", [1265] = "", [1255] = "", [1254] = "", [1278] = "" },
	[1267] = { [1256] = "", [1277] = "", [873] = "", [877] = "", [1278] = "", [1255] = "", [881] = "", [1266] = "" },
	[1268] = { [1257] = "", [1280] = "", [1258] = "", [1269] = "", [1279] = "" },
	[1269] = { [1279] = "", [1257] = "", [1259] = "", [1270] = "", [1280] = "", [1258] = "", [1268] = "", [1281] = "" },
	[1270] = { [1271] = "", [1281] = "", [1260] = "", [1282] = "", [1280] = "", [1258] = "", [1269] = "", [1259] = "" },
	[1271] = { [1272] = "", [1281] = "", [1261] = "", [1270] = "", [1283] = "", [1282] = "", [1260] = "", [1259] = "" },
	[1272] = { [1271] = "", [1282] = "", [1262] = "", [1284] = "", [1260] = "", [1261] = "", [1283] = "", [1273] = "" },
	[1273] = { [1272] = "", [1285] = "", [1283] = "", [1284] = "", [1263] = "", [1261] = "", [1274] = "", [1262] = "" },
	[1274] = { [1286] = "", [1285] = "", [1264] = "", [1284] = "", [1263] = "", [1275] = "", [1273] = "", [1262] = "" },
	[1275] = { [1286] = "", [1285] = "", [1265] = "", [1287] = "", [1263] = "", [1264] = "", [1274] = "", [1276] = "" },
	[1276] = { [1286] = "", [1277] = "", [1264] = "", [1288] = "", [1265] = "", [1275] = "", [1287] = "", [1266] = "" },
	[1277] = { [1287] = "", [1289] = "", [1278] = "", [1267] = "", [1276] = "", [1265] = "", [1288] = "", [1266] = "" },
	[1278] = { [885] = "", [1277] = "", [881] = "", [1267] = "", [877] = "", [1289] = "", [1288] = "", [1266] = "" },
	[1279] = { [1291] = "", [1290] = "", [1280] = "", [1268] = "", [1269] = "" },
	[1280] = { [1291] = "", [1290] = "", [1292] = "", [1270] = "", [1281] = "", [1268] = "", [1269] = "", [1279] = "" },
	[1281] = { [1292] = "", [1291] = "", [1271] = "", [1270] = "", [1280] = "", [1282] = "", [1269] = "" },
	[1282] = { [1272] = "", [1270] = "", [1294] = "", [1271] = "", [1283] = "", [1281] = "" },
	[1283] = { [1271] = "", [1273] = "", [1284] = "", [1272] = "", [1282] = "", [1294] = "", [1295] = "" },
	[1284] = { [1272] = "", [1285] = "", [1294] = "", [1274] = "", [1296] = "", [1295] = "", [1283] = "", [1273] = "" },
	[1285] = { [1296] = "", [1295] = "", [1286] = "", [1284] = "", [1297] = "", [1275] = "", [1274] = "", [1273] = "" },
	[1286] = { [1298] = "", [1285] = "", [1296] = "", [1297] = "", [1276] = "", [1275] = "", [1274] = "", [1287] = "" },
	[1287] = { [1286] = "", [1277] = "", [1299] = "", [1297] = "", [1276] = "", [1275] = "", [1288] = "", [1298] = "" },
	[1288] = { [1298] = "", [1277] = "", [1278] = "", [1300] = "", [1276] = "", [1299] = "", [1287] = "", [1289] = "" },
	[1289] = { [889] = "", [1277] = "", [1288] = "", [881] = "", [1278] = "", [1299] = "", [1300] = "", [885] = "" },
	[1290] = { [1291] = "", [1302] = "", [1280] = "", [1301] = "", [1279] = "" },
	[1291] = { [1292] = "", [1302] = "", [1301] = "", [1290] = "", [1280] = "", [1281] = "", [1303] = "", [1279] = "" },
	[1292] = { [1291] = "", [1302] = "", [1304] = "", [1280] = "", [1303] = "", [1281] = "" },
	[1294] = { [1304] = "", [1306] = "", [1284] = "", [1283] = "", [1282] = "", [1305] = "", [1295] = "" },
	[1295] = { [1306] = "", [1285] = "", [1305] = "", [1284] = "", [1307] = "", [1296] = "", [1283] = "", [1294] = "" },
	[1296] = { [1307] = "", [1285] = "", [1306] = "", [1284] = "", [1286] = "", [1308] = "", [1297] = "", [1295] = "" },
	[1297] = { [1296] = "", [1308] = "", [1307] = "", [1286] = "", [1309] = "", [1298] = "", [1287] = "", [1285] = "" },
	[1298] = { [1286] = "", [1309] = "", [1310] = "", [1297] = "", [1308] = "", [1299] = "", [1287] = "", [1288] = "" },
	[1299] = { [1298] = "", [1289] = "", [1310] = "", [1309] = "", [1311] = "", [1300] = "", [1287] = "", [1288] = "" },
	[1300] = { [893] = "", [1289] = "", [1310] = "", [889] = "", [1311] = "", [1299] = "", [1288] = "", [885] = "" },
	[1301] = { [1291] = "", [1302] = "", [1313] = "", [1290] = "", [1312] = "" },
	[1302] = { [1291] = "", [1301] = "", [1313] = "", [1290] = "", [1314] = "", [1292] = "", [1303] = "", [1312] = "" },
	[1303] = { [1291] = "", [1302] = "", [1313] = "", [1315] = "", [1292] = "", [1314] = "", [1304] = "" },
	[1304] = { [1292] = "", [1314] = "", [1294] = "", [1315] = "", [1305] = "", [1303] = "", [1316] = "" },
	[1305] = { [1306] = "", [1317] = "", [1295] = "", [1315] = "", [1316] = "", [1294] = "", [1304] = "" },
	[1306] = { [1307] = "", [1316] = "", [1317] = "", [1296] = "", [1318] = "", [1305] = "", [1294] = "", [1295] = "" },
	[1307] = { [1306] = "", [1308] = "", [1317] = "", [1297] = "", [1318] = "", [1296] = "", [1319] = "", [1295] = "" },
	[1308] = { [1307] = "", [1309] = "", [1298] = "", [1297] = "", [1318] = "", [1320] = "", [1319] = "", [1296] = "" },
	[1309] = { [1298] = "", [1320] = "", [1310] = "", [1297] = "", [1299] = "", [1321] = "", [1319] = "", [1308] = "" },
	[1310] = { [1298] = "", [1309] = "", [1320] = "", [1300] = "", [1322] = "", [1321] = "", [1311] = "", [1299] = "" },
	[1311] = { [1321] = "", [893] = "", [1310] = "", [1322] = "", [897] = "", [1299] = "", [1300] = "", [889] = "" },
	[1312] = { [1301] = "", [1313] = "", [1302] = "" },
	[1313] = { [1301] = "", [1303] = "", [1302] = "", [1314] = "", [1312] = "" },
	[1314] = { [1302] = "", [1313] = "", [1315] = "", [1303] = "", [1304] = "" },
	[1315] = { [1305] = "", [1316] = "", [1314] = "", [1303] = "", [1304] = "" },
	[1316] = { [1306] = "", [1317] = "", [1315] = "", [1305] = "", [1304] = "" },
	[1317] = { [1306] = "", [1318] = "", [1307] = "", [1305] = "", [1316] = "" },
	[1318] = { [1306] = "", [1308] = "", [1317] = "", [1319] = "", [1307] = "" },
	[1319] = { [1307] = "", [1320] = "", [2179] = "", [1308] = "", [1318] = "", [2180] = "", [1309] = "", [2820] = "" },
	[1320] = { [2181] = "", [1309] = "", [1310] = "", [2180] = "", [2179] = "", [1321] = "", [1319] = "", [1308] = "" },
	[1321] = { [2182] = "", [1320] = "", [1310] = "", [1311] = "", [2180] = "", [2181] = "", [1322] = "", [1309] = "" },
	[1322] = { [2182] = "", [893] = "", [1310] = "", [2181] = "", [897] = "", [1321] = "", [1311] = "", [901] = "" },
	[1323] = { [1335] = "", [1334] = "", [3608] = "", [3609] = "", [3607] = "", [1324] = "" },
	[1324] = { [1335] = "", [1336] = "", [1334] = "", [1323] = "", [1325] = "" },
	[1325] = { [1324] = "", [1336] = "", [1326] = "", [1335] = "", [1337] = "" },
	[1326] = { [1336] = "", [1327] = "", [1338] = "", [1325] = "", [1337] = "" },
	[1327] = { [1339] = "", [1328] = "", [1326] = "", [1338] = "", [1337] = "" },
	[1328] = { [1329] = "", [1327] = "", [1339] = "", [1338] = "", [1340] = "" },
	[1329] = { [1339] = "", [1328] = "", [1340] = "", [1330] = "", [1341] = "" },
	[1330] = { [1331] = "", [1340] = "", [1329] = "", [1342] = "", [1341] = "" },
	[1331] = { [1330] = "", [1341] = "", [1343] = "", [1332] = "", [1342] = "" },
	[1332] = { [1331] = "", [1333] = "", [1343] = "", [1344] = "", [1342] = "" },
	[1333] = { [1343] = "", [1344] = "", [1332] = "" },
	[1334] = {
		[3608] = "",
		[1345] = "",
		[1323] = "",
		[3609] = "",
		[1346] = "",
		[1335] = "",
		[3611] = "",
		[1324] = "",
		[3610] = "",
	},
	[1335] = { [1324] = "", [1336] = "", [1334] = "", [1345] = "", [1323] = "", [1325] = "", [1346] = "", [1347] = "" },
	[1336] = { [1335] = "", [1346] = "", [1347] = "", [1348] = "", [1326] = "", [1324] = "", [1325] = "", [1337] = "" },
	[1337] = { [1347] = "", [1336] = "", [1349] = "", [1327] = "", [1326] = "", [1338] = "", [1325] = "", [1348] = "" },
	[1338] = { [1339] = "", [1328] = "", [1350] = "", [1327] = "", [1326] = "", [1348] = "", [1349] = "", [1337] = "" },
	[1339] = { [1329] = "", [1328] = "", [1350] = "", [1327] = "", [1349] = "", [1351] = "", [1338] = "", [1340] = "" },
	[1340] = { [1339] = "", [1328] = "", [1350] = "", [1330] = "", [1352] = "", [1329] = "", [1351] = "", [1341] = "" },
	[1341] = { [1329] = "", [1340] = "", [1331] = "", [1330] = "", [1352] = "", [1353] = "", [1351] = "", [1342] = "" },
	[1342] = { [1331] = "", [1352] = "", [1332] = "", [1330] = "", [1353] = "", [1343] = "", [1354] = "", [1341] = "" },
	[1343] = { [1354] = "", [1355] = "", [1333] = "", [1332] = "", [1353] = "", [1344] = "", [1331] = "", [1342] = "" },
	[1344] = { [1354] = "", [1332] = "", [1343] = "", [1333] = "", [1355] = "" },
	[1345] = {
		[3612] = "",
		[1357] = "",
		[1356] = "",
		[1442] = "Jump1",
		[1346] = "",
		[1335] = "",
		[3611] = "",
		[1334] = "",
		[3610] = "",
	},
	[1346] = { [1335] = "", [1357] = "", [1334] = "", [1356] = "", [1336] = "", [1358] = "", [1347] = "", [1345] = "" },
	[1347] = { [1335] = "", [1336] = "", [1359] = "", [1357] = "", [1337] = "", [1346] = "", [1358] = "", [1348] = "" },
	[1348] = { [1360] = "", [1336] = "", [1359] = "", [1358] = "", [1338] = "", [1349] = "", [1347] = "", [1337] = "" },
	[1349] = { [1360] = "", [1359] = "", [1350] = "", [1339] = "", [1361] = "", [1348] = "", [1338] = "", [1337] = "" },
	[1350] = { [1339] = "", [1362] = "", [1360] = "", [1340] = "", [1361] = "", [1351] = "", [1349] = "", [1338] = "" },
	[1351] = { [1339] = "", [1362] = "", [1350] = "", [1340] = "", [1352] = "", [1361] = "", [1341] = "", [1363] = "" },
	[1352] = { [1364] = "", [1362] = "", [1342] = "", [1340] = "", [1353] = "", [1363] = "", [1351] = "", [1341] = "" },
	[1353] = { [1364] = "", [1363] = "", [1354] = "", [1365] = "", [1352] = "", [1343] = "", [1342] = "", [1341] = "" },
	[1354] = { [1364] = "", [1366] = "", [1344] = "", [1365] = "", [1353] = "", [1343] = "", [1355] = "", [1342] = "" },
	[1355] = { [1354] = "", [1366] = "", [1344] = "", [1343] = "", [1365] = "" },
	[1356] = {
		[3612] = "",
		[1357] = "",
		[1368] = "",
		[1346] = "",
		[3613] = "",
		[3611] = "",
		[3614] = "",
		[1450] = "Jump1",
		[1367] = "",
		[1345] = "",
	},
	[1357] = { [1367] = "", [1345] = "", [1356] = "", [1347] = "", [1369] = "", [1368] = "", [1346] = "", [1358] = "" },
	[1358] = { [1370] = "", [1357] = "", [1359] = "", [1347] = "", [1369] = "", [1368] = "", [1346] = "", [1348] = "" },
	[1359] = { [1360] = "", [1369] = "", [1371] = "", [1349] = "", [1370] = "", [1358] = "", [1347] = "", [1348] = "" },
	[1360] = { [1370] = "", [1350] = "", [1359] = "", [1372] = "", [1361] = "", [1371] = "", [1349] = "", [1348] = "" },
	[1361] = { [1360] = "", [1362] = "", [1350] = "", [1371] = "", [1351] = "", [1373] = "", [1349] = "", [1372] = "" },
	[1362] = { [1374] = "", [1372] = "", [1350] = "", [1352] = "", [1361] = "", [1373] = "", [1351] = "", [1363] = "" },
	[1363] = { [1374] = "", [1362] = "", [1373] = "", [1375] = "", [1352] = "", [1353] = "", [1351] = "", [1364] = "" },
	[1364] = { [1354] = "", [1374] = "", [1376] = "", [1375] = "", [1352] = "", [1365] = "", [1353] = "", [1363] = "" },
	[1365] = { [1364] = "", [1366] = "", [1355] = "", [1375] = "", [1353] = "", [1377] = "", [1354] = "", [1376] = "" },
	[1366] = { [1354] = "", [1365] = "", [1377] = "", [1376] = "", [1355] = "" },
	[1367] = {
		[3612] = "",
		[1357] = "",
		[1356] = "",
		[1368] = "",
		[3613] = "",
		[1379] = "",
		[3614] = "",
		[1450] = "Jump1",
		[1458] = "Jump1",
		[3615] = "",
		[1378] = "",
	},
	[1368] = { [1367] = "", [1379] = "", [1356] = "", [1378] = "", [1369] = "", [1380] = "", [1358] = "", [1357] = "" },
	[1369] = { [1379] = "", [1357] = "", [1380] = "", [1359] = "", [1370] = "", [1368] = "", [1358] = "", [1381] = "" },
	[1370] = { [1360] = "", [1382] = "", [1359] = "", [1380] = "", [1381] = "", [1371] = "", [1358] = "", [1369] = "" },
	[1371] = { [1360] = "", [1382] = "", [1359] = "", [1381] = "", [1370] = "", [1361] = "", [1383] = "", [1372] = "" },
	[1372] = { [1360] = "", [1362] = "", [1371] = "", [1382] = "", [1383] = "", [1384] = "", [1373] = "", [1361] = "" },
	[1373] = { [1374] = "", [1362] = "", [1385] = "", [1383] = "", [1384] = "", [1363] = "", [1361] = "", [1372] = "" },
	[1374] = { [1364] = "", [1362] = "", [1385] = "", [1375] = "", [1384] = "", [1386] = "", [1373] = "", [1363] = "" },
	[1375] = { [1374] = "", [1365] = "", [1385] = "", [1387] = "", [1376] = "", [1386] = "", [1364] = "", [1363] = "" },
	[1376] = { [1364] = "", [1366] = "", [1375] = "", [1365] = "", [1377] = "", [1386] = "", [1387] = "", [1388] = "" },
	[1377] = { [1366] = "", [1365] = "", [1387] = "", [1388] = "", [1376] = "" },
	[1378] = {
		[3615] = "",
		[1389] = "",
		[1368] = "",
		[1390] = "",
		[3616] = "",
		[1379] = "",
		[3614] = "",
		[1458] = "Jump1",
		[1466] = "Jump1",
		[3617] = "",
		[1367] = "",
	},
	[1379] = { [1367] = "", [1389] = "", [1378] = "", [1380] = "", [1369] = "", [1368] = "", [1390] = "", [1391] = "" },
	[1380] = { [1381] = "", [1379] = "", [1370] = "", [1392] = "", [1369] = "", [1368] = "", [1390] = "", [1391] = "" },
	[1381] = { [1370] = "", [1392] = "", [1380] = "", [1371] = "", [1369] = "", [1393] = "", [1382] = "", [1391] = "" },
	[1382] = { [1393] = "", [1392] = "", [1371] = "", [1394] = "", [1381] = "", [1383] = "", [1370] = "", [1372] = "" },
	[1383] = { [1393] = "", [1382] = "", [1371] = "", [1384] = "", [1394] = "", [1395] = "", [1373] = "", [1372] = "" },
	[1384] = { [1374] = "", [1394] = "", [1395] = "", [1396] = "", [1383] = "", [1385] = "", [1373] = "", [1372] = "" },
	[1385] = { [1374] = "", [1397] = "", [1395] = "", [1375] = "", [1384] = "", [1386] = "", [1373] = "", [1396] = "" },
	[1386] = { [1374] = "", [1387] = "", [1385] = "", [1375] = "", [1396] = "", [1398] = "", [1397] = "", [1376] = "" },
	[1387] = { [1397] = "", [1388] = "", [1399] = "", [1375] = "", [1377] = "", [1386] = "", [1398] = "", [1376] = "" },
	[1388] = { [1387] = "", [1377] = "", [1399] = "", [1398] = "", [1376] = "" },
	[1389] = {
		[1401] = "",
		[1378] = "",
		[3618] = "",
		[1390] = "",
		[3616] = "",
		[1379] = "",
		[3617] = "",
		[1466] = "Jump1",
		[1474] = "Jump1",
		[1400] = "",
		[3615] = "",
	},
	[1390] = {
		[1401] = "",
		[1389] = "",
		[1402] = "",
		[1400] = "",
		[1379] = "",
		[3551] = "",
		[1378] = "",
		[1380] = "",
		[1391] = "",
	},
	[1391] = {
		[1401] = "",
		[1402] = "",
		[1390] = "",
		[1392] = "",
		[3551] = "",
		[1403] = "",
		[1381] = "",
		[1380] = "",
		[1379] = "",
		[3550] = "",
	},
	[1392] = {
		[1382] = "",
		[1393] = "",
		[3549] = "",
		[3551] = "",
		[3550] = "",
		[1402] = "",
		[1403] = "",
		[1381] = "",
		[1404] = "",
		[1380] = "",
		[1391] = "",
	},
	[1393] = {
		[1382] = "",
		[3547] = "",
		[3548] = "",
		[3549] = "",
		[3551] = "",
		[3550] = "",
		[1392] = "",
		[1383] = "",
		[1403] = "",
		[1394] = "",
		[1404] = "",
		[1381] = "",
		[1405] = "",
	},
	[1394] = {
		[1406] = "",
		[1382] = "",
		[1395] = "",
		[3546] = "",
		[3549] = "",
		[3547] = "",
		[3548] = "",
		[1393] = "",
		[1383] = "",
		[1404] = "",
		[1384] = "",
		[1405] = "",
	},
	[1395] = {
		[1406] = "",
		[3547] = "",
		[1385] = "",
		[3546] = "",
		[1407] = "",
		[3548] = "",
		[3545] = "",
		[1394] = "",
		[1384] = "",
		[1383] = "",
		[1396] = "",
		[1405] = "",
	},
	[1396] = {
		[1406] = "",
		[3547] = "",
		[1385] = "",
		[3544] = "",
		[1386] = "",
		[1407] = "",
		[3545] = "",
		[3546] = "",
		[1384] = "",
		[1395] = "",
		[1397] = "",
		[1408] = "",
	},
	[1397] = {
		[1385] = "",
		[1387] = "",
		[3544] = "",
		[1386] = "",
		[3543] = "",
		[1407] = "",
		[3542] = "",
		[1396] = "",
		[1409] = "",
		[1398] = "",
		[1408] = "",
	},
	[1398] = {
		[1410] = "",
		[1387] = "",
		[1386] = "",
		[1388] = "",
		[3542] = "",
		[3541] = "",
		[1408] = "",
		[1409] = "",
		[1397] = "",
		[1399] = "",
	},
	[1399] = { [1410] = "", [1387] = "", [1409] = "", [1398] = "", [1388] = "" },
	[1400] = {
		[3533] = "",
		[1389] = "",
		[3535] = "",
		[3534] = "",
		[1390] = "",
		[2152] = "",
		[2153] = "",
		[3617] = "",
		[2158] = "",
		[1401] = "",
		[3618] = "",
	},
	[1401] = {
		[3533] = "",
		[1389] = "",
		[1402] = "",
		[3535] = "",
		[3534] = "",
		[3536] = "",
		[1390] = "",
		[2152] = "",
		[1400] = "",
		[2153] = "",
		[1391] = "",
	},
	[1402] = {
		[1401] = "",
		[3536] = "",
		[1390] = "",
		[3563] = "",
		[1392] = "",
		[2153] = "",
		[1403] = "",
		[3537] = "",
		[3531] = "",
		[1391] = "",
	},
	[1403] = {
		[1393] = "",
		[3561] = "",
		[3524] = "",
		[3563] = "",
		[1392] = "",
		[3562] = "",
		[1404] = "",
		[1402] = "",
		[1391] = "",
	},
	[1404] = { [3561] = "", [1392] = "", [1393] = "", [1403] = "", [1394] = "", [3562] = "", [3560] = "", [1405] = "" },
	[1405] = { [1406] = "", [3561] = "", [1393] = "", [3560] = "", [1394] = "", [1404] = "", [1395] = "", [3559] = "" },
	[1406] = { [1407] = "", [3559] = "", [1395] = "", [3560] = "", [1394] = "", [3558] = "", [1396] = "", [1405] = "" },
	[1407] = { [1406] = "", [1395] = "", [1397] = "", [1396] = "", [3558] = "", [1408] = "", [3559] = "" },
	[1408] = { [1407] = "", [1398] = "", [3558] = "", [1396] = "", [3556] = "", [1397] = "", [1409] = "" },
	[1409] = { [3557] = "", [1410] = "", [3566] = "", [1408] = "", [1399] = "", [1397] = "", [1398] = "" },
	[1410] = { [1398] = "", [3565] = "", [3554] = "", [1399] = "", [1409] = "", [3555] = "" },
	[1411] = { [1420] = "", [1412] = "", [1419] = "" },
	[1412] = { [1421] = "", [1419] = "", [1413] = "", [1420] = "", [1411] = "" },
	[1413] = { [1414] = "", [1421] = "", [1420] = "", [1412] = "", [1422] = "" },
	[1414] = { [1422] = "", [1413] = "", [1421] = "", [1423] = "", [1415] = "" },
	[1415] = { [1414] = "", [1422] = "", [1416] = "", [1424] = "", [1423] = "" },
	[1416] = { [1425] = "", [1417] = "", [1423] = "", [1424] = "", [1415] = "" },
	[1417] = { [1425] = "", [1418] = "", [1416] = "", [1426] = "", [1424] = "" },
	[1418] = { [1323] = "", [1425] = "", [1426] = "", [1417] = "" },
	[1419] = { [1428] = "", [1412] = "", [1427] = "", [1420] = "", [1411] = "" },
	[1420] = { [1428] = "", [1412] = "", [1419] = "", [1427] = "", [1413] = "", [1421] = "", [1429] = "", [1411] = "" },
	[1421] = { [1414] = "", [1412] = "", [1428] = "", [1430] = "", [1420] = "", [1422] = "", [1429] = "", [1413] = "" },
	[1422] = { [1414] = "", [1430] = "", [1421] = "", [1415] = "", [1413] = "", [1431] = "", [1429] = "", [1423] = "" },
	[1423] = { [1414] = "", [1422] = "", [1430] = "", [1416] = "", [1432] = "", [1424] = "", [1431] = "", [1415] = "" },
	[1424] = { [1431] = "", [1425] = "", [1417] = "", [1433] = "", [1432] = "", [1416] = "", [1423] = "", [1415] = "" },
	[1425] = { [1432] = "", [1434] = "", [1418] = "", [1417] = "", [1416] = "", [1433] = "", [1426] = "", [1424] = "" },
	[1426] = { [1434] = "", [1334] = "", [1417] = "", [1418] = "", [1323] = "", [1433] = "", [1425] = "" },
	[1427] = { [1428] = "", [1419] = "", [1420] = "", [1435] = "" },
	[1428] = { [1435] = "", [1421] = "", [1427] = "", [1419] = "", [1420] = "", [1429] = "", [1437] = "" },
	[1429] = { [1428] = "", [1421] = "", [1422] = "", [1420] = "", [1438] = "", [1430] = "", [1437] = "" },
	[1430] = { [1439] = "", [1422] = "", [1437] = "", [1423] = "", [1438] = "", [1421] = "", [1429] = "", [1431] = "" },
	[1431] = { [1439] = "", [1430] = "", [1438] = "", [1424] = "", [1432] = "", [1422] = "", [1423] = "" },
	[1432] = { [1439] = "", [1425] = "", [1424] = "", [1433] = "", [1431] = "", [1423] = "" },
	[1433] = { [1425] = "", [1426] = "", [1434] = "", [1432] = "", [1442] = "", [1424] = "" },
	[1434] = { [1345] = "", [1425] = "", [1334] = "", [1433] = "", [1323] = "", [1442] = "", [1426] = "" },
	[1435] = { [1428] = "", [1427] = "", [1444] = "", [1443] = "" },
	[1437] = { [1428] = "", [1430] = "", [1444] = "", [3606] = "", [1438] = "", [1429] = "", [1445] = "" },
	[1438] = { [1439] = "", [1430] = "", [3606] = "", [1445] = "", [1431] = "", [1429] = "", [1437] = "" },
	[1439] = { [1430] = "", [3606] = "", [1438] = "", [1448] = "", [1432] = "", [1431] = "" },
	[1442] = { [1449] = "", [1434] = "", [1334] = "", [1433] = "", [1356] = "", [1345] = "", [1450] = "" },
	[1443] = { [1435] = "", [1451] = "", [1444] = "", [1452] = "" },
	[1444] = { [1435] = "", [1451] = "", [1437] = "", [1445] = "", [1453] = "", [1443] = "", [1452] = "" },
	[1445] = { [1452] = "", [1453] = "", [3606] = "", [1438] = "", [1444] = "", [1437] = "" },
	[1448] = { [1449] = "", [3606] = "", [1457] = "", [1439] = "", [1456] = "" },
	[1449] = { [1456] = "", [1450] = "", [1442] = "", [1458] = "", [1448] = "", [1457] = "" },
	[1450] = { [1449] = "", [1458] = "", [1356] = "", [1367] = "", [1345] = "", [1442] = "", [1457] = "" },
	[1451] = { [1443] = "", [1444] = "", [1460] = "", [1452] = "", [1459] = "" },
	[1452] = { [1444] = "", [1451] = "", [1443] = "", [1461] = "", [1445] = "", [1460] = "", [1453] = "", [1459] = "" },
	[1453] = { [1462] = "", [1460] = "", [1444] = "", [3606] = "", [1445] = "", [1461] = "", [1452] = "" },
	[1456] = { [1449] = "", [1465] = "", [3606] = "", [1463] = "", [1457] = "", [1464] = "", [1448] = "" },
	[1457] = { [1449] = "", [1465] = "", [1464] = "", [1450] = "", [1466] = "", [1458] = "", [1456] = "", [1448] = "" },
	[1458] = { [1449] = "", [1466] = "", [1356] = "", [1378] = "", [1367] = "", [1457] = "", [1465] = "", [1450] = "" },
	[1459] = { [1451] = "", [1468] = "", [1460] = "", [1467] = "", [1452] = "" },
	[1460] = { [1469] = "", [1451] = "", [1468] = "", [1459] = "", [1453] = "", [1461] = "", [1467] = "", [1452] = "" },
	[1461] = { [1469] = "", [1468] = "", [1453] = "", [3606] = "", [1470] = "", [1460] = "", [1462] = "", [1452] = "" },
	[1462] = { [1471] = "", [1469] = "", [1453] = "", [3606] = "", [1463] = "", [1470] = "", [1461] = "" },
	[1463] = { [1462] = "", [3606] = "", [1472] = "", [1471] = "", [1470] = "", [1464] = "", [1456] = "" },
	[1464] = { [1471] = "", [1465] = "", [1473] = "", [1472] = "", [3606] = "", [1463] = "", [1457] = "", [1456] = "" },
	[1465] = { [1474] = "", [1466] = "", [1473] = "", [1472] = "", [1458] = "", [1457] = "", [1464] = "", [1456] = "" },
	[1466] = { [1474] = "", [1458] = "", [1473] = "", [1389] = "", [1378] = "", [1457] = "", [1367] = "", [1465] = "" },
	[1467] = { [1476] = "", [1475] = "", [1460] = "", [1468] = "", [1459] = "" },
	[1468] = { [1476] = "", [1477] = "", [1461] = "", [1475] = "", [1469] = "", [1460] = "", [1467] = "", [1459] = "" },
	[1469] = { [1462] = "", [1477] = "", [1468] = "", [1476] = "", [1461] = "", [1460] = "", [1470] = "", [1478] = "" },
	[1470] = { [1469] = "", [1477] = "", [1461] = "", [1471] = "", [1479] = "", [1463] = "", [1462] = "", [1478] = "" },
	[1471] = { [1462] = "", [1478] = "", [1480] = "", [1472] = "", [1464] = "", [1470] = "", [1463] = "", [1479] = "" },
	[1472] = { [1471] = "", [1465] = "", [1480] = "", [1479] = "", [1481] = "", [1463] = "", [1473] = "", [1464] = "" },
	[1473] = { [1474] = "", [1465] = "", [1481] = "", [1472] = "", [1480] = "", [1466] = "", [1482] = "", [1464] = "" },
	[1474] = { [1482] = "", [1466] = "", [1473] = "", [1400] = "", [1389] = "", [1378] = "", [1481] = "", [1465] = "" },
	[1475] = { [1476] = "", [1468] = "", [3631] = "", [3632] = "", [1467] = "", [3472] = "" },
	[1476] = { [1469] = "", [1477] = "", [1468] = "", [2103] = "", [1475] = "", [1467] = "", [3472] = "" },
	[1477] = {
		[1469] = "",
		[1468] = "",
		[1470] = "",
		[3472] = "",
		[1476] = "",
		[2103] = "",
		[2106] = "",
		[2105] = "",
		[3468] = "",
		[1478] = "",
	},
	[1478] = {
		[1469] = "",
		[1477] = "",
		[2105] = "",
		[1470] = "",
		[3472] = "",
		[1471] = "",
		[3468] = "",
		[2107] = "",
		[2106] = "",
		[2103] = "",
		[1479] = "",
	},
	[1479] = {
		[2106] = "",
		[2105] = "",
		[1472] = "",
		[1470] = "",
		[3472] = "",
		[1471] = "",
		[2103] = "",
		[1480] = "",
		[2149] = "",
		[2148] = "",
		[2107] = "",
		[3468] = "",
		[1478] = "",
	},
	[1480] = {
		[2148] = "",
		[1481] = "",
		[2149] = "",
		[1471] = "",
		[3468] = "",
		[1473] = "",
		[2106] = "",
		[2158] = "",
		[2153] = "",
		[1472] = "",
		[1479] = "",
	},
	[1481] = {
		[2158] = "",
		[1472] = "",
		[2154] = "",
		[2152] = "",
		[1474] = "",
		[2153] = "",
		[2107] = "",
		[2156] = "",
		[1482] = "",
		[1480] = "",
		[1473] = "",
	},
	[1482] = {
		[2158] = "",
		[1389] = "",
		[2155] = "",
		[2154] = "",
		[2159] = "",
		[1400] = "",
		[1473] = "",
		[2107] = "",
		[2156] = "",
		[1474] = "",
		[1481] = "",
		[2153] = "",
	},
	[1483] = { [1486] = "", [1487] = "", [1484] = "" },
	[1484] = { [1485] = "", [1487] = "", [1488] = "", [1486] = "", [400] = "", [1483] = "" },
	[1485] = { [401] = "", [1487] = "", [1488] = "", [412] = "", [400] = "", [1484] = "" },
	[1486] = { [1487] = "", [1489] = "", [1484] = "", [1490] = "", [1483] = "" },
	[1487] = { [1486] = "", [1491] = "", [1490] = "", [1489] = "", [1488] = "", [1485] = "", [1484] = "", [1483] = "" },
	[1488] = { [1485] = "", [1491] = "", [1487] = "", [424] = "", [412] = "", [1490] = "", [400] = "", [1484] = "" },
	[1489] = { [1493] = "", [1490] = "", [1487] = "", [1486] = "", [1492] = "" },
	[1490] = { [1493] = "", [1491] = "", [1487] = "", [1489] = "", [1488] = "", [1492] = "", [1494] = "", [1486] = "" },
	[1491] = { [1493] = "", [1494] = "", [1490] = "", [436] = "", [1488] = "", [1487] = "", [412] = "", [424] = "" },
	[1492] = { [1493] = "", [1490] = "", [1489] = "", [1495] = "", [1496] = "" },
	[1493] = { [1495] = "", [1494] = "", [1490] = "", [1489] = "", [1491] = "", [1496] = "", [1497] = "", [1492] = "" },
	[1494] = { [1493] = "", [1491] = "", [1490] = "", [1496] = "", [448] = "", [436] = "", [1497] = "", [424] = "" },
	[1495] = { [1493] = "", [1498] = "", [1492] = "", [1496] = "", [1499] = "" },
	[1496] = { [1493] = "", [1494] = "", [1492] = "", [1498] = "", [1500] = "", [1497] = "", [1495] = "", [1499] = "" },
	[1497] = { [1500] = "", [1494] = "", [1499] = "", [1496] = "", [460] = "", [1493] = "", [436] = "", [448] = "" },
	[1498] = { [1501] = "", [1499] = "", [1496] = "", [1495] = "", [1502] = "" },
	[1499] = { [1500] = "", [1498] = "", [1501] = "", [1496] = "", [1497] = "", [1503] = "", [1495] = "", [1502] = "" },
	[1500] = { [460] = "", [472] = "", [1499] = "", [1496] = "", [1502] = "", [1503] = "", [1497] = "", [448] = "" },
	[1501] = { [1505] = "", [1498] = "", [1499] = "", [1504] = "", [1502] = "" },
	[1502] = { [1505] = "", [1498] = "", [1499] = "", [1506] = "", [1504] = "", [1503] = "", [1500] = "", [1501] = "" },
	[1503] = { [1500] = "", [484] = "", [1499] = "", [1506] = "", [472] = "", [460] = "", [1502] = "", [1505] = "" },
	[1504] = { [1501] = "", [1508] = "", [1507] = "", [1502] = "", [1505] = "" },
	[1505] = { [1501] = "", [1507] = "", [1508] = "", [1506] = "", [1503] = "", [1504] = "", [1502] = "", [1509] = "" },
	[1506] = { [1505] = "", [1508] = "", [1509] = "", [484] = "", [472] = "", [1503] = "", [1502] = "", [496] = "" },
	[1507] = { [1505] = "", [1508] = "", [1510] = "", [1504] = "", [1511] = "" },
	[1508] = { [1507] = "", [1510] = "", [1509] = "", [1506] = "", [1512] = "", [1511] = "", [1505] = "", [1504] = "" },
	[1509] = { [1512] = "", [1508] = "", [1506] = "", [1505] = "", [1511] = "", [484] = "", [496] = "" },
	[1510] = { [1514] = "", [1508] = "", [1511] = "", [1507] = "", [1513] = "" },
	[1511] = { [1514] = "", [1507] = "", [1508] = "", [1510] = "", [1509] = "", [1515] = "", [1512] = "", [1513] = "" },
	[1512] = { [1514] = "", [520] = "", [1508] = "", [1509] = "", [1511] = "", [1515] = "", [496] = "" },
	[1513] = { [1514] = "", [1511] = "", [1510] = "" },
	[1514] = { [1512] = "", [520] = "", [1510] = "", [3167] = "", [1511] = "", [1515] = "", [1513] = "" },
	[1515] = { [1514] = "", [520] = "", [532] = "", [1511] = "", [1512] = "", [3167] = "" },
	[1517] = { [1528] = "", [1526] = "", [1527] = "", [1518] = "" },
	[1518] = { [1517] = "", [1519] = "", [1529] = "", [1527] = "", [1528] = "" },
	[1519] = { [1528] = "", [1520] = "", [1518] = "", [1530] = "", [1529] = "" },
	[1520] = { [1531] = "", [1519] = "", [3193] = "", [1530] = "", [3194] = "", [1529] = "", [1521] = "" },
	[1521] = { [1531] = "", [1532] = "", [1520] = "", [1530] = "", [1522] = "", [3194] = "", [3193] = "" },
	[1522] = { [1531] = "", [1532] = "", [1523] = "", [1533] = "", [1521] = "" },
	[1523] = { [1534] = "", [1533] = "", [1522] = "", [1532] = "" },
	[1526] = { [1517] = "", [1527] = "", [1537] = "", [1536] = "" },
	[1527] = { [1517] = "", [1526] = "", [1518] = "", [1537] = "", [1536] = "", [1538] = "", [1528] = "" },
	[1528] = { [1517] = "", [1519] = "", [1537] = "", [1518] = "", [1538] = "", [1529] = "", [1539] = "", [1527] = "" },
	[1529] = { [1528] = "", [1519] = "", [1520] = "", [1518] = "", [1540] = "", [1538] = "", [1539] = "", [1530] = "" },
	[1530] = { [1531] = "", [1519] = "", [1520] = "", [1529] = "", [1540] = "", [1541] = "", [1539] = "", [1521] = "" },
	[1531] = { [1542] = "", [1541] = "", [1520] = "", [1530] = "", [1540] = "", [1522] = "", [1532] = "", [1521] = "" },
	[1532] = { [1531] = "", [1541] = "", [1523] = "", [1542] = "", [1533] = "", [1522] = "", [1543] = "", [1521] = "" },
	[1533] = { [1542] = "", [1532] = "", [1523] = "", [1544] = "", [1534] = "", [1522] = "", [1543] = "" },
	[1534] = { [1545] = "", [1543] = "", [1523] = "", [1533] = "", [1544] = "" },
	[1536] = { [1547] = "", [1526] = "", [1546] = "", [1537] = "", [1527] = "" },
	[1537] = { [1547] = "", [1526] = "", [1546] = "", [1527] = "", [1538] = "", [1536] = "", [1528] = "", [1548] = "" },
	[1538] = { [1528] = "", [1547] = "", [1529] = "", [1527] = "", [1537] = "", [1548] = "", [1539] = "", [1549] = "" },
	[1539] = { [1528] = "", [1550] = "", [1530] = "", [1529] = "", [1538] = "", [1548] = "", [1540] = "", [1549] = "" },
	[1540] = { [1531] = "", [1541] = "", [1549] = "", [1529] = "", [1551] = "", [1530] = "", [1539] = "", [1550] = "" },
	[1541] = { [1531] = "", [1532] = "", [1551] = "", [1530] = "", [1540] = "", [1552] = "", [1542] = "", [1550] = "" },
	[1542] = { [1531] = "", [1541] = "", [1551] = "", [1533] = "", [1552] = "", [1553] = "", [1543] = "", [1532] = "" },
	[1543] = { [1554] = "", [1532] = "", [1534] = "", [1533] = "", [1552] = "", [1544] = "", [1553] = "", [1542] = "" },
	[1544] = { [1545] = "", [1534] = "", [1553] = "", [1533] = "", [1555] = "", [1543] = "", [1554] = "" },
	[1545] = { [1534] = "", [1544] = "", [1554] = "", [1555] = "" },
	[1546] = { [1547] = "", [1536] = "", [1537] = "", [1557] = "", [1556] = "" },
	[1547] = { [1556] = "", [1538] = "", [1558] = "", [1546] = "", [1537] = "", [1557] = "", [1548] = "", [1536] = "" },
	[1548] = { [1547] = "", [1557] = "", [1538] = "", [1558] = "", [1537] = "", [1559] = "", [1539] = "", [1549] = "" },
	[1549] = { [1548] = "", [1540] = "", [1560] = "", [1558] = "", [1538] = "", [1559] = "", [1539] = "", [1550] = "" },
	[1550] = { [1551] = "", [1541] = "", [1560] = "", [1561] = "", [1540] = "", [1559] = "", [1539] = "", [1549] = "" },
	[1551] = { [1562] = "", [1541] = "", [1560] = "", [1542] = "", [1540] = "", [1552] = "", [1561] = "", [1550] = "" },
	[1552] = { [1551] = "", [1541] = "", [1553] = "", [1542] = "", [1562] = "", [1563] = "", [1543] = "", [1561] = "" },
	[1553] = { [1562] = "", [1563] = "", [1544] = "", [1542] = "", [1552] = "", [1564] = "", [1543] = "", [1554] = "" },
	[1554] = { [1545] = "", [1553] = "", [1563] = "", [1544] = "", [1565] = "", [1555] = "", [1543] = "", [1564] = "" },
	[1555] = { [1545] = "", [1554] = "", [1544] = "", [1565] = "", [1564] = "" },
	[1556] = { [1547] = "", [410] = "", [1546] = "", [3195] = "", [1557] = "", [423] = "", [411] = "" },
	[1557] = { [1556] = "", [411] = "", [1546] = "", [3195] = "", [1548] = "", [1547] = "", [1558] = "" },
	[1558] = { [1547] = "", [1559] = "", [1557] = "", [1548] = "", [1549] = "" },
	[1559] = { [1560] = "", [1558] = "", [1548] = "", [1550] = "", [1549] = "" },
	[1560] = { [1561] = "", [1551] = "", [1559] = "", [1550] = "", [1549] = "" },
	[1561] = { [1560] = "", [1562] = "", [1552] = "", [1551] = "", [1550] = "" },
	[1562] = { [1563] = "", [1551] = "", [1553] = "", [1552] = "", [1561] = "" },
	[1563] = { [1564] = "", [1562] = "", [1554] = "", [1552] = "", [1553] = "" },
	[1564] = { [1554] = "", [1565] = "", [1553] = "", [1555] = "", [1563] = "" },
	[1565] = { [1554] = "", [1555] = "", [1564] = "" },
	[1566] = { [1570] = "", [1567] = "", [1569] = "" },
	[1567] = { [1566] = "", [1568] = "", [1570] = "", [1569] = "", [1571] = "" },
	[1568] = { [1571] = "", [1567] = "", [1570] = "" },
	[1569] = { [1566] = "", [1573] = "", [3145] = "", [1567] = "", [1570] = "" },
	[1570] = { [1566] = "", [1573] = "", [1569] = "", [1568] = "", [1571] = "", [1567] = "", [1574] = "" },
	[1571] = { [1573] = "", [1568] = "", [1570] = "", [1567] = "", [1574] = "" },
	[1573] = { [3145] = "", [1571] = "", [1569] = "", [1576] = "", [1570] = "", [1577] = "", [1574] = "" },
	[1574] = { [1573] = "", [1577] = "", [1571] = "", [1576] = "", [1570] = "" },
	[1576] = { [3146] = "", [1573] = "", [1580] = "", [1577] = "", [3149] = "Jump", [3145] = "", [1574] = "" },
	[1577] = { [1573] = "", [1580] = "", [1576] = "", [1574] = "" },
	[1580] = { [1583] = "", [1576] = "", [3146] = "", [1577] = "" },
	[1583] = { [3151] = "Jump", [3146] = "", [3144] = "", [1580] = "", [1585] = "", [1586] = "" },
	[1585] = { [1583] = "", [1587] = "", [3144] = "", [1589] = "", [3143] = "", [1588] = "", [1586] = "" },
	[1586] = { [1583] = "", [1588] = "", [1589] = "", [410] = "", [1585] = "" },
	[1587] = { [3143] = "", [1588] = "", [409] = "", [407] = "", [408] = "", [1585] = "" },
	[1588] = { [410] = "", [1587] = "", [409] = "", [1589] = "", [1586] = "", [408] = "", [1585] = "" },
	[1589] = { [1588] = "", [410] = "", [409] = "", [411] = "", [1586] = "", [1585] = "" },
	[1590] = { [1593] = "", [1591] = "", [1592] = "" },
	[1591] = { [1593] = "", [1566] = "", [1590] = "", [1592] = "" },
	[1592] = { [1593] = "", [1591] = "", [1590] = "", [1594] = "", [1595] = "" },
	[1593] = { [1595] = "", [1591] = "", [1592] = "", [1590] = "", [1594] = "", [1569] = "" },
	[1594] = { [1595] = "", [1597] = "", [1592] = "", [1596] = "", [1593] = "" },
	[1595] = { [1593] = "", [1597] = "", [1592] = "", [1594] = "", [1596] = "" },
	[1596] = { [1595] = "", [1597] = "", [1599] = "", [1594] = "", [1598] = "" },
	[1597] = { [1595] = "", [1598] = "", [1599] = "", [1596] = "", [3150] = "", [1594] = "" },
	[1598] = { [1600] = "", [1597] = "", [1599] = "", [1596] = "", [1601] = "" },
	[1599] = { [1600] = "", [1597] = "", [3149] = "", [1598] = "", [1596] = "", [1601] = "" },
	[1600] = { [1614] = "", [1598] = "", [1599] = "", [1603] = "", [1602] = "", [1601] = "" },
	[1601] = { [1600] = "", [1598] = "", [1599] = "", [3148] = "", [1603] = "", [1602] = "" },
	[1602] = {
		[1604] = "",
		[1603] = "",
		[1601] = "",
		[3147] = "",
		[1614] = "",
		[1605] = "",
		[1613] = "",
		[1600] = "",
		[1623] = "",
	},
	[1603] = { [1600] = "", [1605] = "", [1614] = "", [1604] = "", [1602] = "", [1601] = "" },
	[1604] = { [1623] = "", [1614] = "", [1622] = "", [1605] = "", [406] = "", [1603] = "", [1602] = "", [407] = "" },
	[1605] = { [1587] = "", [1623] = "", [1604] = "", [408] = "", [1602] = "", [1603] = "", [407] = "" },
	[1606] = { [3157] = "", [1615] = "", [1607] = "", [1616] = "", [3158] = "" },
	[1607] = { [3157] = "", [3158] = "", [1617] = "", [1615] = "", [1606] = "", [1616] = "", [1608] = "" },
	[1608] = {
		[3152] = "",
		[1607] = "",
		[3154] = "",
		[3158] = "",
		[1617] = "",
		[3157] = "",
		[1618] = "",
		[1616] = "",
		[1609] = "",
	},
	[1609] = {
		[3152] = "",
		[3155] = "",
		[1608] = "",
		[3154] = "",
		[1610] = "",
		[1619] = "",
		[1618] = "",
		[3158] = "",
		[1617] = "",
	},
	[1610] = { [1620] = "", [1619] = "", [1611] = "", [1618] = "", [1609] = "" },
	[1611] = { [1620] = "", [1621] = "", [1619] = "", [1612] = "", [1610] = "" },
	[1612] = { [1620] = "", [1621] = "", [1611] = "", [1622] = "", [1613] = "" },
	[1613] = { [1614] = "", [1622] = "", [1612] = "", [1621] = "", [1602] = "", [1623] = "" },
	[1614] = { [1604] = "", [1603] = "", [1613] = "", [1600] = "", [1622] = "", [1602] = "", [1623] = "" },
	[1615] = { [1484] = "", [1607] = "", [1606] = "", [1616] = "", [1483] = "" },
	[1616] = { [1485] = "", [1606] = "", [1617] = "", [1615] = "", [1607] = "", [1608] = "", [1484] = "" },
	[1617] = { [1485] = "", [400] = "", [1607] = "", [1618] = "", [1608] = "", [1616] = "", [1609] = "" },
	[1618] = { [401] = "", [1619] = "", [1617] = "", [1610] = "", [1608] = "", [400] = "", [1609] = "" },
	[1619] = { [1620] = "", [401] = "", [402] = "", [1611] = "", [1618] = "", [1610] = "", [1609] = "" },
	[1620] = { [403] = "", [1621] = "", [1619] = "", [1611] = "", [402] = "", [1612] = "", [1610] = "" },
	[1621] = { [1620] = "", [1622] = "", [404] = "", [1611] = "", [403] = "", [1612] = "", [1613] = "" },
	[1622] = { [405] = "", [1614] = "", [1621] = "", [1604] = "", [1612] = "", [404] = "", [1623] = "", [1613] = "" },
	[1623] = { [405] = "", [1614] = "", [1622] = "", [1604] = "", [406] = "", [1605] = "", [1602] = "", [1613] = "" },
	[1624] = { [1625] = "", [1629] = "", [1628] = "" },
	[1625] = { [1626] = "", [1629] = "", [1630] = "", [1628] = "", [1624] = "" },
	[1626] = { [1631] = "", [1629] = "", [1625] = "", [1630] = "", [1627] = "" },
	[1627] = { [1631] = "", [1626] = "", [1630] = "", [1641] = "", [1636] = "Jump" },
	[1628] = { [1624] = "", [1632] = "", [1629] = "", [1625] = "", [1633] = "" },
	[1629] = { [1632] = "", [1624] = "", [1633] = "", [1628] = "", [1625] = "", [1630] = "", [1626] = "", [1634] = "" },
	[1630] = { [1631] = "", [1626] = "", [1633] = "", [1629] = "", [1625] = "", [1635] = "", [1627] = "", [1634] = "" },
	[1631] = {
		[1641] = "Jump",
		[1626] = "",
		[1646] = "",
		[1636] = "",
		[1634] = "",
		[1630] = "",
		[1627] = "",
		[1635] = "",
	},
	[1632] = { [1633] = "", [1628] = "", [3163] = "", [1629] = "", [3160] = "", [3159] = "" },
	[1633] = { [1632] = "", [1628] = "", [3163] = "", [1630] = "", [1629] = "", [1634] = "" },
	[1634] = { [1631] = "", [3164] = "", [1633] = "", [1629] = "", [3155] = "", [1630] = "", [3163] = "", [1635] = "" },
	[1635] = { [1631] = "", [1651] = "", [1646] = "Jump", [3164] = "", [1630] = "", [1641] = "", [1634] = "" },
	[1636] = { [1631] = "", [1637] = "", [1641] = "", [1627] = "" },
	[1637] = { [1638] = "", [1641] = "", [1636] = "" },
	[1638] = { [1644] = "", [1639] = "", [1637] = "" },
	[1639] = { [1644] = "", [1640] = "", [1638] = "", [1645] = "" },
	[1640] = { [1644] = "", [1639] = "", [1592] = "", [1590] = "", [1645] = "" },
	[1641] = { [1631] = "", [1637] = "", [1646] = "", [1635] = "", [1627] = "", [1636] = "" },
	[1644] = { [1639] = "", [1640] = "", [1650] = "", [1638] = "", [1649] = "", [1645] = "" },
	[1645] = { [1644] = "", [1640] = "", [1592] = "", [1639] = "", [1594] = "", [1649] = "", [1650] = "" },
	[1646] = { [1631] = "", [1651] = "", [1635] = "", [1652] = "", [3165] = "", [1641] = "" },
	[1649] = { [1650] = "", [1645] = "", [1655] = "", [1644] = "" },
	[1650] = { [1644] = "", [1596] = "", [1594] = "", [1655] = "", [1649] = "", [1645] = "" },
	[1651] = { [3166] = "", [1635] = "", [1646] = "", [1652] = "", [3165] = "", [1656] = "", [1657] = "" },
	[1652] = { [1658] = "", [1651] = "", [1646] = "", [1656] = "", [1657] = "" },
	[1655] = { [1650] = "", [1598] = "", [1659] = "", [1596] = "", [1649] = "", [1660] = "" },
	[1656] = { [1651] = "", [3166] = "", [1652] = "", [1662] = "", [3165] = "", [1661] = "", [1657] = "" },
	[1657] = { [1658] = "", [1651] = "", [1661] = "", [1652] = "", [1662] = "", [1656] = "", [1663] = "" },
	[1658] = { [1662] = "", [1652] = "", [1663] = "", [1659] = "", [1664] = "", [1657] = "" },
	[1659] = { [1658] = "", [1665] = "", [1663] = "", [1655] = "", [1664] = "", [1660] = "" },
	[1660] = { [1600] = "", [1598] = "", [1664] = "", [1655] = "", [1665] = "", [1659] = "" },
	[1661] = { [3166] = "", [1611] = "", [1662] = "", [1656] = "", [1610] = "", [1657] = "" },
	[1662] = { [1658] = "", [1612] = "", [1611] = "", [1663] = "", [1656] = "", [1661] = "", [1657] = "" },
	[1663] = { [1658] = "", [1613] = "", [1612] = "", [1662] = "", [1659] = "", [1664] = "", [1657] = "" },
	[1664] = { [1658] = "", [1614] = "", [1613] = "", [1663] = "", [1660] = "", [1665] = "", [1659] = "" },
	[1665] = { [1600] = "", [1614] = "", [1602] = "", [1660] = "", [1664] = "", [1659] = "" },
	[1667] = { [1668] = "", [1671] = "" },
	[1668] = { [1667] = "", [1669] = "" },
	[1669] = { [1668] = "", [1675] = "" },
	[1671] = { [1667] = "", [1676] = "" },
	[1675] = { [1680] = "", [1669] = "" },
	[1676] = { [1681] = "", [1671] = "", [1682] = "" },
	[1680] = { [1675] = "", [1685] = "", [1684] = "" },
	[1681] = { [1687] = "", [1682] = "", [1676] = "", [1686] = "" },
	[1682] = { [1681] = "", [1688] = "", [1683] = "", [1686] = "", [1676] = "", [1687] = "" },
	[1683] = { [1687] = "", [1688] = "", [1689] = "", [1682] = "", [1684] = "" },
	[1684] = { [1690] = "", [1688] = "", [1683] = "", [1689] = "", [1685] = "", [1680] = "" },
	[1685] = { [1690] = "", [1689] = "", [1680] = "", [1684] = "" },
	[1686] = { [1681] = "", [1692] = "", [1682] = "", [1691] = "", [1687] = "" },
	[1687] = { [1681] = "", [1688] = "", [1683] = "", [1692] = "", [1691] = "", [1682] = "", [1693] = "", [1686] = "" },
	[1688] = { [1692] = "", [1684] = "", [1683] = "", [1689] = "", [1694] = "", [1682] = "", [1693] = "", [1687] = "" },
	[1689] = { [1693] = "", [1688] = "", [1683] = "", [1690] = "", [1685] = "", [1694] = "", [1695] = "", [1684] = "" },
	[1690] = { [1689] = "", [1685] = "", [1694] = "", [1695] = "", [1684] = "" },
	[1691] = { [1692] = "", [1687] = "", [3193] = "", [1686] = "" },
	[1692] = { [1691] = "", [1688] = "", [3193] = "", [3194] = "", [1693] = "", [1687] = "", [1686] = "" },
	[1693] = { [1688] = "", [3193] = "", [1692] = "", [3194] = "", [1694] = "", [1689] = "", [1687] = "" },
	[1694] = { [1688] = "", [1689] = "", [3194] = "", [1693] = "", [1690] = "", [1695] = "" },
	[1695] = { [3194] = "", [1694] = "", [1690] = "", [1689] = "" },
	[1696] = { [1697] = "", [1704] = "", [1703] = "" },
	[1697] = { [1704] = "", [1698] = "", [1705] = "", [1696] = "", [1703] = "" },
	[1698] = { [1704] = "", [1699] = "", [1705] = "", [1697] = "", [1706] = "" },
	[1699] = { [1698] = "", [1707] = "", [1705] = "", [1706] = "", [1700] = "" },
	[1700] = { [1699] = "", [1707] = "", [1706] = "", [1701] = "", [1708] = "" },
	[1701] = { [1702] = "", [1708] = "", [1709] = "", [1700] = "", [1707] = "" },
	[1702] = { [1709] = "", [1701] = "", [1708] = "" },
	[1703] = { [1704] = "", [1696] = "", [1697] = "", [1710] = "", [1711] = "" },
	[1704] = { [1710] = "", [1698] = "", [1712] = "", [1703] = "", [1696] = "", [1705] = "", [1697] = "", [1711] = "" },
	[1705] = { [1704] = "", [1698] = "", [1697] = "", [1699] = "", [1712] = "", [1706] = "", [1713] = "", [1711] = "" },
	[1706] = { [1714] = "", [1698] = "", [1707] = "", [1705] = "", [1712] = "", [1700] = "", [1713] = "", [1699] = "" },
	[1707] = { [1714] = "", [1699] = "", [1708] = "", [1715] = "", [1713] = "", [1706] = "", [1700] = "", [1701] = "" },
	[1708] = { [1702] = "", [1714] = "", [1707] = "", [1715] = "", [1709] = "", [1716] = "", [1701] = "", [1700] = "" },
	[1709] = { [1702] = "", [1708] = "", [1715] = "", [1716] = "", [1701] = "", [2998] = "" },
	[1710] = { [1717] = "", [1703] = "", [1718] = "", [1704] = "", [1711] = "" },
	[1711] = { [1704] = "", [1717] = "", [1719] = "", [1703] = "", [1710] = "", [1718] = "", [1705] = "", [1712] = "" },
	[1712] = { [1704] = "", [1718] = "", [1719] = "", [1705] = "", [1720] = "", [1706] = "", [1713] = "", [1711] = "" },
	[1713] = { [1714] = "", [1721] = "", [1707] = "", [1705] = "", [1712] = "", [1706] = "", [1719] = "", [1720] = "" },
	[1714] = { [1708] = "", [1721] = "", [1707] = "", [1715] = "", [1722] = "", [1706] = "", [1713] = "", [1720] = "" },
	[1715] = { [1714] = "", [1721] = "", [1707] = "", [1709] = "", [1722] = "", [1716] = "", [1723] = "", [1708] = "" },
	[1716] = { [2999] = "", [1708] = "", [1715] = "", [1723] = "", [2998] = "", [1722] = "", [1709] = "" },
	[1717] = { [1725] = "", [1710] = "", [1718] = "", [1724] = "", [1711] = "" },
	[1718] = { [1717] = "", [1724] = "", [1719] = "", [1725] = "", [1710] = "", [1712] = "", [1726] = "", [1711] = "" },
	[1719] = { [1720] = "", [1713] = "", [1727] = "", [1725] = "", [1712] = "", [1718] = "", [1726] = "", [1711] = "" },
	[1720] = { [1728] = "", [1721] = "", [1719] = "", [1726] = "", [1712] = "", [1714] = "", [1713] = "", [1727] = "" },
	[1721] = { [1728] = "", [1727] = "", [1715] = "", [1729] = "", [1722] = "", [1714] = "", [1713] = "", [1720] = "" },
	[1722] = { [1714] = "", [1721] = "", [1728] = "", [1715] = "", [1723] = "", [1716] = "", [1730] = "", [1729] = "" },
	[1723] = { [1730] = "", [3000] = "", [2999] = "", [1715] = "", [1722] = "", [1716] = "", [2998] = "", [1729] = "" },
	[1724] = { [1717] = "", [1731] = "", [1725] = "", [1718] = "", [1732] = "" },
	[1725] = { [1717] = "", [1731] = "", [1732] = "", [1719] = "", [1726] = "", [1718] = "", [1724] = "", [1733] = "" },
	[1726] = { [1732] = "", [1720] = "", [1719] = "", [1725] = "", [1734] = "", [1718] = "", [1727] = "", [1733] = "" },
	[1727] = { [1728] = "", [1721] = "", [1719] = "", [1733] = "", [1734] = "", [1735] = "", [1726] = "", [1720] = "" },
	[1728] = { [1734] = "", [1721] = "", [1722] = "", [1729] = "", [1736] = "", [1735] = "", [1727] = "", [1720] = "" },
	[1729] = { [1728] = "", [1721] = "", [1722] = "", [1723] = "", [1736] = "", [1737] = "", [1730] = "", [1735] = "" },
	[1730] = { [2999] = "", [1737] = "", [1736] = "", [1729] = "", [1722] = "", [3000] = "", [3001] = "", [1723] = "" },
	[1731] = { [1739] = "", [1732] = "", [1738] = "", [1724] = "", [1725] = "" },
	[1732] = { [1739] = "", [1738] = "", [1731] = "", [1725] = "", [1726] = "", [1740] = "", [1724] = "", [1733] = "" },
	[1733] = { [1740] = "", [1739] = "", [1732] = "", [1725] = "", [1734] = "", [1727] = "", [1726] = "", [1741] = "" },
	[1734] = { [1741] = "", [1740] = "", [1728] = "", [1726] = "", [1735] = "", [1742] = "", [1727] = "", [1733] = "" },
	[1735] = { [1728] = "", [1741] = "", [1736] = "", [1729] = "", [1734] = "", [1742] = "", [1727] = "", [1743] = "" },
	[1736] = { [1728] = "", [1737] = "", [1744] = "", [1729] = "", [1730] = "", [1742] = "", [1743] = "", [1735] = "" },
	[1737] = { [1730] = "", [3000] = "", [1743] = "", [1729] = "", [1736] = "", [3002] = "", [3001] = "", [1744] = "" },
	[1738] = { [1739] = "", [1746] = "", [1731] = "", [1745] = "", [1732] = "" },
	[1739] = { [1740] = "", [1746] = "", [1732] = "", [1738] = "", [1745] = "", [1733] = "", [1731] = "", [1747] = "" },
	[1740] = { [1739] = "", [1748] = "", [1732] = "", [1746] = "", [1734] = "", [1741] = "", [1747] = "", [1733] = "" },
	[1741] = { [1740] = "", [1748] = "", [1747] = "", [1735] = "", [1734] = "", [1742] = "", [1749] = "", [1733] = "" },
	[1742] = { [1741] = "", [1749] = "", [1748] = "", [1736] = "", [1734] = "", [1743] = "", [1750] = "", [1735] = "" },
	[1743] = { [1749] = "", [1737] = "", [1751] = "", [1744] = "", [1736] = "", [1742] = "", [1750] = "", [1735] = "" },
	[1744] = { [3003] = "", [1737] = "", [1750] = "", [3001] = "", [1736] = "", [3002] = "", [1751] = "", [1743] = "" },
	[1745] = { [1752] = "", [1746] = "", [1738] = "", [1739] = "", [1753] = "" },
	[1746] = { [1739] = "", [1752] = "", [1740] = "", [1738] = "", [1745] = "", [1754] = "", [1753] = "", [1747] = "" },
	[1747] = { [1739] = "", [1746] = "", [1753] = "", [1754] = "", [1741] = "", [1755] = "", [1748] = "", [1740] = "" },
	[1748] = { [1740] = "", [1749] = "", [1756] = "", [1754] = "", [1742] = "", [1755] = "", [1741] = "", [1747] = "" },
	[1749] = { [1741] = "", [1748] = "", [1756] = "", [1755] = "", [1743] = "", [1742] = "", [1750] = "", [1757] = "" },
	[1750] = { [1744] = "", [1749] = "", [1756] = "", [1758] = "", [1757] = "", [1742] = "", [1751] = "", [1743] = "" },
	[1751] = { [1758] = "", [3003] = "", [1744] = "", [1757] = "", [3004] = "", [3002] = "", [1750] = "", [1743] = "" },
	[1752] = { [1760] = "", [1753] = "", [1745] = "", [1746] = "", [1759] = "" },
	[1753] = { [1752] = "", [1760] = "", [1759] = "", [1754] = "", [1745] = "", [1746] = "", [1761] = "", [1747] = "" },
	[1754] = { [1760] = "", [1746] = "", [1748] = "", [1753] = "", [1761] = "", [1755] = "", [1762] = "", [1747] = "" },
	[1755] = { [1749] = "", [1748] = "", [1756] = "", [1754] = "", [1761] = "", [1763] = "", [1762] = "", [1747] = "" },
	[1756] = { [1762] = "", [1748] = "", [1749] = "", [1763] = "", [1764] = "", [1755] = "", [1750] = "", [1757] = "" },
	[1757] = { [1765] = "", [1749] = "", [1756] = "", [1763] = "", [1751] = "", [1764] = "", [1750] = "", [1758] = "" },
	[1758] = { [1765] = "", [3003] = "", [3005] = "", [1750] = "", [3004] = "", [1764] = "", [1751] = "", [1757] = "" },
	[1759] = { [1752] = "", [1760] = "", [1753] = "" },
	[1760] = { [1752] = "", [1753] = "", [1761] = "", [1754] = "", [1759] = "" },
	[1761] = { [1760] = "", [1753] = "", [1755] = "", [1762] = "", [1754] = "" },
	[1762] = { [1756] = "", [1754] = "", [1761] = "", [1755] = "", [3081] = "", [1763] = "" },
	[1763] = { [3080] = "", [1756] = "", [3081] = "", [1764] = "", [1755] = "", [1762] = "", [1757] = "" },
	[1764] = { [1765] = "", [1756] = "", [1763] = "", [3080] = "", [1758] = "", [1757] = "" },
	[1765] = { [3005] = "", [3004] = "", [1764] = "", [1758] = "", [1757] = "" },
	[1766] = { [1771] = "", [1767] = "", [1772] = "" },
	[1767] = { [1766] = "", [1773] = "", [1768] = "", [1771] = "", [1772] = "" },
	[1768] = { [1767] = "", [1769] = "", [1773] = "", [1774] = "", [1772] = "" },
	[1769] = { [1773] = "", [1770] = "", [1775] = "", [1774] = "", [1768] = "" },
	[1770] = { [1769] = "", [2997] = "", [1775] = "", [1774] = "" },
	[1771] = { [1777] = "", [1767] = "", [1776] = "", [1766] = "", [1772] = "" },
	[1772] = { [1777] = "", [1766] = "", [1767] = "", [1776] = "", [1773] = "", [1778] = "", [1771] = "", [1768] = "" },
	[1773] = { [1778] = "", [1777] = "", [1767] = "", [1779] = "", [1769] = "", [1772] = "", [1774] = "", [1768] = "" },
	[1774] = { [1779] = "", [1778] = "", [1770] = "", [1769] = "", [1773] = "", [1780] = "", [1775] = "", [1768] = "" },
	[1775] = { [1779] = "", [2997] = "", [2996] = "", [1769] = "", [1780] = "", [1774] = "", [1770] = "" },
	[1776] = { [1777] = "", [1782] = "", [1772] = "", [1771] = "", [1781] = "" },
	[1777] = { [1778] = "", [1781] = "", [1773] = "", [1776] = "", [1782] = "", [1783] = "", [1771] = "", [1772] = "" },
	[1778] = { [1777] = "", [1782] = "", [1773] = "", [1784] = "", [1783] = "", [1779] = "", [1774] = "", [1772] = "" },
	[1779] = { [1778] = "", [1785] = "", [1783] = "", [1775] = "", [1784] = "", [1780] = "", [1774] = "", [1773] = "" },
	[1780] = { [1779] = "", [1785] = "", [2997] = "", [1784] = "", [2996] = "", [1774] = "", [1775] = "" },
	[1781] = { [1777] = "", [1776] = "", [1782] = "", [2995] = "", [1786] = "", [1787] = "" },
	[1782] = { [1777] = "", [1786] = "", [1778] = "", [1776] = "", [1783] = "", [1788] = "", [1787] = "", [1781] = "" },
	[1783] = { [1777] = "", [1778] = "", [1779] = "", [1784] = "", [1782] = "", [1789] = "", [1787] = "", [1788] = "" },
	[1784] = { [1778] = "", [1785] = "", [1788] = "", [1790] = "", [1783] = "", [1789] = "", [1780] = "", [1779] = "" },
	[1785] = { [1779] = "", [2997] = "", [1790] = "", [1784] = "", [1780] = "", [2996] = "", [1789] = "" },
	[1786] = { [1782] = "", [1787] = "", [1781] = "" },
	[1787] = { [1792] = "", [1788] = "", [1783] = "", [1793] = "", [1782] = "", [1786] = "", [1781] = "" },
	[1788] = { [1793] = "", [1792] = "", [1784] = "", [1794] = "", [1782] = "", [1789] = "", [1787] = "", [1783] = "" },
	[1789] = { [1788] = "", [1785] = "", [1793] = "", [1790] = "", [1783] = "", [1784] = "", [1795] = "", [1794] = "" },
	[1790] = { [2997] = "", [1785] = "", [2996] = "", [1784] = "", [1789] = "", [1795] = "", [1794] = "" },
	[1792] = { [1793] = "", [1798] = "", [1797] = "", [1788] = "", [1787] = "" },
	[1793] = { [1792] = "", [1798] = "", [1799] = "", [1797] = "", [1794] = "", [1789] = "", [1787] = "", [1788] = "" },
	[1794] = { [1793] = "", [1800] = "", [1798] = "", [1790] = "", [1788] = "", [1789] = "", [1795] = "", [1799] = "" },
	[1795] = { [1799] = "", [1800] = "", [1790] = "", [1794] = "", [1789] = "", [2996] = "" },
	[1797] = { [1792] = "", [1803] = "", [1802] = "", [1793] = "", [1801] = "", [1798] = "" },
	[1798] = { [1792] = "", [1802] = "", [1804] = "", [1797] = "", [1794] = "", [1799] = "", [1793] = "", [1803] = "" },
	[1799] = { [1793] = "", [1798] = "", [1803] = "", [1804] = "", [1794] = "", [1805] = "", [1795] = "", [1800] = "" },
	[1800] = { [1799] = "", [1804] = "", [1794] = "", [2921] = "", [1795] = "", [1805] = "" },
	[1801] = { [1807] = "", [1806] = "", [1802] = "", [2999] = "", [2998] = "", [1797] = "" },
	[1802] = { [1807] = "", [1806] = "", [1797] = "", [1808] = "", [1798] = "", [1801] = "", [1803] = "" },
	[1803] = { [1799] = "", [1798] = "", [1807] = "", [1797] = "", [1808] = "", [1802] = "", [1804] = "", [1809] = "" },
	[1804] = { [1803] = "", [1798] = "", [1808] = "", [1800] = "", [1810] = "", [1805] = "", [1799] = "", [1809] = "" },
	[1805] = { [1799] = "", [1800] = "", [1804] = "", [1810] = "", [2921] = "", [2920] = "", [1809] = "" },
	[1806] = { [1807] = "", [3000] = "", [2999] = "", [1802] = "", [2998] = "", [1812] = "", [1801] = "", [1811] = "" },
	[1807] = { [1803] = "", [1806] = "", [1811] = "", [1802] = "", [1808] = "", [1813] = "", [1801] = "", [1812] = "" },
	[1808] = { [1807] = "", [1814] = "", [1812] = "", [1802] = "", [1804] = "", [1813] = "", [1803] = "", [1809] = "" },
	[1809] = { [1803] = "", [1814] = "", [1813] = "", [1804] = "", [1808] = "", [1805] = "", [1815] = "", [1810] = "" },
	[1810] = { [1805] = "", [1815] = "", [2915] = "", [1804] = "", [1814] = "", [2921] = "", [2920] = "", [1809] = "" },
	[1811] = { [1807] = "", [1816] = "", [1806] = "", [1817] = "", [3000] = "", [2999] = "", [3001] = "", [1812] = "" },
	[1812] = { [1807] = "", [1806] = "", [1816] = "", [1817] = "", [1808] = "", [1818] = "", [1813] = "", [1811] = "" },
	[1813] = { [1807] = "", [1814] = "", [1809] = "", [1817] = "", [1808] = "", [1818] = "", [1819] = "", [1812] = "" },
	[1814] = { [1808] = "", [1815] = "", [1810] = "", [1813] = "", [1819] = "", [1818] = "", [1820] = "", [1809] = "" },
	[1815] = { [1814] = "", [2920] = "", [2915] = "", [1810] = "", [1819] = "", [1820] = "", [1809] = "" },
	[1816] = { [3000] = "", [1812] = "", [1821] = "", [1817] = "", [1822] = "", [3002] = "", [3001] = "", [1811] = "" },
	[1817] = { [1823] = "", [1816] = "", [1821] = "", [1813] = "", [1822] = "", [1818] = "", [1812] = "", [1811] = "" },
	[1818] = { [1823] = "", [1814] = "", [1822] = "", [1813] = "", [1819] = "", [1824] = "", [1817] = "", [1812] = "" },
	[1819] = { [1823] = "", [1814] = "", [1815] = "", [1813] = "", [1825] = "", [1818] = "", [1820] = "", [1824] = "" },
	[1820] = { [1815] = "", [3023] = "", [3017] = "", [1819] = "", [1825] = "", [1814] = "", [1824] = "" },
	[1821] = { [3003] = "", [1826] = "", [3001] = "", [1817] = "", [1822] = "", [3002] = "", [1827] = "", [1816] = "" },
	[1822] = { [1823] = "", [1816] = "", [1821] = "", [1817] = "", [1826] = "", [1818] = "", [1827] = "", [1828] = "" },
	[1823] = { [1824] = "", [1829] = "", [1819] = "", [1817] = "", [1822] = "", [1818] = "", [1827] = "", [1828] = "" },
	[1824] = { [1823] = "", [1829] = "", [1830] = "", [1825] = "", [1819] = "", [1818] = "", [1820] = "", [1828] = "" },
	[1825] = { [1829] = "", [1830] = "", [3023] = "", [1819] = "", [3017] = "", [1820] = "", [1824] = "" },
	[1826] = { [3011] = "", [3003] = "", [1821] = "", [3008] = "", [1822] = "", [3002] = "", [1827] = "", [3004] = "" },
	[1827] = { [1823] = "", [1826] = "", [1821] = "", [1822] = "", [3012] = "", [3011] = "", [1828] = "" },
	[1828] = { [1823] = "", [1829] = "", [3013] = "", [1822] = "", [3012] = "", [1827] = "", [1824] = "" },
	[1829] = { [1823] = "", [1830] = "", [1828] = "", [3013] = "", [1825] = "", [3014] = "", [1824] = "" },
	[1830] = { [1829] = "", [2990] = "", [3017] = "", [3015] = "", [1825] = "", [3014] = "", [1824] = "" },
	[1831] = { [1838] = "", [1832] = "", [3212] = "", [1839] = "" },
	[1832] = { [1840] = "", [1831] = "", [1839] = "", [1833] = "", [3212] = "", [3211] = "", [1838] = "" },
	[1833] = { [3237] = "Jump1", [1840] = "", [1839] = "", [3293] = "Jump", [1832] = "", [3211] = "", [1841] = "" },
	[1838] = { [1831] = "", [1839] = "", [1845] = "", [1832] = "", [3212] = "", [1846] = "" },
	[1839] = {
		[1847] = "",
		[3212] = "",
		[1833] = "",
		[1840] = "",
		[1831] = "",
		[3211] = "",
		[1838] = "",
		[1832] = "",
		[1845] = "",
		[1846] = "",
	},
	[1840] = { [3211] = "", [1847] = "", [1848] = "", [1839] = "", [1833] = "", [1832] = "", [1846] = "", [1841] = "" },
	[1841] = { [1847] = "", [1840] = "", [1848] = "", [1833] = "", [1842] = "", [1849] = "" },
	[1842] = { [1848] = "", [1841] = "", [1843] = "", [1850] = "", [1849] = "" },
	[1843] = { [1844] = "", [1851] = "", [1842] = "", [1850] = "", [1849] = "" },
	[1844] = { [1851] = "", [1843] = "", [1850] = "" },
	[1845] = { [1846] = "", [1839] = "", [1838] = "", [1852] = "", [3209] = "", [1853] = "" },
	[1846] = { [1854] = "", [1847] = "", [1840] = "", [1839] = "", [1845] = "", [1852] = "", [1838] = "", [1853] = "" },
	[1847] = { [1853] = "", [1840] = "", [1846] = "", [1839] = "", [1841] = "", [1854] = "", [1848] = "", [1855] = "" },
	[1848] = { [1854] = "", [1840] = "", [1841] = "", [1856] = "", [1842] = "", [1849] = "", [1847] = "", [1855] = "" },
	[1849] = { [1841] = "", [1857] = "", [1848] = "", [1843] = "", [1842] = "", [1850] = "", [1856] = "", [1855] = "" },
	[1850] = { [1856] = "", [1844] = "", [1851] = "", [1843] = "", [1857] = "", [1858] = "", [1842] = "", [1849] = "" },
	[1851] = { [1858] = "", [1843] = "", [1844] = "", [1850] = "", [1857] = "" },
	[1852] = { [3209] = "", [1846] = "", [3206] = "", [1845] = "", [1860] = "", [1853] = "", [1859] = "" },
	[1853] = { [1852] = "", [1854] = "", [1846] = "", [1861] = "", [1845] = "", [1860] = "", [1847] = "", [1859] = "" },
	[1854] = { [1862] = "", [1847] = "", [1846] = "", [1861] = "", [1848] = "", [1860] = "", [1855] = "", [1853] = "" },
	[1855] = { [1861] = "", [1847] = "", [1848] = "", [1862] = "", [1854] = "", [1863] = "", [1856] = "", [1849] = "" },
	[1856] = { [1864] = "", [1863] = "", [1848] = "", [1862] = "", [1857] = "", [1850] = "", [1855] = "", [1849] = "" },
	[1857] = { [1851] = "", [1863] = "", [1856] = "", [1865] = "", [1864] = "", [1850] = "", [1858] = "", [1849] = "" },
	[1858] = { [1865] = "", [1857] = "", [1850] = "", [1864] = "", [1851] = "" },
	[1859] = { [3209] = "", [1860] = "", [3206] = "", [1867] = "", [1866] = "", [1852] = "", [1853] = "" },
	[1860] = { [1866] = "", [1854] = "", [1859] = "", [1861] = "", [1867] = "", [1852] = "", [1868] = "", [1853] = "" },
	[1861] = { [1855] = "", [1854] = "", [1869] = "", [1862] = "", [1867] = "", [1860] = "", [1868] = "", [1853] = "" },
	[1862] = { [1863] = "", [1854] = "", [1869] = "", [1861] = "", [1856] = "", [1870] = "", [1868] = "", [1855] = "" },
	[1863] = { [1869] = "", [1870] = "", [1856] = "", [1862] = "", [1864] = "", [1857] = "", [1871] = "", [1855] = "" },
	[1864] = { [1870] = "", [1863] = "", [1856] = "", [1858] = "", [1871] = "", [1872] = "", [1865] = "", [1857] = "" },
	[1865] = { [1858] = "", [1864] = "", [1871] = "", [1857] = "", [1872] = "" },
	[1866] = { [1874] = "", [1873] = "", [1867] = "", [1860] = "", [3206] = "", [1859] = "" },
	[1867] = { [1874] = "", [1873] = "", [1875] = "", [1861] = "", [1860] = "", [1866] = "", [1868] = "", [1859] = "" },
	[1868] = { [1874] = "", [1862] = "", [1869] = "", [1861] = "", [1867] = "", [1860] = "", [1875] = "", [1876] = "" },
	[1869] = { [1875] = "", [1870] = "", [1876] = "", [1861] = "", [1877] = "", [1863] = "", [1868] = "", [1862] = "" },
	[1870] = { [1876] = "", [1863] = "", [1869] = "", [1862] = "", [1877] = "", [1864] = "", [1878] = "", [1871] = "" },
	[1871] = { [1877] = "", [1870] = "", [1872] = "", [1865] = "", [1864] = "", [1879] = "", [1863] = "", [1878] = "" },
	[1872] = { [1879] = "", [1865] = "", [1871] = "", [1878] = "", [1864] = "" },
	[1873] = { [1874] = "", [1867] = "", [1880] = "", [1881] = "", [1866] = "" },
	[1874] = { [1880] = "", [1868] = "", [1882] = "", [1873] = "", [1867] = "", [1866] = "", [1881] = "", [1875] = "" },
	[1875] = { [1874] = "", [1881] = "", [1882] = "", [1869] = "", [1867] = "", [1883] = "", [1868] = "", [1876] = "" },
	[1876] = { [1882] = "", [1870] = "", [1869] = "", [1883] = "", [1877] = "", [1884] = "", [1868] = "", [1875] = "" },
	[1877] = { [1883] = "", [1870] = "", [1876] = "", [1878] = "", [1871] = "", [1884] = "", [1885] = "", [1869] = "" },
	[1878] = { [1879] = "", [1870] = "", [1886] = "", [1872] = "", [1877] = "", [1884] = "", [1885] = "", [1871] = "" },
	[1879] = { [1878] = "", [1886] = "", [1871] = "", [1885] = "", [1872] = "" },
	[1880] = { [1874] = "", [1888] = "", [1873] = "", [1887] = "", [1881] = "" },
	[1881] = { [1874] = "", [1887] = "", [1888] = "", [1873] = "", [1889] = "", [1880] = "", [1875] = "", [1882] = "" },
	[1882] = { [1874] = "", [1888] = "", [1883] = "", [1876] = "", [1889] = "", [1890] = "", [1881] = "", [1875] = "" },
	[1883] = { [1889] = "", [1890] = "", [1876] = "", [1891] = "", [1877] = "", [1884] = "", [1875] = "", [1882] = "" },
	[1884] = { [1892] = "", [1878] = "", [1883] = "", [1890] = "", [1877] = "", [1885] = "", [1891] = "", [1876] = "" },
	[1885] = { [1892] = "", [1878] = "", [1886] = "", [1879] = "", [1877] = "", [1884] = "", [1891] = "", [1893] = "" },
	[1886] = { [1892] = "", [1879] = "", [1893] = "", [1885] = "", [1878] = "" },
	[1887] = { [1888] = "", [1895] = "", [1880] = "", [1881] = "", [1894] = "" },
	[1888] = { [1894] = "", [1896] = "", [1882] = "", [1889] = "", [1895] = "", [1887] = "", [1881] = "", [1880] = "" },
	[1889] = { [1895] = "", [1883] = "", [1882] = "", [1888] = "", [1896] = "", [1890] = "", [1881] = "", [1897] = "" },
	[1890] = { [1896] = "", [1882] = "", [1883] = "", [1898] = "", [1889] = "", [1884] = "", [1891] = "", [1897] = "" },
	[1891] = { [1892] = "", [1883] = "", [1890] = "", [1899] = "", [1898] = "", [1884] = "", [1885] = "", [1897] = "" },
	[1892] = { [1899] = "", [1900] = "", [1886] = "", [1898] = "", [1893] = "", [1884] = "", [1891] = "", [1885] = "" },
	[1893] = { [1892] = "", [1900] = "", [1886] = "", [3252] = "", [3243] = "", [1885] = "", [1899] = "" },
	[1894] = { [1895] = "", [1887] = "", [1888] = "" },
	[1895] = { [1888] = "", [1896] = "", [1887] = "", [1889] = "", [1894] = "" },
	[1896] = { [1888] = "", [1895] = "", [1890] = "", [1889] = "", [1897] = "" },
	[1897] = { [1890] = "", [1896] = "", [1889] = "", [1891] = "", [1898] = "" },
	[1898] = { [1899] = "", [1890] = "", [1892] = "", [1891] = "", [1897] = "" },
	[1899] = { [1892] = "", [1900] = "", [1898] = "", [3241] = "", [1891] = "", [1893] = "" },
	[1900] = { [1892] = "", [3242] = "", [1893] = "", [3243] = "", [3241] = "", [1899] = "" },
	[1906] = { [1911] = "", [1907] = "", [1912] = "" },
	[1907] = { [1911] = "", [1913] = "", [1906] = "", [1912] = "", [1908] = "" },
	[1908] = { [1914] = "", [1909] = "", [1907] = "", [1912] = "", [1913] = "" },
	[1909] = { [1914] = "", [1913] = "", [1915] = "", [1910] = "", [1908] = "" },
	[1910] = { [1914] = "", [1909] = "", [1915] = "" },
	[1911] = { [1916] = "", [1906] = "", [1907] = "", [1912] = "", [1917] = "" },
	[1912] = { [1917] = "", [1911] = "", [1916] = "", [1906] = "", [1907] = "", [1918] = "", [1913] = "", [1908] = "" },
	[1913] = { [1917] = "", [1918] = "", [1919] = "", [1909] = "", [1907] = "", [1914] = "", [1912] = "", [1908] = "" },
	[1914] = { [1910] = "", [1918] = "", [1920] = "", [1909] = "", [1913] = "", [1915] = "", [1919] = "", [1908] = "" },
	[1915] = { [1914] = "", [1909] = "", [1952] = "", [1919] = "", [1910] = "", [1920] = "" },
	[1916] = { [1922] = "", [1911] = "", [1921] = "", [1912] = "", [1917] = "" },
	[1917] = { [1922] = "", [1911] = "", [1916] = "", [1921] = "", [1913] = "", [1918] = "", [1912] = "", [1923] = "" },
	[1918] = { [1922] = "", [1914] = "", [1919] = "", [1917] = "", [1913] = "", [1924] = "", [1912] = "", [1923] = "" },
	[1919] = { [1923] = "", [1918] = "", [1915] = "", [1925] = "", [1913] = "", [1924] = "", [1914] = "", [1920] = "" },
	[1920] = { [1914] = "", [1925] = "", [1924] = "", [1919] = "", [1915] = "" },
	[1921] = { [1922] = "", [1916] = "", [1917] = "", [1927] = "", [1926] = "" },
	[1922] = { [1926] = "", [1918] = "", [1916] = "", [1917] = "", [1928] = "", [1921] = "", [1927] = "", [1923] = "" },
	[1923] = { [1922] = "", [1918] = "", [1927] = "", [1917] = "", [1928] = "", [1924] = "", [1919] = "", [1929] = "" },
	[1924] = { [1928] = "", [1918] = "", [1920] = "", [1929] = "", [1925] = "", [1930] = "", [1919] = "", [1923] = "" },
	[1925] = { [1929] = "", [1930] = "", [1924] = "", [1919] = "", [1920] = "" },
	[1926] = { [1922] = "", [1932] = "", [1927] = "", [1921] = "", [1931] = "" },
	[1927] = { [1922] = "", [1932] = "", [1926] = "", [1921] = "", [1928] = "", [1931] = "", [1923] = "", [1933] = "" },
	[1928] = { [1922] = "", [1932] = "", [1927] = "", [1929] = "", [1934] = "", [1924] = "", [1933] = "", [1923] = "" },
	[1929] = { [1933] = "", [1925] = "", [1935] = "", [1930] = "", [1934] = "", [1924] = "", [1928] = "", [1923] = "" },
	[1930] = { [1929] = "", [1925] = "", [1935] = "", [1934] = "", [1924] = "" },
	[1931] = { [1932] = "", [1927] = "", [1926] = "" },
	[1932] = { [3253] = "", [1927] = "", [3254] = "", [1931] = "", [1928] = "", [1926] = "", [1933] = "" },
	[1933] = { [3253] = "", [1932] = "", [1927] = "", [1929] = "", [1934] = "", [3254] = "", [1928] = "" },
	[1934] = { [3253] = "", [3254] = "", [1929] = "", [1928] = "", [1935] = "", [1930] = "", [1933] = "" },
	[1935] = { [1930] = "", [1934] = "", [1929] = "" },
	[1936] = { [1940] = "", [1937] = "" },
	[1937] = { [1936] = "", [1938] = "" },
	[1938] = { [1937] = "", [1943] = "", [1939] = "" },
	[1939] = { [1938] = "", [1943] = "" },
	[1940] = { [1936] = "", [1945] = "", [1944] = "" },
	[1943] = { [1947] = "", [1946] = "", [1938] = "", [1939] = "" },
	[1944] = { [1948] = "", [1940] = "", [1945] = "", [1949] = "" },
	[1945] = { [1948] = "", [1940] = "", [1946] = "", [1944] = "", [1949] = "", [1950] = "" },
	[1946] = { [1947] = "", [1950] = "", [1945] = "", [1949] = "", [1943] = "", [1951] = "" },
	[1947] = { [1950] = "", [1946] = "", [1951] = "", [1943] = "" },
	[1948] = { [1945] = "", [1944] = "", [1953] = "", [1949] = "", [1952] = "" },
	[1949] = { [1948] = "", [1950] = "", [1945] = "", [1944] = "", [1953] = "", [1946] = "", [1954] = "", [1952] = "" },
	[1950] = { [1947] = "", [1955] = "", [1945] = "", [1953] = "", [1949] = "", [1951] = "", [1954] = "", [1946] = "" },
	[1951] = { [1947] = "", [1955] = "", [1946] = "", [1954] = "", [1950] = "" },
	[1952] = { [1957] = "", [1915] = "", [1953] = "", [1956] = "", [1949] = "", [1948] = "" },
	[1953] = { [1948] = "", [1950] = "", [1957] = "", [1958] = "", [1949] = "", [1956] = "", [1954] = "", [1952] = "" },
	[1954] = { [1958] = "", [1950] = "", [1957] = "", [1959] = "", [1953] = "", [1955] = "", [1951] = "", [1949] = "" },
	[1955] = { [1958] = "", [1950] = "", [1959] = "", [1984] = "", [1982] = "", [1951] = "", [1954] = "" },
	[1956] = { [1957] = "", [1953] = "", [3290] = "", [1961] = "", [3305] = "", [1952] = "" },
	[1957] = { [1958] = "", [1962] = "", [1961] = "", [1953] = "", [1956] = "", [1954] = "", [1952] = "" },
	[1958] = { [1957] = "", [1962] = "", [1961] = "", [1959] = "", [1953] = "", [1955] = "", [1954] = "", [1963] = "" },
	[1959] = { [1958] = "", [1955] = "", [1984] = "", [1986] = "", [1963] = "", [1982] = "", [1954] = "", [1962] = "" },
	[1961] = { [1958] = "", [1962] = "", [1965] = "", [3290] = "", [3305] = "", [1956] = "", [1966] = "", [1957] = "" },
	[1962] = { [1957] = "", [1959] = "", [1965] = "", [1961] = "", [1963] = "", [1967] = "", [1966] = "", [1958] = "" },
	[1963] = { [1958] = "", [1962] = "", [1984] = "", [1959] = "", [1967] = "", [1986] = "", [1966] = "", [1988] = "" },
	[1965] = { [3291] = "", [1962] = "", [1970] = "", [1961] = "", [3304] = "", [3290] = "", [1966] = "", [1969] = "" },
	[1966] = { [1970] = "", [1962] = "", [1965] = "", [1961] = "", [1967] = "", [1963] = "", [1969] = "", [1971] = "" },
	[1967] = { [1986] = "", [1962] = "", [1970] = "", [1988] = "", [1963] = "", [1990] = "", [1966] = "", [1971] = "" },
	[1969] = { [3291] = "", [1970] = "", [1974] = "", [1973] = "", [1966] = "", [1965] = "" },
	[1970] = { [1969] = "", [1967] = "", [1965] = "", [1975] = "", [1974] = "", [1973] = "", [1966] = "", [1971] = "" },
	[1971] = { [1988] = "", [1990] = "", [1970] = "", [1992] = "", [1967] = "", [1974] = "", [1966] = "", [1975] = "" },
	[1973] = { [3291] = "", [1970] = "", [1978] = "", [1974] = "", [1977] = "", [1969] = "" },
	[1974] = { [1977] = "", [1975] = "", [1970] = "", [1978] = "", [1979] = "", [1973] = "", [1969] = "", [1971] = "" },
	[1975] = { [1990] = "", [1992] = "", [1970] = "", [1978] = "", [1979] = "", [1994] = "", [1974] = "", [1971] = "" },
	[1977] = { [3260] = "", [3257] = "", [1978] = "", [1973] = "", [1974] = "" },
	[1978] = { [2344] = "", [2343] = "", [1975] = "", [1979] = "", [1973] = "", [1977] = "", [1974] = "" },
	[1979] = { [2344] = "", [2343] = "", [1975] = "", [1978] = "", [1974] = "", [1996] = "", [1994] = "" },
	[1980] = { [1982] = "", [1981] = "" },
	[1981] = { [1980] = "", [1982] = "" },
	[1982] = { [1984] = "", [1980] = "", [1981] = "", [1985] = "" },
	[1984] = { [1987] = "", [1986] = "", [1982] = "", [1985] = "" },
	[1985] = { [1984] = "", [1987] = "", [1986] = "", [1982] = "" },
	[1986] = { [1984] = "", [1987] = "", [1988] = "", [1985] = "", [1989] = "" },
	[1987] = { [1984] = "", [1986] = "", [1988] = "", [1989] = "", [1985] = "" },
	[1988] = { [1987] = "", [1990] = "", [1986] = "", [1991] = "", [1989] = "" },
	[1989] = { [1987] = "", [1990] = "", [1986] = "", [1991] = "", [1988] = "" },
	[1990] = { [1988] = "", [1993] = "", [1992] = "", [1991] = "", [1989] = "" },
	[1991] = { [1990] = "", [1988] = "", [1993] = "", [1992] = "", [1989] = "" },
	[1992] = { [1990] = "", [1991] = "", [1993] = "", [1995] = "", [1994] = "" },
	[1993] = { [1990] = "", [1991] = "", [1994] = "", [3466] = "", [1995] = "", [1992] = "" },
	[1994] = { [1997] = "", [1992] = "", [1993] = "", [1996] = "", [1995] = "" },
	[1995] = { [1997] = "", [2842] = "", [1992] = "", [1994] = "", [3466] = "", [1996] = "", [1993] = "" },
	[1996] = { [2804] = "", [1997] = "", [1994] = "", [2348] = "", [1995] = "", [2347] = "" },
	[1997] = { [2804] = "", [2842] = "", [1994] = "", [1996] = "", [1995] = "" },
	[1998] = { [1999] = "", [2005] = "", [1843] = "", [1850] = "", [2006] = "" },
	[1999] = { [2006] = "", [2005] = "", [1998] = "" },
	[2005] = { [1857] = "", [2006] = "", [1843] = "", [2013] = "", [2012] = "", [1850] = "", [1998] = "", [1999] = "" },
	[2006] = { [2012] = "", [1999] = "", [2005] = "", [2013] = "", [1998] = "" },
	[2010] = { [2017] = "", [2011] = "", [2018] = "" },
	[2011] = { [1956] = "", [2010] = "", [2018] = "", [2017] = "", [1952] = "" },
	[2012] = { [1864] = "", [2020] = "", [2005] = "", [2013] = "", [1857] = "", [2019] = "", [1850] = "", [2006] = "" },
	[2013] = { [2019] = "", [2020] = "", [2005] = "", [2012] = "", [2006] = "" },
	[2017] = { [2024] = "", [2010] = "", [2023] = "", [2011] = "", [3292] = "", [2018] = "" },
	[2018] = { [1961] = "", [2024] = "", [2010] = "", [2017] = "", [2011] = "", [1956] = "", [3292] = "" },
	[2019] = { [1871] = "", [2020] = "", [1864] = "", [2013] = "", [2012] = "", [2027] = "", [1857] = "", [2026] = "" },
	[2020] = { [2026] = "", [2019] = "", [2013] = "", [2012] = "", [2027] = "", [2021] = "", [2028] = "" },
	[2021] = { [2020] = "", [2022] = "", [2028] = "", [3296] = "Jump1", [2029] = "", [2027] = "" },
	[2022] = { [2021] = "", [3295] = "Jump1", [2028] = "", [2023] = "", [2029] = "", [2030] = "" },
	[2023] = { [2024] = "", [2031] = "", [3294] = "Jump1", [2030] = "", [2029] = "", [2017] = "", [2022] = "" },
	[2024] = { [2031] = "", [2018] = "", [2023] = "", [3292] = "", [2030] = "", [2017] = "" },
	[2026] = { [2033] = "", [2020] = "", [1878] = "", [1871] = "", [2034] = "", [2027] = "", [1864] = "", [2019] = "" },
	[2027] = { [2033] = "", [2020] = "", [2021] = "", [2035] = "", [2034] = "", [2019] = "", [2026] = "", [2028] = "" },
	[2028] = { [2034] = "", [2020] = "", [2022] = "", [2035] = "", [2029] = "", [2021] = "", [2036] = "", [2027] = "" },
	[2029] = { [2023] = "", [2035] = "", [2022] = "", [2030] = "", [2037] = "", [2021] = "", [2036] = "", [2028] = "" },
	[2030] = { [2031] = "", [2024] = "", [2022] = "", [2023] = "", [2029] = "", [2038] = "", [2036] = "", [2037] = "" },
	[2031] = { [2039] = "", [2038] = "", [2037] = "", [2023] = "", [3292] = "", [2030] = "", [2024] = "" },
	[2033] = { [2026] = "", [1878] = "", [1871] = "", [2041] = "", [2034] = "", [2027] = "", [1885] = "", [2040] = "" },
	[2034] = { [2033] = "", [2035] = "", [2040] = "", [2041] = "", [2026] = "", [2027] = "", [2042] = "", [2028] = "" },
	[2035] = { [2042] = "", [2041] = "", [2029] = "", [2043] = "", [2034] = "", [2027] = "", [2036] = "", [2028] = "" },
	[2036] = { [2042] = "", [2035] = "", [2030] = "", [2043] = "", [2029] = "", [2044] = "", [2037] = "", [2028] = "" },
	[2037] = { [2043] = "", [2045] = "", [2031] = "", [2030] = "", [2029] = "", [2044] = "", [2036] = "", [2038] = "" },
	[2038] = { [2031] = "", [2039] = "", [2045] = "", [2037] = "", [2030] = "", [2046] = "", [2044] = "", [3292] = "" },
	[2039] = { [2045] = "", [2031] = "", [3292] = "", [2046] = "", [1973] = "", [1969] = "", [2038] = "" },
	[2040] = { [2033] = "", [1878] = "", [2041] = "", [2034] = "", [1885] = "" },
	[2041] = { [2033] = "", [2035] = "", [2034] = "", [2042] = "", [2040] = "" },
	[2042] = { [2035] = "", [2041] = "", [2034] = "", [2036] = "", [2043] = "" },
	[2043] = { [2042] = "", [2035] = "", [2044] = "", [2036] = "", [2037] = "" },
	[2044] = { [2043] = "", [2045] = "", [2038] = "", [2036] = "", [2037] = "" },
	[2045] = { [2039] = "", [2046] = "", [2044] = "", [2038] = "", [2037] = "" },
	[2046] = { [2039] = "", [2045] = "", [1973] = "", [1977] = "", [2038] = "" },
	[2047] = { [2048] = "", [2051] = "", [2052] = "" },
	[2048] = { [2052] = "", [2105] = "", [2053] = "", [2049] = "", [2051] = "", [2047] = "" },
	[2049] = { [2106] = "", [2048] = "", [2054] = "", [2053] = "", [2050] = "", [2105] = "", [2052] = "" },
	[2050] = { [2106] = "", [2105] = "", [2053] = "", [2049] = "", [2107] = "", [2054] = "" },
	[2051] = { [2056] = "", [2047] = "", [2048] = "", [2052] = "", [2055] = "" },
	[2052] = {
		[2048] = "",
		[2047] = "",
		[2051] = "",
		[3635] = "",
		[2056] = "",
		[2053] = "",
		[2049] = "",
		[2055] = "",
		[2057] = "",
	},
	[2053] = { [2056] = "", [2052] = "", [2054] = "", [2050] = "", [2049] = "", [2048] = "", [2057] = "" },
	[2054] = { [2053] = "", [2050] = "", [2049] = "", [2057] = "" },
	[2055] = { [2056] = "", [2052] = "", [2060] = "", [2051] = "", [2059] = "" },
	[2056] = { [2059] = "", [2052] = "", [2053] = "", [2057] = "", [2061] = "", [2060] = "", [2051] = "", [2055] = "" },
	[2057] = { [2053] = "", [2056] = "", [2054] = "", [2061] = "", [2062] = "", [2060] = "", [2052] = "" },
	[2059] = { [2056] = "", [2064] = "", [3468] = "", [3467] = "", [2063] = "", [2060] = "", [2055] = "" },
	[2060] = { [2063] = "", [2056] = "", [2064] = "", [2057] = "", [2061] = "", [2065] = "", [2059] = "", [2055] = "" },
	[2061] = { [2064] = "", [2056] = "", [2065] = "", [2062] = "", [2066] = "", [2060] = "", [2057] = "" },
	[2062] = { [2065] = "", [2061] = "", [2066] = "", [2057] = "" },
	[2063] = { [2068] = "", [2067] = "", [2064] = "", [2060] = "", [2059] = "" },
	[2064] = { [2068] = "", [2067] = "", [2065] = "", [2069] = "", [2061] = "", [2063] = "", [2060] = "", [2059] = "" },
	[2065] = { [2068] = "", [2062] = "", [2064] = "", [2070] = "", [2061] = "", [2066] = "", [2060] = "", [2069] = "" },
	[2066] = { [2065] = "", [2070] = "", [2061] = "", [2062] = "", [2069] = "" },
	[2067] = { [2068] = "", [2072] = "", [2064] = "", [2071] = "", [3466] = "", [2063] = "" },
	[2068] = { [2073] = "", [2067] = "", [2064] = "", [2065] = "", [2071] = "", [2069] = "", [2072] = "", [2063] = "" },
	[2069] = { [2068] = "", [2072] = "", [2064] = "", [2070] = "", [2074] = "", [2066] = "", [2073] = "", [2065] = "" },
	[2070] = { [2065] = "", [2074] = "", [2066] = "", [2073] = "", [2069] = "" },
	[2071] = { [2068] = "", [2067] = "", [2842] = "", [2072] = "" },
	[2072] = { [2068] = "", [2067] = "", [2073] = "", [2071] = "", [2069] = "" },
	[2073] = { [2068] = "", [2072] = "", [2074] = "", [2070] = "", [2069] = "" },
	[2074] = { [2070] = "", [2073] = "", [2069] = "" },
	[2075] = { [2079] = "", [2078] = "", [2076] = "" },
	[2076] = { [2077] = "", [2075] = "", [2080] = "", [2078] = "", [2079] = "" },
	[2077] = { [2080] = "", [2079] = "", [2076] = "" },
	[2078] = { [2075] = "", [2079] = "", [2082] = "", [2081] = "", [2076] = "" },
	[2079] = { [3465] = "", [2077] = "", [2082] = "", [2081] = "", [2075] = "", [2080] = "", [2078] = "", [2076] = "" },
	[2080] = { [2120] = "", [2077] = "", [2079] = "", [2082] = "", [3465] = "", [2076] = "" },
	[2081] = { [2082] = "", [2079] = "", [2084] = "", [2078] = "", [2085] = "" },
	[2082] = { [3465] = "", [2079] = "", [2084] = "", [2085] = "", [2080] = "", [2078] = "", [2081] = "" },
	[2084] = { [2085] = "", [2087] = "", [2088] = "", [2081] = "", [2082] = "" },
	[2085] = { [2082] = "", [2087] = "", [2088] = "", [2084] = "", [2081] = "", [3465] = "" },
	[2087] = { [2090] = "", [2085] = "", [2088] = "", [2091] = "", [2084] = "" },
	[2088] = { [2090] = "", [2085] = "", [2087] = "", [2084] = "", [3465] = "", [2091] = "" },
	[2090] = { [2093] = "", [2094] = "", [2087] = "", [2088] = "", [2091] = "" },
	[2091] = { [2090] = "", [2093] = "", [2094] = "", [2087] = "", [2088] = "" },
	[2093] = { [2090] = "", [2094] = "", [2097] = "", [2091] = "", [2096] = "" },
	[2094] = { [2090] = "", [2093] = "", [3469] = "", [2096] = "", [2097] = "", [2091] = "" },
	[2096] = { [2093] = "", [2094] = "", [2100] = "", [2097] = "", [2099] = "" },
	[2097] = { [2093] = "", [2096] = "", [2100] = "", [3469] = "", [2099] = "", [2094] = "" },
	[2099] = { [2103] = "", [2096] = "", [2100] = "", [2097] = "", [3472] = "" },
	[2100] = { [2103] = "", [2096] = "", [3468] = "", [3469] = "", [2097] = "", [2099] = "", [3472] = "" },
	[2103] = { [2107] = "", [3468] = "", [2105] = "", [2100] = "", [2106] = "", [2099] = "", [3472] = "" },
	[2105] = { [2106] = "", [2048] = "", [2103] = "", [2049] = "", [2050] = "", [3472] = "" },
	[2106] = { [2107] = "", [2103] = "", [2105] = "", [3468] = "", [2049] = "", [2050] = "", [3472] = "" },
	[2107] = { [2106] = "", [2103] = "", [3468] = "", [2050] = "" },
	[2120] = { [2121] = "", [3465] = "", [2080] = "" },
	[2121] = { [2122] = "", [2120] = "" },
	[2122] = { [2123] = "", [2121] = "" },
	[2123] = { [2124] = "", [2122] = "" },
	[2124] = { [2123] = "", [2125] = "" },
	[2125] = { [2126] = "", [2124] = "" },
	[2126] = { [2125] = "", [2127] = "" },
	[2127] = { [2126] = "", [2128] = "" },
	[2128] = { [2127] = "", [2129] = "" },
	[2129] = { [2130] = "", [2128] = "" },
	[2130] = { [2129] = "", [2131] = "" },
	[2131] = { [2130] = "" },
	[2144] = { [2148] = "", [2149] = "", [2145] = "" },
	[2145] = { [2146] = "", [2149] = "", [2144] = "", [2150] = "", [2148] = "" },
	[2146] = { [2147] = "", [2149] = "", [2151] = "", [2150] = "", [2145] = "" },
	[2147] = { [2146] = "", [2151] = "", [2150] = "" },
	[2148] = {
		[3471] = "",
		[2149] = "",
		[2144] = "",
		[2152] = "",
		[3470] = "",
		[3468] = "",
		[3469] = "",
		[2153] = "",
		[2145] = "",
	},
	[2149] = { [2148] = "", [2152] = "", [2153] = "", [2146] = "", [2144] = "", [2154] = "", [2150] = "", [2145] = "" },
	[2150] = { [2146] = "", [2153] = "", [2155] = "", [2149] = "", [2147] = "", [2154] = "", [2151] = "", [2145] = "" },
	[2151] = { [2146] = "", [2155] = "", [2154] = "", [2150] = "", [2147] = "" },
	[2152] = { [2148] = "", [3468] = "", [2153] = "", [2149] = "", [2156] = "", [2157] = "", [2107] = "" },
	[2153] = { [2148] = "", [2156] = "", [2150] = "", [2149] = "", [2158] = "", [2154] = "", [2157] = "", [2152] = "" },
	[2154] = { [2158] = "", [2157] = "", [2153] = "", [2149] = "", [2151] = "", [2159] = "", [2150] = "", [2155] = "" },
	[2155] = { [2158] = "", [2159] = "", [2154] = "", [2150] = "", [2151] = "" },
	[2156] = { [2153] = "", [2100] = "", [2050] = "", [2157] = "", [2152] = "" },
	[2157] = { [2158] = "", [2153] = "", [3471] = "", [3470] = "", [2156] = "", [2154] = "", [2152] = "" },
	[2158] = { [3470] = "", [2155] = "", [3471] = "", [2153] = "", [2154] = "", [2159] = "", [2157] = "" },
	[2159] = { [2158] = "", [3471] = "", [3470] = "", [2154] = "", [2155] = "" },
	[2168] = {
		[3623] = "Jump1",
		[3622] = "Jump1",
		[2170] = "",
		[3604] = "",
		[2172] = "",
		[3605] = "",
		[2171] = "",
		[2169] = "",
	},
	[2169] = { [2172] = "", [3604] = "", [2168] = "", [3605] = "", [2171] = "" },
	[2170] = { [2174] = "", [3624] = "Jump1", [2168] = "", [3623] = "Jump1", [2171] = "", [2173] = "" },
	[2171] = {
		[2174] = "",
		[2175] = "",
		[2173] = "",
		[2169] = "",
		[2168] = "",
		[3623] = "Jump1",
		[2172] = "",
		[2170] = "",
	},
	[2172] = { [2174] = "", [2175] = "", [2168] = "", [2171] = "", [2169] = "" },
	[2173] = {
		[2174] = "",
		[3624] = "Jump1",
		[2176] = "",
		[3623] = "Jump1",
		[3620] = "",
		[2177] = "",
		[2171] = "",
		[2170] = "",
	},
	[2174] = { [2176] = "", [2175] = "", [2178] = "", [2173] = "", [2172] = "", [2177] = "", [2171] = "", [2170] = "" },
	[2175] = { [2174] = "", [2178] = "", [2172] = "", [2177] = "", [2171] = "" },
	[2176] = { [2174] = "", [807] = "", [3624] = "Jump1", [3620] = "", [806] = "", [2177] = "", [2173] = "" },
	[2177] = { [807] = "", [2178] = "", [2173] = "", [2174] = "", [2175] = "", [2176] = "", [808] = "" },
	[2178] = { [2174] = "", [808] = "", [2177] = "", [809] = "", [2175] = "" },
	[2179] = { [2820] = "", [2180] = "", [2819] = "", [1320] = "", [2183] = "", [1319] = "", [2184] = "" },
	[2180] = { [1321] = "", [2183] = "", [2179] = "", [1320] = "", [2185] = "", [2181] = "", [1319] = "", [2184] = "" },
	[2181] = { [1322] = "", [2180] = "", [2185] = "", [1321] = "", [1320] = "", [2186] = "", [2182] = "", [2184] = "" },
	[2182] = { [1322] = "", [1321] = "", [2185] = "", [905] = "", [897] = "", [2186] = "", [901] = "", [2181] = "" },
	[2183] = { [2180] = "", [2179] = "", [2188] = "", [2184] = "", [2818] = "", [2819] = "", [2187] = "" },
	[2184] = { [2183] = "", [2180] = "", [2179] = "", [2188] = "", [2189] = "", [2181] = "", [2185] = "", [2187] = "" },
	[2185] = { [2188] = "", [2180] = "", [2186] = "", [2190] = "", [2189] = "", [2181] = "", [2182] = "", [2184] = "" },
	[2186] = { [901] = "", [905] = "", [2185] = "", [2190] = "", [2189] = "", [2181] = "", [2182] = "", [909] = "" },
	[2187] = { [2183] = "", [2818] = "", [2188] = "", [2191] = "", [2184] = "", [2819] = "", [2192] = "" },
	[2188] = { [2191] = "", [2183] = "", [2185] = "", [2193] = "", [2189] = "", [2192] = "", [2187] = "", [2184] = "" },
	[2189] = { [2192] = "", [2194] = "", [2185] = "", [2188] = "", [2193] = "", [2186] = "", [2190] = "", [2184] = "" },
	[2190] = { [2193] = "", [909] = "", [2185] = "", [905] = "", [2189] = "", [2186] = "", [913] = "", [2194] = "" },
	[2191] = { [2362] = "", [2195] = "", [2364] = "", [2188] = "", [2196] = "", [2192] = "", [2187] = "" },
	[2192] = { [2189] = "", [2195] = "", [2197] = "", [2188] = "", [2191] = "", [2193] = "", [2196] = "", [2187] = "" },
	[2193] = { [2196] = "", [2190] = "", [2194] = "", [2188] = "", [2189] = "", [2198] = "", [2197] = "", [2192] = "" },
	[2194] = { [917] = "", [2197] = "", [2189] = "", [2190] = "", [2193] = "", [2198] = "", [913] = "", [909] = "" },
	[2195] = { [2362] = "", [2200] = "", [2364] = "", [2192] = "", [2191] = "", [2366] = "", [2199] = "", [2196] = "" },
	[2196] = { [2199] = "", [2195] = "", [2193] = "", [2197] = "", [2191] = "", [2201] = "", [2200] = "", [2192] = "" },
	[2197] = { [2202] = "", [2196] = "", [2194] = "", [2201] = "", [2193] = "", [2198] = "", [2200] = "", [2192] = "" },
	[2198] = { [2202] = "", [921] = "", [917] = "", [2197] = "", [2193] = "", [2201] = "", [913] = "", [2194] = "" },
	[2199] = { [2195] = "", [2364] = "", [2366] = "", [2200] = "", [2196] = "" },
	[2200] = { [2195] = "", [2201] = "", [2197] = "", [2199] = "", [2196] = "" },
	[2201] = { [2202] = "", [2197] = "", [2198] = "", [2200] = "", [2196] = "" },
	[2202] = { [2197] = "", [921] = "", [2198] = "", [917] = "", [2201] = "" },
	[2203] = { [2210] = "", [2211] = "", [2808] = "", [2358] = "", [2204] = "" },
	[2204] = { [2210] = "", [2211] = "", [2205] = "", [2359] = "", [2212] = "", [2203] = "", [2358] = "", [2808] = "" },
	[2205] = {
		[2211] = "",
		[2355] = "",
		[2206] = "",
		[2359] = "",
		[2204] = "",
		[2212] = "",
		[2360] = "",
		[2358] = "",
		[2213] = "",
	},
	[2206] = { [2360] = "", [2205] = "", [2359] = "", [2214] = "", [2212] = "", [2207] = "", [2358] = "", [2213] = "" },
	[2207] = {
		[2360] = "",
		[2856] = "",
		[2206] = "",
		[2208] = "",
		[2213] = "",
		[2214] = "",
		[2855] = "",
		[2359] = "",
		[2357] = "",
		[2215] = "",
	},
	[2208] = { [2360] = "", [2856] = "", [2214] = "", [2207] = "", [2846] = "", [2215] = "" },
	[2210] = { [2211] = "", [2217] = "", [2203] = "", [2218] = "", [2204] = "" },
	[2211] = { [2210] = "", [2212] = "", [2219] = "", [2217] = "", [2205] = "", [2218] = "", [2203] = "", [2204] = "" },
	[2212] = { [2213] = "", [2205] = "", [2219] = "", [2211] = "", [2206] = "", [2218] = "", [2220] = "", [2204] = "" },
	[2213] = { [2221] = "", [2212] = "", [2219] = "", [2214] = "", [2206] = "", [2207] = "", [2220] = "", [2205] = "" },
	[2214] = { [2220] = "", [2222] = "", [2206] = "", [2215] = "", [2221] = "", [2207] = "", [2208] = "", [2213] = "" },
	[2215] = { [2221] = "", [2222] = "", [2214] = "", [2207] = "", [2208] = "", [2846] = "" },
	[2217] = { [2210] = "", [2211] = "" },
	[2218] = { [2210] = "", [2211] = "", [2224] = "", [2212] = "", [2226] = "", [2219] = "", [2225] = "" },
	[2219] = { [2225] = "", [2212] = "", [2227] = "", [2211] = "", [2226] = "", [2218] = "", [2220] = "", [2213] = "" },
	[2220] = { [2214] = "", [2212] = "", [2219] = "", [2228] = "", [2221] = "", [2226] = "", [2227] = "", [2213] = "" },
	[2221] = { [2215] = "", [2222] = "", [2227] = "", [2214] = "", [2229] = "", [2228] = "", [2220] = "", [2213] = "" },
	[2222] = { [2228] = "", [2214] = "", [2221] = "", [2229] = "", [2215] = "" },
	[2224] = { [2232] = "", [2231] = "", [2218] = "", [2812] = "", [2225] = "" },
	[2225] = { [2219] = "", [2232] = "", [2231] = "", [2218] = "", [2224] = "", [2226] = "", [2233] = "" },
	[2226] = { [2233] = "", [2232] = "", [2219] = "", [2234] = "", [2227] = "", [2218] = "", [2220] = "", [2225] = "" },
	[2227] = { [2233] = "", [2235] = "", [2219] = "", [2228] = "", [2221] = "", [2226] = "", [2220] = "", [2234] = "" },
	[2228] = { [2229] = "", [2222] = "", [2227] = "", [2235] = "", [2221] = "", [2236] = "", [2220] = "", [2234] = "" },
	[2229] = { [2235] = "", [2222] = "", [2228] = "", [2221] = "", [2236] = "" },
	[2231] = { [2232] = "", [2814] = "", [2239] = "", [2812] = "", [2224] = "", [2238] = "", [2225] = "" },
	[2232] = { [2238] = "", [2240] = "", [2226] = "", [2231] = "", [2233] = "", [2224] = "", [2239] = "", [2225] = "" },
	[2233] = { [2239] = "", [2232] = "", [2227] = "", [2241] = "", [2234] = "", [2226] = "", [2240] = "", [2225] = "" },
	[2234] = { [2228] = "", [2240] = "", [2227] = "", [2241] = "", [2242] = "", [2226] = "", [2235] = "", [2233] = "" },
	[2235] = { [2241] = "", [2229] = "", [2227] = "", [2228] = "", [2243] = "", [2242] = "", [2236] = "", [2234] = "" },
	[2236] = { [2242] = "", [2243] = "", [2228] = "", [2229] = "", [2235] = "" },
	[2238] = { [2239] = "", [2232] = "", [2809] = "", [2231] = "", [872] = "", [2812] = "", [2245] = "", [2246] = "" },
	[2239] = { [2240] = "", [2232] = "", [2233] = "", [2231] = "", [2247] = "", [2238] = "", [2245] = "", [2246] = "" },
	[2240] = { [2246] = "", [2232] = "", [2234] = "", [2239] = "", [2247] = "", [2248] = "", [2241] = "", [2233] = "" },
	[2241] = { [2247] = "", [2240] = "", [2235] = "", [2242] = "", [2248] = "", [2249] = "", [2234] = "", [2233] = "" },
	[2242] = { [2248] = "", [2249] = "", [2243] = "", [2235] = "", [2250] = "", [2241] = "", [2236] = "", [2234] = "" },
	[2243] = { [2249] = "", [2235] = "", [2250] = "", [2236] = "", [2242] = "" },
	[2245] = { [2253] = "", [2809] = "", [876] = "", [2239] = "", [2252] = "", [2238] = "", [872] = "", [2246] = "" },
	[2246] = { [2253] = "", [2240] = "", [2252] = "", [2239] = "", [2247] = "", [2238] = "", [2245] = "", [2254] = "" },
	[2247] = { [2254] = "", [2240] = "", [2253] = "", [2239] = "", [2248] = "", [2241] = "", [2255] = "", [2246] = "" },
	[2248] = { [2254] = "", [2240] = "", [2242] = "", [2241] = "", [2247] = "", [2256] = "", [2255] = "", [2249] = "" },
	[2249] = { [2250] = "", [2256] = "", [2243] = "", [2241] = "", [2248] = "", [2257] = "", [2255] = "", [2242] = "" },
	[2250] = { [2249] = "", [2243] = "", [2242] = "", [2256] = "", [2257] = "" },
	[2252] = { [2253] = "", [2259] = "", [872] = "", [876] = "", [2246] = "", [2245] = "", [2260] = "" },
	[2253] = { [2254] = "", [2247] = "", [2259] = "", [2261] = "", [2252] = "", [2260] = "", [2245] = "", [2246] = "" },
	[2254] = { [2253] = "", [2260] = "", [2248] = "", [2262] = "", [2247] = "", [2255] = "", [2261] = "", [2246] = "" },
	[2255] = { [2254] = "", [2256] = "", [2248] = "", [2249] = "", [2247] = "", [2263] = "", [2261] = "", [2262] = "" },
	[2256] = { [2262] = "", [2263] = "", [2250] = "", [2264] = "", [2248] = "", [2257] = "", [2255] = "", [2249] = "" },
	[2257] = { [2256] = "", [2263] = "", [2250] = "", [2264] = "", [2249] = "" },
	[2259] = { [2253] = "", [2267] = "", [2252] = "", [2260] = "" },
	[2260] = { [2253] = "", [2268] = "", [2259] = "", [2254] = "", [2252] = "", [2261] = "", [2267] = "" },
	[2261] = { [2253] = "", [2267] = "", [2269] = "", [2268] = "", [2262] = "", [2254] = "", [2255] = "", [2260] = "" },
	[2262] = { [2254] = "", [2263] = "", [2269] = "", [2268] = "", [2256] = "", [2255] = "", [2261] = "", [2270] = "" },
	[2263] = { [2269] = "", [2256] = "", [2271] = "", [2264] = "", [2262] = "", [2257] = "", [2255] = "", [2270] = "" },
	[2264] = { [2270] = "", [2256] = "", [2271] = "", [2263] = "", [2257] = "" },
	[2267] = { [2268] = "", [2274] = "", [2259] = "", [2275] = "", [2261] = "", [2260] = "" },
	[2268] = { [2274] = "", [2267] = "", [2269] = "", [2276] = "", [2262] = "", [2275] = "", [2261] = "", [2260] = "" },
	[2269] = { [2268] = "", [2263] = "", [2275] = "", [2270] = "", [2262] = "", [2277] = "", [2261] = "", [2276] = "" },
	[2270] = { [2271] = "", [2263] = "", [2269] = "", [2278] = "", [2262] = "", [2277] = "", [2264] = "", [2276] = "" },
	[2271] = { [2277] = "", [2263] = "", [2278] = "", [2264] = "", [2270] = "" },
	[2273] = { [2280] = "", [892] = "", [2848] = "", [2274] = "" },
	[2274] = { [2268] = "", [2280] = "", [2282] = "", [2273] = "", [2275] = "", [2848] = "", [2267] = "" },
	[2275] = { [2268] = "", [2282] = "", [2269] = "", [2276] = "", [2283] = "", [2274] = "", [2267] = "" },
	[2276] = { [2268] = "", [2284] = "", [2269] = "", [2282] = "", [2275] = "", [2283] = "", [2277] = "", [2270] = "" },
	[2277] = { [2285] = "", [2284] = "", [2269] = "", [2271] = "", [2278] = "", [2283] = "", [2276] = "", [2270] = "" },
	[2278] = { [2284] = "", [2271] = "", [2277] = "", [2285] = "", [2270] = "" },
	[2280] = { [2849] = "", [892] = "", [2273] = "", [2848] = "", [2287] = "", [896] = "", [2274] = "" },
	[2282] = { [2289] = "", [2290] = "", [2847] = "", [2283] = "", [2275] = "", [2276] = "", [2274] = "" },
	[2283] = { [2289] = "", [2284] = "", [2282] = "", [2291] = "", [2277] = "", [2275] = "", [2290] = "", [2276] = "" },
	[2284] = { [2290] = "", [2292] = "", [2285] = "", [2291] = "", [2278] = "", [2283] = "", [2277] = "", [2276] = "" },
	[2285] = { [2284] = "", [2291] = "", [2292] = "", [2278] = "", [2277] = "" },
	[2287] = { [2849] = "", [2280] = "", [892] = "", [2294] = "", [2848] = "", [2295] = "", [896] = "", [900] = "" },
	[2289] = { [2847] = "", [2290] = "", [2295] = "", [2296] = "", [2283] = "", [2282] = "", [2297] = "" },
	[2290] = { [2296] = "", [2289] = "", [2282] = "", [2291] = "", [2284] = "", [2283] = "", [2298] = "", [2297] = "" },
	[2291] = { [2285] = "", [2284] = "", [2290] = "", [2292] = "", [2299] = "", [2283] = "", [2298] = "", [2297] = "" },
	[2292] = { [2284] = "", [2285] = "", [2291] = "", [2299] = "", [2298] = "" },
	[2294] = { [2849] = "", [2302] = "", [2287] = "", [900] = "", [896] = "", [2295] = "" },
	[2295] = { [2303] = "", [2289] = "", [2296] = "", [2294] = "", [2287] = "", [2849] = "", [2302] = "" },
	[2296] = { [2303] = "", [2289] = "", [2290] = "", [2302] = "", [2295] = "", [2304] = "", [2297] = "" },
	[2297] = { [2303] = "", [2289] = "", [2296] = "", [2291] = "", [2305] = "", [2304] = "", [2298] = "", [2290] = "" },
	[2298] = { [2306] = "", [2292] = "", [2290] = "", [2291] = "", [2305] = "", [2304] = "", [2299] = "", [2297] = "" },
	[2299] = { [2306] = "", [2291] = "", [2305] = "", [2292] = "", [2298] = "" },
	[2302] = { [2303] = "", [2310] = "", [2296] = "", [2294] = "", [2309] = "", [2295] = "" },
	[2303] = { [2309] = "", [2302] = "", [2296] = "", [2310] = "", [2311] = "", [2295] = "", [2304] = "", [2297] = "" },
	[2304] = { [2303] = "", [2310] = "", [2296] = "", [2305] = "", [2311] = "", [2312] = "", [2298] = "", [2297] = "" },
	[2305] = { [2306] = "", [2311] = "", [2312] = "", [2313] = "", [2299] = "", [2304] = "", [2298] = "", [2297] = "" },
	[2306] = { [2312] = "", [2313] = "", [2299] = "", [2305] = "", [2298] = "" },
	[2309] = { [2316] = "", [2302] = "", [2303] = "", [2315] = "", [2310] = "", [2317] = "" },
	[2310] = { [2303] = "", [2302] = "", [2316] = "", [2304] = "", [2311] = "", [2309] = "", [2317] = "", [2318] = "" },
	[2311] = { [2303] = "", [2310] = "", [2312] = "", [2319] = "", [2305] = "", [2304] = "", [2317] = "", [2318] = "" },
	[2312] = { [2306] = "", [2305] = "", [2313] = "", [2319] = "", [2311] = "", [2304] = "", [2320] = "", [2318] = "" },
	[2313] = { [2306] = "", [2319] = "", [2312] = "", [2321] = "", [2305] = "", [2320] = "" },
	[2315] = { [2316] = "", [2323] = "", [2309] = "", [2322] = "" },
	[2316] = { [2324] = "", [2310] = "", [2323] = "", [2315] = "", [2322] = "", [2317] = "", [2309] = "" },
	[2317] = { [2324] = "", [2310] = "", [2323] = "", [2325] = "", [2311] = "", [2309] = "", [2316] = "", [2318] = "" },
	[2318] = { [2324] = "", [2310] = "", [2312] = "", [2319] = "", [2311] = "", [2325] = "", [2317] = "", [2326] = "" },
	[2319] = { [2320] = "", [2313] = "", [2312] = "", [2326] = "", [2311] = "", [2325] = "", [2318] = "" },
	[2320] = { [2326] = "", [2313] = "", [2319] = "", [2321] = "", [2312] = "" },
	[2321] = { [2313] = "", [2731] = "MultiJump", [2730] = "MultiJump", [2320] = "" },
	[2322] = { [2316] = "", [2323] = "", [2315] = "", [2330] = "", [2329] = "" },
	[2323] = { [2316] = "", [2324] = "", [2322] = "", [2315] = "", [2330] = "", [2331] = "", [2317] = "", [2329] = "" },
	[2324] = { [2316] = "", [2331] = "", [2323] = "", [2332] = "", [2330] = "", [2325] = "", [2317] = "", [2318] = "" },
	[2325] = { [2324] = "", [2319] = "", [2331] = "", [2332] = "", [2333] = "", [2326] = "", [2317] = "", [2318] = "" },
	[2326] = { [2333] = "", [2729] = "Jump", [2319] = "", [2320] = "", [2325] = "", [2332] = "", [2318] = "" },
	[2329] = { [2336] = "", [2322] = "", [2323] = "", [2330] = "", [2337] = "" },
	[2330] = { [2324] = "", [2338] = "", [2323] = "", [2336] = "", [2331] = "", [2337] = "", [2322] = "", [2329] = "" },
	[2331] = { [2324] = "", [2338] = "", [2323] = "", [2332] = "", [2330] = "", [2325] = "", [2337] = "", [2339] = "" },
	[2332] = { [2324] = "", [2338] = "", [2339] = "", [2326] = "", [2340] = "", [2325] = "", [2333] = "", [2331] = "" },
	[2333] = { [2340] = "", [2332] = "", [2326] = "", [2325] = "", [2339] = "", [2729] = "Jump" },
	[2336] = { [2330] = "", [2337] = "", [2329] = "" },
	[2337] = { [2338] = "", [2331] = "", [2330] = "", [2336] = "", [2329] = "" },
	[2338] = { [2339] = "", [2332] = "", [2330] = "", [2337] = "", [2795] = "", [2331] = "" },
	[2339] = { [2333] = "", [2338] = "", [2331] = "", [2332] = "", [2340] = "" },
	[2340] = { [2333] = "", [2339] = "", [2332] = "" },
	[2343] = { [2344] = "", [2346] = "", [2347] = "" },
	[2344] = { [2347] = "", [2343] = "", [2348] = "", [2346] = "" },
	[2346] = { [2347] = "", [2343] = "", [2349] = "", [2344] = "", [2350] = "" },
	[2347] = { [2350] = "", [2346] = "", [2351] = "", [2349] = "", [2344] = "", [2348] = "", [2343] = "" },
	[2348] = { [2347] = "", [2350] = "", [2344] = "", [2351] = "" },
	[2349] = { [2350] = "", [2352] = "", [2353] = "", [2805] = "", [2347] = "", [2346] = "" },
	[2350] = { [2347] = "", [2346] = "", [2353] = "", [2352] = "", [2349] = "", [2354] = "", [2348] = "", [2351] = "" },
	[2351] = { [2350] = "", [2354] = "", [2353] = "", [2348] = "", [2347] = "" },
	[2352] = { [2350] = "", [2805] = "", [2353] = "", [2355] = "", [2349] = "", [2356] = "" },
	[2353] = { [2350] = "", [2352] = "", [2354] = "", [2356] = "", [2349] = "", [2355] = "", [2357] = "", [2351] = "" },
	[2354] = { [2350] = "", [2353] = "", [2356] = "", [2851] = "", [2858] = "", [2357] = "", [2351] = "" },
	[2355] = {
		[2805] = "",
		[2359] = "",
		[2808] = "",
		[2205] = "",
		[2353] = "",
		[2356] = "",
		[2807] = "",
		[2358] = "",
		[2352] = "",
	},
	[2356] = { [2358] = "", [2352] = "", [2353] = "", [2355] = "", [2354] = "", [2360] = "", [2359] = "", [2357] = "" },
	[2357] = { [2858] = "", [2360] = "", [2354] = "", [2356] = "", [2851] = "", [2207] = "", [2359] = "", [2353] = "" },
	[2358] = {
		[2355] = "",
		[2206] = "",
		[2203] = "",
		[2359] = "",
		[2204] = "",
		[2205] = "",
		[2356] = "",
		[2807] = "",
		[2808] = "",
	},
	[2359] = {
		[2360] = "",
		[2355] = "",
		[2206] = "",
		[2357] = "",
		[2204] = "",
		[2205] = "",
		[2356] = "",
		[2207] = "",
		[2358] = "",
	},
	[2360] = {
		[2850] = "",
		[2796] = "",
		[2206] = "",
		[2359] = "",
		[2205] = "",
		[2855] = "",
		[2356] = "",
		[2858] = "",
		[2207] = "",
		[2208] = "",
		[2357] = "",
	},
	[2361] = { [2362] = "", [283] = "", [2364] = "", [2363] = "", [288] = "" },
	[2362] = { [2195] = "", [2364] = "", [2191] = "", [2363] = "", [2361] = "" },
	[2363] = { [2362] = "", [288] = "", [2364] = "", [2854] = "", [283] = "", [2366] = "", [2361] = "", [293] = "" },
	[2364] = { [2362] = "", [2195] = "", [2854] = "", [2199] = "", [2191] = "", [2363] = "", [2361] = "", [2366] = "" },
	[2366] = { [2195] = "", [2364] = "", [2363] = "", [2199] = "", [2854] = "" },
	[2367] = { [2375] = "", [2374] = "", [2861] = "Jump", [2200] = "", [2368] = "", [2199] = "" },
	[2368] = { [2376] = "", [2369] = "", [2374] = "", [2201] = "", [2367] = "", [2200] = "", [2375] = "" },
	[2369] = { [2376] = "", [2370] = "", [2201] = "", [2202] = "", [2375] = "", [2368] = "", [2377] = "" },
	[2370] = { [2376] = "", [2369] = "", [2378] = "", [2202] = "", [2371] = "", [921] = "", [2377] = "" },
	[2371] = {
		[2375] = "",
		[2370] = "",
		[2372] = "",
		[2378] = "",
		[2382] = "",
		[2859] = "",
		[2377] = "",
		[922] = "",
		[921] = "",
		[2379] = "",
	},
	[2372] = { [2379] = "", [2380] = "", [2378] = "", [923] = "", [922] = "", [2373] = "", [2371] = "" },
	[2373] = { [924] = "", [2379] = "", [2380] = "", [2372] = "", [923] = "" },
	[2374] = { [2375] = "", [2861] = "Jump", [2382] = "", [2367] = "", [2368] = "", [2381] = "" },
	[2375] = {
		[2383] = "",
		[2382] = "",
		[2368] = "",
		[2381] = "",
		[2376] = "",
		[2369] = "",
		[2374] = "",
		[2367] = "",
		[2371] = "",
	},
	[2376] = { [2375] = "", [2383] = "", [2369] = "", [2370] = "", [2382] = "", [2384] = "", [2368] = "", [2377] = "" },
	[2377] = { [2376] = "", [2370] = "", [2383] = "", [2378] = "", [2369] = "", [2384] = "", [2385] = "", [2371] = "" },
	[2378] = { [2377] = "", [2370] = "", [2372] = "", [2386] = "", [2379] = "", [2384] = "", [2385] = "", [2371] = "" },
	[2379] = { [2386] = "", [2373] = "", [2372] = "", [2378] = "", [2380] = "", [2385] = "", [2371] = "" },
	[2380] = { [2379] = "", [2372] = "", [2386] = "", [2373] = "" },
	[2381] = { [2375] = "", [2875] = "", [2374] = "", [2382] = "", [2861] = "Jump" },
	[2382] = { [2376] = "", [2383] = "", [2374] = "", [2371] = "", [2375] = "", [2860] = "", [2381] = "" },
	[2383] = { [2375] = "", [2876] = "", [2376] = "", [2382] = "", [2384] = "", [2377] = "" },
	[2384] = { [2376] = "", [2383] = "", [2378] = "", [2385] = "", [2377] = "" },
	[2385] = { [2379] = "", [2378] = "", [2384] = "", [2386] = "", [2377] = "" },
	[2386] = { [2379] = "", [2380] = "", [2378] = "", [2385] = "" },
	[2388] = { [2389] = "", [2398] = "", [2397] = "" },
	[2389] = { [2388] = "", [2390] = "", [2397] = "", [2398] = "", [2399] = "" },
	[2390] = { [2391] = "", [2400] = "", [2389] = "", [2398] = "", [2399] = "" },
	[2391] = { [2390] = "", [2400] = "", [2392] = "", [2399] = "", [2401] = "" },
	[2392] = { [2391] = "", [158] = "", [2393] = "", [2980] = "", [2402] = "", [2400] = "", [2401] = "" },
	[2393] = {
		[159] = "",
		[2403] = "",
		[2394] = "",
		[158] = "",
		[2980] = "",
		[2402] = "",
		[153] = "",
		[2392] = "",
		[2401] = "",
	},
	[2394] = { [2404] = "", [158] = "", [2393] = "", [159] = "", [2402] = "", [2403] = "", [2395] = "", [160] = "" },
	[2395] = { [2404] = "", [160] = "", [2396] = "", [2405] = "", [161] = "", [2403] = "", [159] = "", [2394] = "" },
	[2396] = { [2404] = "", [162] = "", [2903] = "", [2405] = "", [161] = "", [2902] = "", [2395] = "", [160] = "" },
	[2397] = { [2388] = "", [2406] = "", [2389] = "", [2407] = "", [2398] = "" },
	[2398] = { [2388] = "", [2408] = "", [2406] = "", [2397] = "", [2389] = "", [2407] = "", [2399] = "", [2390] = "" },
	[2399] = { [2391] = "", [2408] = "", [2400] = "", [2407] = "", [2389] = "", [2398] = "", [2409] = "", [2390] = "" },
	[2400] = { [2391] = "", [2409] = "", [2408] = "", [2392] = "", [2410] = "", [2390] = "", [2399] = "", [2401] = "" },
	[2401] = { [2391] = "", [2411] = "", [2400] = "", [2409] = "", [2410] = "", [2393] = "", [2402] = "", [2392] = "" },
	[2402] = { [2410] = "", [2411] = "", [2393] = "", [2394] = "", [2392] = "", [2403] = "", [2412] = "", [2401] = "" },
	[2403] = { [2404] = "", [2411] = "", [2393] = "", [2395] = "", [2402] = "", [2413] = "", [2412] = "", [2394] = "" },
	[2404] = { [2412] = "", [2414] = "", [2396] = "", [2405] = "", [2413] = "", [2403] = "", [2395] = "", [2394] = "" },
	[2405] = { [2404] = "", [2903] = "", [2396] = "", [2902] = "", [161] = "", [2414] = "", [2395] = "", [2413] = "" },
	[2406] = { [2397] = "", [2398] = "", [2407] = "", [2416] = "", [2415] = "" },
	[2407] = { [2415] = "", [2408] = "", [2416] = "", [2397] = "", [2417] = "", [2398] = "", [2399] = "", [2406] = "" },
	[2408] = { [2416] = "", [2409] = "", [2400] = "", [2418] = "", [2417] = "", [2407] = "", [2399] = "", [2398] = "" },
	[2409] = { [2417] = "", [2408] = "", [2400] = "", [2418] = "", [2410] = "", [2419] = "", [2399] = "", [2401] = "" },
	[2410] = { [2420] = "", [2409] = "", [2400] = "", [2418] = "", [2419] = "", [2402] = "", [2411] = "", [2401] = "" },
	[2411] = { [2420] = "", [2421] = "", [2419] = "", [2402] = "", [2410] = "", [2403] = "", [2412] = "", [2401] = "" },
	[2412] = { [2404] = "", [2411] = "", [2420] = "", [2422] = "", [2402] = "", [2403] = "", [2421] = "", [2413] = "" },
	[2413] = { [2404] = "", [2421] = "", [2414] = "", [2405] = "", [2423] = "", [2422] = "", [2412] = "", [2403] = "" },
	[2414] = { [2404] = "", [2405] = "", [2423] = "", [2422] = "", [2902] = "", [2413] = "" },
	[2415] = { [2406] = "", [2407] = "", [2424] = "", [2425] = "", [2416] = "" },
	[2416] = { [2424] = "", [2408] = "", [2426] = "", [2406] = "", [2417] = "", [2407] = "", [2425] = "", [2415] = "" },
	[2417] = { [2425] = "", [2408] = "", [2409] = "", [2416] = "", [2427] = "", [2407] = "", [2426] = "", [2418] = "" },
	[2418] = { [2417] = "", [2409] = "", [2410] = "", [2428] = "", [2427] = "", [2419] = "", [2426] = "", [2408] = "" },
	[2419] = { [2420] = "", [2409] = "", [2427] = "", [2418] = "", [2410] = "", [2411] = "", [2429] = "", [2428] = "" },
	[2420] = { [2430] = "", [2429] = "", [2410] = "", [2428] = "", [2419] = "", [2421] = "", [2412] = "", [2411] = "" },
	[2421] = { [2430] = "", [2411] = "", [2429] = "", [2420] = "", [2431] = "", [2422] = "", [2412] = "", [2413] = "" },
	[2422] = { [2431] = "", [2421] = "", [2430] = "", [2432] = "", [2423] = "", [2414] = "", [2412] = "", [2413] = "" },
	[2423] = { [2431] = "", [2902] = "", [2432] = "", [2422] = "", [2414] = "", [2413] = "" },
	[2424] = { [2434] = "", [2416] = "", [2433] = "", [2415] = "", [2425] = "" },
	[2425] = { [2433] = "", [2435] = "", [2434] = "", [2416] = "", [2417] = "", [2415] = "", [2426] = "", [2424] = "" },
	[2426] = { [2436] = "", [2418] = "", [2434] = "", [2416] = "", [2417] = "", [2435] = "", [2425] = "", [2427] = "" },
	[2427] = { [2428] = "", [2419] = "", [2437] = "", [2418] = "", [2436] = "", [2435] = "", [2426] = "", [2417] = "" },
	[2428] = { [2420] = "", [2429] = "", [2437] = "", [2418] = "", [2427] = "", [2438] = "", [2436] = "", [2419] = "" },
	[2429] = { [2420] = "", [2439] = "", [2437] = "", [2428] = "", [2419] = "", [2438] = "", [2421] = "", [2430] = "" },
	[2430] = { [2420] = "", [2429] = "", [2438] = "", [2431] = "", [2440] = "", [2422] = "", [2421] = "", [2439] = "" },
	[2431] = { [2430] = "", [2440] = "", [2439] = "", [2421] = "", [2423] = "", [2422] = "", [2441] = "", [2432] = "" },
	[2432] = { [2431] = "", [2440] = "", [2902] = "", [2423] = "", [2422] = "", [2441] = "" },
	[2433] = { [2434] = "", [2443] = "", [2442] = "", [2425] = "", [2424] = "" },
	[2434] = { [2442] = "", [2426] = "", [2443] = "", [2444] = "", [2433] = "", [2424] = "", [2425] = "", [2435] = "" },
	[2435] = { [2445] = "", [2443] = "", [2434] = "", [2427] = "", [2436] = "", [2444] = "", [2425] = "", [2426] = "" },
	[2436] = { [2445] = "", [2444] = "", [2437] = "", [2446] = "", [2427] = "", [2435] = "", [2426] = "", [2428] = "" },
	[2437] = { [2445] = "", [2429] = "", [2447] = "", [2428] = "", [2436] = "", [2438] = "", [2427] = "", [2446] = "" },
	[2438] = { [2430] = "", [2429] = "", [2437] = "", [2428] = "", [2448] = "", [2446] = "", [2439] = "", [2447] = "" },
	[2439] = { [2430] = "", [2429] = "", [2447] = "", [2431] = "", [2448] = "", [2438] = "", [2449] = "", [2440] = "" },
	[2440] = { [2430] = "", [2449] = "", [2448] = "", [2439] = "", [2450] = "", [2431] = "", [2441] = "", [2432] = "" },
	[2441] = { [2431] = "", [2440] = "", [2450] = "", [2449] = "", [2432] = "" },
	[2442] = { [2443] = "", [2433] = "", [2452] = "", [2434] = "", [2451] = "" },
	[2443] = { [2442] = "", [2435] = "", [2434] = "", [2444] = "", [2433] = "", [2452] = "", [2453] = "", [2451] = "" },
	[2444] = { [2445] = "", [2452] = "", [2443] = "", [2454] = "", [2436] = "", [2435] = "", [2453] = "", [2434] = "" },
	[2445] = { [2453] = "", [2437] = "", [2444] = "", [2446] = "", [2436] = "", [2435] = "", [2454] = "", [2455] = "" },
	[2446] = { [2445] = "", [2454] = "", [2437] = "", [2447] = "", [2436] = "", [2438] = "", [2456] = "", [2455] = "" },
	[2447] = { [2457] = "", [2439] = "", [2437] = "", [2446] = "", [2448] = "", [2438] = "", [2456] = "", [2455] = "" },
	[2448] = { [2458] = "", [2439] = "", [2447] = "", [2457] = "", [2440] = "", [2438] = "", [2456] = "", [2449] = "" },
	[2449] = { [2457] = "", [2440] = "", [2450] = "", [2458] = "", [2448] = "", [2459] = "", [2441] = "", [2439] = "" },
	[2450] = { [2837] = "", [2440] = "", [2459] = "", [2839] = "", [2458] = "", [2441] = "", [2449] = "" },
	[2451] = { [2461] = "", [2443] = "", [2442] = "", [2452] = "", [2460] = "" },
	[2452] = { [2462] = "", [2460] = "", [2443] = "", [2444] = "", [2461] = "", [2442] = "", [2453] = "", [2451] = "" },
	[2453] = { [2462] = "", [2461] = "", [2443] = "", [2445] = "", [2444] = "", [2452] = "", [2454] = "", [2463] = "" },
	[2454] = { [2445] = "", [2462] = "", [2444] = "", [2446] = "", [2464] = "", [2455] = "", [2453] = "", [2463] = "" },
	[2455] = { [2445] = "", [2464] = "", [2447] = "", [2446] = "", [2465] = "", [2456] = "", [2454] = "", [2463] = "" },
	[2456] = { [2457] = "", [2466] = "", [2447] = "", [2446] = "", [2465] = "", [2448] = "", [2464] = "", [2455] = "" },
	[2457] = { [2465] = "", [2466] = "", [2447] = "", [2458] = "", [2448] = "", [2449] = "", [2456] = "", [2467] = "" },
	[2458] = { [2468] = "", [2449] = "", [2466] = "", [2457] = "", [2448] = "", [2450] = "", [2459] = "", [2467] = "" },
	[2459] = { [2468] = "", [2449] = "", [2839] = "", [2458] = "", [2450] = "", [2837] = "", [2836] = "", [2467] = "" },
	[2460] = { [103] = "", [2452] = "", [2461] = "", [2451] = "" },
	[2461] = { [2462] = "", [103] = "", [104] = "", [2460] = "", [2452] = "", [2453] = "", [2451] = "" },
	[2462] = { [2454] = "", [103] = "", [2461] = "", [104] = "", [105] = "", [2452] = "", [2453] = "", [2463] = "" },
	[2463] = { [2462] = "", [106] = "", [104] = "", [2454] = "", [105] = "", [2464] = "", [2453] = "", [2455] = "" },
	[2464] = { [2456] = "", [106] = "", [105] = "", [107] = "", [2465] = "", [2463] = "", [2454] = "", [2455] = "" },
	[2465] = { [108] = "", [2466] = "", [107] = "", [2457] = "", [106] = "", [2464] = "", [2456] = "", [2455] = "" },
	[2466] = { [109] = "", [2467] = "", [107] = "", [2457] = "", [2465] = "", [2458] = "", [2456] = "", [108] = "" },
	[2467] = { [2468] = "", [2466] = "", [110] = "", [2457] = "", [2459] = "", [2458] = "", [109] = "", [108] = "" },
	[2468] = { [2837] = "", [2836] = "", [110] = "", [2458] = "", [2459] = "", [109] = "", [2467] = "" },
	[2470] = { [2471] = "", [2330] = "", [2331] = "", [2329] = "", [2476] = "", [2475] = "", [2477] = "" },
	[2471] = { [2330] = "", [2329] = "", [2331] = "", [2332] = "", [2476] = "", [2478] = "", [2477] = "", [2470] = "" },
	[2473] = { [2333] = "", [2480] = "", [2331] = "", [2332] = "", [2479] = "", [2474] = "" },
	[2474] = { [2333] = "", [2480] = "", [2473] = "", [2332] = "", [2479] = "", [2734] = "" },
	[2475] = { [923] = "", [2379] = "", [2481] = "", [2372] = "", [2476] = "", [2373] = "", [2482] = "", [2470] = "" },
	[2476] = { [2471] = "", [2483] = "", [2481] = "", [2477] = "", [2475] = "", [2482] = "", [2470] = "" },
	[2477] = { [2471] = "", [2482] = "", [2483] = "", [2484] = "", [2476] = "", [2478] = "", [2470] = "" },
	[2478] = { [2484] = "", [2483] = "", [2471] = "", [2479] = "", [2485] = "", [2477] = "" },
	[2479] = { [2484] = "", [2480] = "", [2473] = "", [2474] = "", [2486] = "", [2485] = "", [2478] = "" },
	[2480] = { [2740] = "", [2473] = "", [2734] = "", [2479] = "", [2485] = "", [2486] = "", [2474] = "" },
	[2481] = { [2373] = "", [2379] = "", [2372] = "", [2476] = "", [2488] = "", [2475] = "", [2482] = "", [2487] = "" },
	[2482] = { [2489] = "", [2487] = "", [2481] = "", [2477] = "", [2475] = "", [2488] = "", [2476] = "", [2483] = "" },
	[2483] = { [2489] = "", [2488] = "", [2478] = "", [2490] = "", [2476] = "", [2484] = "", [2482] = "", [2477] = "" },
	[2484] = { [2489] = "", [2483] = "", [2491] = "", [2490] = "", [2479] = "", [2485] = "", [2478] = "", [2477] = "" },
	[2485] = { [2484] = "", [2480] = "", [2490] = "", [2479] = "", [2491] = "", [2486] = "", [2478] = "" },
	[2486] = { [2740] = "", [2480] = "", [2733] = "", [2479] = "", [2485] = "", [2491] = "" },
	[2487] = {
		[2481] = "",
		[2385] = "",
		[648] = "",
		[2379] = "",
		[658] = "",
		[2488] = "",
		[3637] = "",
		[2482] = "",
		[3641] = "",
	},
	[2488] = {
		[2489] = "",
		[3637] = "",
		[3663] = "",
		[3641] = "",
		[3640] = "",
		[2481] = "",
		[3639] = "",
		[2483] = "",
		[2482] = "",
		[2487] = "",
	},
	[2489] = {
		[2484] = "",
		[3637] = "",
		[3641] = "",
		[3640] = "",
		[2490] = "",
		[3639] = "",
		[2488] = "",
		[2482] = "",
		[2483] = "",
	},
	[2490] = { [2489] = "", [2484] = "", [3639] = "", [2485] = "", [2491] = "", [2483] = "" },
	[2491] = { [2490] = "", [3639] = "", [2485] = "", [2486] = "", [2484] = "" },
	[2493] = { [2494] = "", [2502] = "", [2503] = "" },
	[2494] = { [2493] = "", [2502] = "", [2503] = "", [2504] = "", [2495] = "" },
	[2495] = { [2503] = "", [2496] = "", [2504] = "", [2505] = "", [2494] = "" },
	[2496] = { [2497] = "", [2506] = "", [2495] = "", [2505] = "", [2504] = "" },
	[2497] = { [2498] = "", [2496] = "", [2506] = "", [2505] = "", [2507] = "" },
	[2498] = { [2497] = "", [2499] = "", [2507] = "", [2506] = "", [2508] = "" },
	[2499] = { [2498] = "", [2507] = "", [2509] = "", [2500] = "", [2508] = "" },
	[2500] = { [2499] = "", [2509] = "", [2501] = "", [2510] = "", [2508] = "" },
	[2501] = { [2509] = "", [2510] = "", [2500] = "" },
	[2502] = { [2493] = "", [2494] = "", [2503] = "", [2511] = "", [2512] = "" },
	[2503] = { [2511] = "", [2493] = "", [2502] = "", [2495] = "", [2504] = "", [2494] = "", [2513] = "", [2512] = "" },
	[2504] = { [2512] = "", [2503] = "", [2494] = "", [2505] = "", [2496] = "", [2495] = "", [2513] = "", [2514] = "" },
	[2505] = { [2495] = "", [2497] = "", [2506] = "", [2515] = "", [2496] = "", [2504] = "", [2513] = "", [2514] = "" },
	[2506] = { [2507] = "", [2497] = "", [2498] = "", [2515] = "", [2496] = "", [2516] = "", [2505] = "", [2514] = "" },
	[2507] = { [2515] = "", [2497] = "", [2499] = "", [2498] = "", [2516] = "", [2517] = "", [2506] = "", [2508] = "" },
	[2508] = { [2516] = "", [2507] = "", [2499] = "", [2498] = "", [2517] = "", [2518] = "", [2509] = "", [2500] = "" },
	[2509] = { [2510] = "", [2501] = "", [2499] = "", [2519] = "", [2517] = "", [2518] = "", [2508] = "", [2500] = "" },
	[2510] = { [2501] = "", [2509] = "", [2518] = "", [2519] = "", [2500] = "" },
	[2511] = { [2520] = "", [2503] = "", [2521] = "", [2502] = "", [2512] = "" },
	[2512] = { [2520] = "", [2504] = "", [2502] = "", [2521] = "", [2522] = "", [2511] = "", [2513] = "", [2503] = "" },
	[2513] = { [2521] = "", [2503] = "", [2523] = "", [2514] = "", [2522] = "", [2504] = "", [2505] = "", [2512] = "" },
	[2514] = { [2522] = "", [2506] = "", [2524] = "", [2515] = "", [2523] = "", [2504] = "", [2513] = "", [2505] = "" },
	[2515] = { [2523] = "", [2507] = "", [2524] = "", [2516] = "", [2506] = "", [2525] = "", [2505] = "", [2514] = "" },
	[2516] = { [2526] = "", [2507] = "", [2524] = "", [2515] = "", [2506] = "", [2525] = "", [2517] = "", [2508] = "" },
	[2517] = { [2525] = "", [2527] = "", [2518] = "", [2509] = "", [2516] = "", [2526] = "", [2507] = "", [2508] = "" },
	[2518] = { [2528] = "", [2510] = "", [2527] = "", [2509] = "", [2517] = "", [2526] = "", [2519] = "", [2508] = "" },
	[2519] = { [2510] = "", [2509] = "", [2527] = "", [2528] = "", [2518] = "" },
	[2520] = { [2530] = "", [2529] = "", [2521] = "", [2511] = "", [2512] = "" },
	[2521] = { [2529] = "", [2530] = "", [2520] = "", [2531] = "", [2522] = "", [2511] = "", [2513] = "", [2512] = "" },
	[2522] = { [2530] = "", [2514] = "", [2531] = "", [2532] = "", [2523] = "", [2521] = "", [2513] = "", [2512] = "" },
	[2523] = { [2531] = "", [2515] = "", [2524] = "", [2532] = "", [2522] = "", [2533] = "", [2513] = "", [2514] = "" },
	[2524] = { [2532] = "", [2516] = "", [2523] = "", [2515] = "", [2533] = "", [2525] = "", [2534] = "", [2514] = "" },
	[2525] = { [2533] = "", [2517] = "", [2524] = "", [2515] = "", [2516] = "", [2526] = "", [2534] = "", [2535] = "" },
	[2526] = { [2517] = "", [2518] = "", [2527] = "", [2536] = "", [2516] = "", [2525] = "", [2534] = "", [2535] = "" },
	[2527] = { [2526] = "", [2537] = "", [2518] = "", [2519] = "", [2517] = "", [2536] = "", [2528] = "", [2535] = "" },
	[2528] = { [2527] = "", [2518] = "", [2519] = "", [2537] = "", [2536] = "", [3297] = "Jump1", [3265] = "Jump1" },
	[2529] = { [2520] = "", [2539] = "", [2521] = "", [2530] = "", [2538] = "" },
	[2530] = { [2520] = "", [2522] = "", [2539] = "", [2540] = "", [2529] = "", [2521] = "", [2531] = "", [2538] = "" },
	[2531] = { [2539] = "", [2523] = "", [2540] = "", [2532] = "", [2522] = "", [2521] = "", [2541] = "", [2530] = "" },
	[2532] = { [2542] = "", [2540] = "", [2531] = "", [2524] = "", [2522] = "", [2533] = "", [2523] = "", [2541] = "" },
	[2533] = { [2542] = "", [2541] = "", [2524] = "", [2532] = "", [2523] = "", [2543] = "", [2534] = "", [2525] = "" },
	[2534] = { [2542] = "", [2526] = "", [2524] = "", [2525] = "", [2533] = "", [2543] = "", [2544] = "", [2535] = "" },
	[2535] = { [2543] = "", [2536] = "", [2527] = "", [2545] = "", [2544] = "", [2526] = "", [2534] = "", [2525] = "" },
	[2536] = { [2546] = "", [2528] = "", [2527] = "", [2545] = "", [2537] = "", [2526] = "", [2544] = "", [2535] = "" },
	[2537] = { [2528] = "", [2545] = "", [3297] = "Jump", [2536] = "", [2527] = "", [2546] = "" },
	[2538] = { [2539] = "", [2529] = "", [2530] = "", [2547] = "", [2548] = "" },
	[2539] = { [2547] = "", [2531] = "", [2530] = "", [2549] = "", [2548] = "", [2540] = "", [2529] = "", [2538] = "" },
	[2540] = { [2550] = "", [2532] = "", [2531] = "", [2549] = "", [2548] = "", [2541] = "", [2530] = "", [2539] = "" },
	[2541] = { [2542] = "", [2549] = "", [2531] = "", [2532] = "", [2533] = "", [2551] = "", [2550] = "", [2540] = "" },
	[2542] = { [2551] = "", [2550] = "", [2541] = "", [2532] = "", [2533] = "", [2543] = "", [2534] = "", [2552] = "" },
	[2543] = { [2542] = "", [2551] = "", [2552] = "", [2553] = "", [2533] = "", [2544] = "", [2534] = "", [2535] = "" },
	[2544] = { [2553] = "", [2552] = "", [2536] = "", [2545] = "", [2554] = "", [2543] = "", [2534] = "", [2535] = "" },
	[2545] = { [2553] = "", [2554] = "", [2546] = "", [2555] = "", [2537] = "", [2536] = "", [2544] = "", [2535] = "" },
	[2546] = { [151] = "", [152] = "", [2545] = "", [2537] = "", [2536] = "", [2554] = "", [2555] = "" },
	[2547] = { [2548] = "", [2539] = "", [2538] = "" },
	[2548] = { [2539] = "", [2549] = "", [2547] = "", [2540] = "", [2538] = "" },
	[2549] = { [2539] = "", [2548] = "", [2541] = "", [2550] = "", [2540] = "" },
	[2550] = { [2551] = "", [2541] = "", [2549] = "", [2542] = "", [2540] = "" },
	[2551] = {
		[2552] = "",
		[2977] = "Jump",
		[2550] = "",
		[153] = "",
		[148] = "",
		[2543] = "",
		[2542] = "",
		[2541] = "",
	},
	[2552] = { [2551] = "", [153] = "", [2542] = "", [148] = "", [149] = "", [2543] = "", [2544] = "", [2553] = "" },
	[2553] = { [2552] = "", [2545] = "", [2543] = "", [2544] = "", [149] = "", [153] = "", [148] = "", [2554] = "" },
	[2554] = { [2553] = "", [2545] = "", [149] = "", [2555] = "", [2544] = "", [2546] = "" },
	[2555] = { [152] = "", [2545] = "", [151] = "", [2554] = "", [157] = "", [2546] = "" },
	[2556] = { [2564] = "", [2557] = "", [3090] = "", [3082] = "", [2565] = "" },
	[2557] = { [2566] = "", [2556] = "", [2558] = "", [3082] = "", [3080] = "", [2564] = "", [2565] = "" },
	[2558] = { [2566] = "", [3082] = "", [2557] = "", [2567] = "", [3081] = "", [3080] = "", [2559] = "", [2565] = "" },
	[2559] = { [2566] = "", [3081] = "", [2558] = "", [2567] = "", [2568] = "", [3080] = "", [3007] = "", [2560] = "" },
	[2560] = { [2561] = "", [3080] = "", [2567] = "", [2569] = "", [3007] = "", [2559] = "", [2568] = "" },
	[2561] = { [3010] = "", [2568] = "", [2560] = "", [2570] = "", [2569] = "", [2562] = "" },
	[2562] = { [2561] = "", [3029] = "", [2563] = "", [2569] = "", [2570] = "", [2571] = "", [3010] = "" },
	[2563] = { [3010] = "", [3029] = "", [2562] = "", [2570] = "", [2571] = "" },
	[2564] = { [2573] = "", [2556] = "", [2572] = "", [3090] = "", [2557] = "", [2565] = "" },
	[2565] = { [2573] = "", [2556] = "", [2557] = "", [2572] = "", [2558] = "", [2574] = "", [2566] = "", [2564] = "" },
	[2566] = { [2573] = "", [2574] = "", [2558] = "", [2567] = "", [2557] = "", [2575] = "", [2559] = "", [2565] = "" },
	[2567] = { [2566] = "", [2574] = "", [2558] = "", [2560] = "", [2568] = "", [2576] = "", [2559] = "", [2575] = "" },
	[2568] = { [2576] = "", [2561] = "", [2575] = "", [2567] = "", [2560] = "", [2577] = "", [2559] = "", [2569] = "" },
	[2569] = { [2561] = "", [2576] = "", [2562] = "", [2570] = "", [2560] = "", [2577] = "", [2578] = "", [2568] = "" },
	[2570] = { [2561] = "", [2571] = "", [2563] = "", [2579] = "", [2569] = "", [2577] = "", [2578] = "", [2562] = "" },
	[2571] = { [2563] = "", [2562] = "", [2570] = "", [2579] = "", [2578] = "" },
	[2572] = { [2573] = "", [2581] = "", [2580] = "", [3090] = "", [3091] = "", [2564] = "", [2565] = "" },
	[2573] = { [2564] = "", [2581] = "", [2572] = "", [2580] = "", [2566] = "", [2582] = "", [2574] = "", [2565] = "" },
	[2574] = { [2573] = "", [2582] = "", [2575] = "", [2567] = "", [2581] = "", [2583] = "", [2566] = "", [2565] = "" },
	[2575] = { [2566] = "", [2583] = "", [2582] = "", [2567] = "", [2568] = "", [2574] = "", [2576] = "", [2584] = "" },
	[2576] = { [2569] = "", [2583] = "", [2575] = "", [2567] = "", [2568] = "", [2577] = "", [2585] = "", [2584] = "" },
	[2577] = { [2576] = "", [2585] = "", [2569] = "", [2586] = "", [2568] = "", [2570] = "", [2578] = "", [2584] = "" },
	[2578] = { [2585] = "", [2571] = "", [2587] = "", [2579] = "", [2569] = "", [2577] = "", [2586] = "", [2570] = "" },
	[2579] = { [2587] = "", [2586] = "", [2570] = "", [2578] = "", [2571] = "" },
	[2580] = { [2573] = "", [2581] = "", [2572] = "", [2588] = "", [3092] = "", [3091] = "", [2589] = "" },
	[2581] = { [2573] = "", [2582] = "", [2580] = "", [2588] = "", [2574] = "", [2590] = "", [2589] = "", [2572] = "" },
	[2582] = { [2573] = "", [2581] = "", [2575] = "", [2589] = "", [2591] = "", [2590] = "", [2583] = "", [2574] = "" },
	[2583] = { [2592] = "", [2582] = "", [2575] = "", [2574] = "", [2576] = "", [2590] = "", [2591] = "", [2584] = "" },
	[2584] = { [2592] = "", [2583] = "", [2575] = "", [2591] = "", [2585] = "", [2577] = "", [2593] = "", [2576] = "" },
	[2585] = { [2576] = "", [2592] = "", [2578] = "", [2594] = "", [2593] = "", [2577] = "", [2586] = "", [2584] = "" },
	[2586] = { [2593] = "", [2595] = "", [2587] = "", [2579] = "", [2594] = "", [2577] = "", [2578] = "", [2585] = "" },
	[2587] = { [2595] = "", [2594] = "", [2586] = "", [2578] = "", [2579] = "" },
	[2588] = { [2581] = "", [2589] = "", [3092] = "", [2597] = "", [3091] = "", [2596] = "", [2580] = "" },
	[2589] = { [2596] = "", [2581] = "", [2580] = "", [2588] = "", [2597] = "", [2590] = "", [2582] = "", [2598] = "" },
	[2590] = { [2591] = "", [2582] = "", [2589] = "", [2583] = "", [2597] = "", [2599] = "", [2598] = "", [2581] = "" },
	[2591] = { [2592] = "", [2583] = "", [2598] = "", [2582] = "", [2600] = "", [2590] = "", [2599] = "", [2584] = "" },
	[2592] = { [2600] = "", [2591] = "", [2585] = "", [2601] = "", [2593] = "", [2599] = "", [2583] = "", [2584] = "" },
	[2593] = { [2592] = "", [2600] = "", [2602] = "", [2601] = "", [2585] = "", [2594] = "", [2586] = "", [2584] = "" },
	[2594] = { [2585] = "", [2595] = "", [2602] = "", [2587] = "", [2593] = "", [2603] = "", [2586] = "", [2601] = "" },
	[2595] = { [2587] = "", [2603] = "", [2602] = "", [2586] = "", [2594] = "" },
	[2596] = { [2604] = "", [2589] = "", [2588] = "", [2597] = "", [3092] = "", [2605] = "" },
	[2597] = { [2604] = "", [2598] = "", [2589] = "", [2588] = "", [2596] = "", [2590] = "", [2606] = "", [2605] = "" },
	[2598] = { [2605] = "", [2591] = "", [2606] = "", [2589] = "", [2597] = "", [2590] = "", [2599] = "", [2607] = "" },
	[2599] = { [2592] = "", [2598] = "", [2606] = "", [2608] = "", [2600] = "", [2590] = "", [2591] = "", [2607] = "" },
	[2600] = { [2592] = "", [2591] = "", [2607] = "", [2609] = "", [2593] = "", [2599] = "", [2601] = "", [2608] = "" },
	[2601] = { [2592] = "", [2600] = "", [2602] = "", [2609] = "", [2593] = "", [2594] = "", [2610] = "", [2608] = "" },
	[2602] = { [2611] = "", [2610] = "", [2609] = "", [2595] = "", [2593] = "", [2603] = "", [2594] = "", [2601] = "" },
	[2603] = { [2611] = "", [2595] = "", [2602] = "", [2594] = "", [2610] = "" },
	[2604] = { [3093] = "", [2597] = "", [2596] = "", [2613] = "", [2612] = "", [2605] = "" },
	[2605] = { [2604] = "", [2598] = "", [2606] = "", [2597] = "", [2596] = "", [2614] = "", [2612] = "", [2613] = "" },
	[2606] = { [2613] = "", [2598] = "", [2599] = "", [2615] = "", [2597] = "", [2614] = "", [2607] = "", [2605] = "" },
	[2607] = { [2614] = "", [2598] = "", [2606] = "", [2600] = "", [2615] = "", [2599] = "", [2616] = "", [2608] = "" },
	[2608] = { [2609] = "", [2600] = "", [2615] = "", [2601] = "", [2617] = "", [2599] = "", [2616] = "", [2607] = "" },
	[2609] = { [2608] = "", [2600] = "", [2618] = "", [2602] = "", [2610] = "", [2617] = "", [2616] = "", [2601] = "" },
	[2610] = { [2609] = "", [2617] = "", [2602] = "", [2603] = "", [2619] = "", [2611] = "", [2618] = "", [2601] = "" },
	[2611] = { [2610] = "", [2602] = "", [2619] = "", [2618] = "", [2603] = "" },
	[2612] = { [2604] = "", [3094] = "", [2605] = "", [3093] = "", [2613] = "" },
	[2613] = { [2604] = "", [2606] = "", [2614] = "", [2612] = "", [2605] = "" },
	[2614] = { [2615] = "", [2606] = "", [2607] = "", [2613] = "", [2605] = "" },
	[2615] = { [2606] = "", [2608] = "", [2614] = "", [2616] = "", [2607] = "" },
	[2616] = { [2609] = "", [2615] = "", [2617] = "", [2608] = "", [2607] = "" },
	[2617] = { [2609] = "", [2610] = "", [2618] = "", [2616] = "", [2608] = "" },
	[2618] = { [2609] = "", [2610] = "", [2619] = "", [2611] = "", [2617] = "" },
	[2619] = { [2611] = "", [2610] = "", [2618] = "" },
	[2620] = { [2636] = "", [2635] = "", [2621] = "" },
	[2621] = { [2622] = "", [2636] = "", [2637] = "", [2635] = "", [2620] = "" },
	[2622] = { [2638] = "", [2621] = "", [2636] = "", [2623] = "", [2637] = "" },
	[2623] = { [2638] = "", [2639] = "", [2624] = "", [2622] = "", [2637] = "" },
	[2624] = { [2638] = "", [2625] = "", [2623] = "", [2639] = "", [2640] = "" },
	[2625] = { [2626] = "", [2639] = "", [2640] = "", [2624] = "", [2641] = "" },
	[2626] = { [2625] = "", [2627] = "", [2640] = "", [2642] = "", [2641] = "" },
	[2627] = { [2626] = "", [2642] = "", [2628] = "", [2643] = "", [2641] = "" },
	[2628] = { [2629] = "", [2644] = "", [2643] = "", [2642] = "", [2627] = "" },
	[2629] = { [2645] = "", [2630] = "", [2644] = "", [2628] = "", [2643] = "" },
	[2630] = { [2645] = "", [2629] = "", [2644] = "", [2646] = "", [2631] = "" },
	[2631] = { [2645] = "", [2630] = "", [2647] = "", [2632] = "", [2646] = "" },
	[2632] = { [2648] = "", [2646] = "", [2647] = "", [2633] = "", [2631] = "" },
	[2633] = { [2649] = "", [2648] = "", [2632] = "", [2647] = "" },
	[2635] = { [2650] = "", [2636] = "", [2621] = "", [2651] = "", [2620] = "" },
	[2636] = { [2652] = "", [2622] = "", [2650] = "", [2621] = "", [2637] = "", [2651] = "", [2635] = "", [2620] = "" },
	[2637] = { [2652] = "", [2622] = "", [2636] = "", [2621] = "", [2623] = "", [2653] = "", [2638] = "", [2651] = "" },
	[2638] = { [2652] = "", [2622] = "", [2624] = "", [2623] = "", [2639] = "", [2653] = "", [2654] = "", [2637] = "" },
	[2639] = { [2653] = "", [2638] = "", [2625] = "", [2623] = "", [2655] = "", [2654] = "", [2640] = "", [2624] = "" },
	[2640] = { [2656] = "", [2655] = "", [2625] = "", [2626] = "", [2639] = "", [2654] = "", [2624] = "", [2641] = "" },
	[2641] = { [2655] = "", [2626] = "", [2625] = "", [2627] = "", [2656] = "", [2640] = "", [2657] = "", [2642] = "" },
	[2642] = { [2656] = "", [2657] = "", [2628] = "", [2658] = "", [2627] = "", [2643] = "", [2626] = "", [2641] = "" },
	[2643] = { [2629] = "", [2657] = "", [2642] = "", [2659] = "", [2627] = "", [2658] = "", [2644] = "", [2628] = "" },
	[2644] = { [2658] = "", [2645] = "", [2629] = "", [2630] = "", [2660] = "", [2643] = "", [2659] = "", [2628] = "" },
	[2645] = { [2659] = "", [2631] = "", [2629] = "", [2630] = "", [2660] = "", [2661] = "", [2644] = "", [2646] = "" },
	[2646] = { [2662] = "", [2645] = "", [2630] = "", [2647] = "", [2660] = "", [2661] = "", [2632] = "", [2631] = "" },
	[2647] = { [2661] = "", [2662] = "", [2633] = "", [2648] = "", [2646] = "", [2663] = "", [2632] = "", [2631] = "" },
	[2648] = { [2664] = "", [2662] = "", [2649] = "", [2647] = "", [2663] = "", [2633] = "", [2632] = "" },
	[2649] = { [2807] = "", [2664] = "", [2648] = "", [2663] = "", [2633] = "", [2806] = "" },
	[2650] = { [2666] = "", [2665] = "", [2636] = "", [2635] = "", [2651] = "" },
	[2651] = { [2652] = "", [2650] = "", [2666] = "", [2636] = "", [2665] = "", [2667] = "", [2635] = "", [2637] = "" },
	[2652] = { [2666] = "", [2667] = "", [2638] = "", [2636] = "", [2668] = "", [2653] = "", [2651] = "", [2637] = "" },
	[2653] = { [2652] = "", [2668] = "", [2667] = "", [2669] = "", [2639] = "", [2654] = "", [2638] = "", [2637] = "" },
	[2654] = { [2668] = "", [2669] = "", [2640] = "", [2638] = "", [2639] = "", [2653] = "", [2655] = "", [2670] = "" },
	[2655] = { [2641] = "", [2669] = "", [2656] = "", [2671] = "", [2639] = "", [2654] = "", [2640] = "", [2670] = "" },
	[2656] = { [2670] = "", [2655] = "", [2642] = "", [2671] = "", [2672] = "", [2640] = "", [2657] = "", [2641] = "" },
	[2657] = { [2673] = "", [2643] = "", [2642] = "", [2671] = "", [2656] = "", [2658] = "", [2672] = "", [2641] = "" },
	[2658] = { [2673] = "", [2657] = "", [2642] = "", [2674] = "", [2644] = "", [2643] = "", [2659] = "", [2672] = "" },
	[2659] = { [2673] = "", [2645] = "", [2643] = "", [2674] = "", [2644] = "", [2658] = "", [2660] = "", [2675] = "" },
	[2660] = { [2674] = "", [2645] = "", [2659] = "", [2676] = "", [2644] = "", [2661] = "", [2646] = "", [2675] = "" },
	[2661] = { [2675] = "", [2645] = "", [2677] = "", [2676] = "", [2660] = "", [2647] = "", [2662] = "", [2646] = "" },
	[2662] = { [2676] = "", [2648] = "", [2677] = "", [2647] = "", [2678] = "", [2661] = "", [2663] = "", [2646] = "" },
	[2663] = { [2677] = "", [2662] = "", [2649] = "", [2647] = "", [2679] = "", [2664] = "", [2648] = "", [2678] = "" },
	[2664] = { [2808] = "", [2806] = "", [2649] = "", [2648] = "", [2679] = "", [2663] = "", [2807] = "", [2678] = "" },
	[2665] = { [2650] = "", [2666] = "", [2681] = "", [2651] = "", [2680] = "" },
	[2666] = { [2652] = "", [2650] = "", [2680] = "", [2665] = "", [2681] = "", [2667] = "", [2682] = "", [2651] = "" },
	[2667] = { [2652] = "", [2668] = "", [2683] = "", [2666] = "", [2681] = "", [2653] = "", [2682] = "", [2651] = "" },
	[2668] = { [2652] = "", [2667] = "", [2684] = "", [2683] = "", [2654] = "", [2653] = "", [2682] = "", [2669] = "" },
	[2669] = { [2655] = "", [2668] = "", [2684] = "", [2683] = "", [2685] = "", [2654] = "", [2653] = "", [2670] = "" },
	[2670] = { [2686] = "", [2655] = "", [2684] = "", [2671] = "", [2656] = "", [2654] = "", [2685] = "", [2669] = "" },
	[2671] = { [2685] = "", [2686] = "", [2657] = "", [2687] = "", [2656] = "", [2672] = "", [2655] = "", [2670] = "" },
	[2672] = { [2688] = "", [2657] = "", [2686] = "", [2671] = "", [2656] = "", [2673] = "", [2658] = "", [2687] = "" },
	[2673] = { [2688] = "", [2657] = "", [2659] = "", [2674] = "", [2687] = "", [2658] = "", [2689] = "", [2672] = "" },
	[2674] = { [2688] = "", [2658] = "", [2659] = "", [2690] = "", [2660] = "", [2673] = "", [2689] = "", [2675] = "" },
	[2675] = { [2689] = "", [2691] = "", [2659] = "", [2674] = "", [2660] = "", [2661] = "", [2676] = "", [2690] = "" },
	[2676] = { [2690] = "", [2662] = "", [2691] = "", [2692] = "", [2660] = "", [2661] = "", [2677] = "", [2675] = "" },
	[2677] = { [2663] = "", [2662] = "", [2691] = "", [2676] = "", [2693] = "", [2661] = "", [2692] = "", [2678] = "" },
	[2678] = { [2692] = "", [2662] = "", [2677] = "", [2664] = "", [2679] = "", [2663] = "", [2694] = "", [2693] = "" },
	[2679] = { [2808] = "", [2694] = "", [2664] = "", [2693] = "", [2663] = "", [2807] = "", [2678] = "" },
	[2680] = { [2695] = "", [2696] = "", [2666] = "", [2665] = "", [2681] = "" },
	[2681] = { [2697] = "", [2667] = "", [2696] = "", [2666] = "", [2665] = "", [2695] = "", [2682] = "", [2680] = "" },
	[2682] = { [2697] = "", [2667] = "", [2696] = "", [2666] = "", [2681] = "", [2668] = "", [2698] = "", [2683] = "" },
	[2683] = { [2699] = "", [2668] = "", [2684] = "", [2697] = "", [2669] = "", [2698] = "", [2682] = "", [2667] = "" },
	[2684] = { [2699] = "", [2669] = "", [2698] = "", [2683] = "", [2668] = "", [2685] = "", [2700] = "", [2670] = "" },
	[2685] = { [2699] = "", [2669] = "", [2684] = "", [2671] = "", [2701] = "", [2686] = "", [2700] = "", [2670] = "" },
	[2686] = { [2701] = "", [2685] = "", [2672] = "", [2671] = "", [2687] = "", [2702] = "", [2700] = "", [2670] = "" },
	[2687] = { [2688] = "", [2686] = "", [2703] = "", [2671] = "", [2701] = "", [2702] = "", [2673] = "", [2672] = "" },
	[2688] = { [2702] = "", [2704] = "", [2703] = "", [2674] = "", [2689] = "", [2673] = "", [2687] = "", [2672] = "" },
	[2689] = { [2688] = "", [2675] = "", [2703] = "", [2674] = "", [2673] = "", [2704] = "", [2705] = "", [2690] = "" },
	[2690] = { [2706] = "", [2704] = "", [2691] = "", [2674] = "", [2676] = "", [2689] = "", [2705] = "", [2675] = "" },
	[2691] = { [2706] = "", [2690] = "", [2677] = "", [2676] = "", [2707] = "", [2692] = "", [2705] = "", [2675] = "" },
	[2692] = { [2706] = "", [2678] = "", [2677] = "", [2676] = "", [2708] = "", [2691] = "", [2707] = "", [2693] = "" },
	[2693] = { [2707] = "", [2694] = "", [2677] = "", [2709] = "", [2679] = "", [2692] = "", [2708] = "", [2678] = "" },
	[2694] = { [2708] = "", [2709] = "", [2679] = "", [2693] = "", [2678] = "" },
	[2695] = { [2696] = "", [2711] = "", [2681] = "", [2710] = "", [2680] = "" },
	[2696] = { [2695] = "", [2712] = "", [2710] = "", [2711] = "", [2681] = "", [2697] = "", [2682] = "", [2680] = "" },
	[2697] = { [2711] = "", [2712] = "", [2696] = "", [2683] = "", [2681] = "", [2713] = "", [2682] = "", [2698] = "" },
	[2698] = { [2697] = "", [2712] = "", [2684] = "", [2683] = "", [2713] = "", [2714] = "", [2682] = "", [2699] = "" },
	[2699] = { [2714] = "", [2685] = "", [2684] = "", [2683] = "", [2713] = "", [2700] = "", [2698] = "", [2715] = "" },
	[2700] = { [2699] = "", [2685] = "", [2684] = "", [2714] = "", [2686] = "", [2716] = "", [2701] = "", [2715] = "" },
	[2701] = { [2715] = "", [2686] = "", [2685] = "", [2717] = "", [2702] = "", [2716] = "", [2700] = "", [2687] = "" },
	[2702] = { [2688] = "", [2686] = "", [2703] = "", [2716] = "", [2701] = "", [2718] = "", [2717] = "", [2687] = "" },
	[2703] = { [2688] = "", [2717] = "", [2689] = "", [2702] = "", [2704] = "", [2718] = "", [2719] = "", [2687] = "" },
	[2704] = { [2688] = "", [2718] = "", [2703] = "", [2705] = "", [2720] = "", [2689] = "", [2719] = "", [2690] = "" },
	[2705] = { [2706] = "", [2719] = "", [2691] = "", [2689] = "", [2720] = "", [2704] = "", [2721] = "", [2690] = "" },
	[2706] = { [2720] = "", [2721] = "", [2691] = "", [2707] = "", [2722] = "", [2692] = "", [2705] = "", [2690] = "" },
	[2707] = { [2706] = "", [2723] = "", [2691] = "", [2708] = "", [2722] = "", [2692] = "", [2721] = "", [2693] = "" },
	[2708] = { [2723] = "", [2724] = "", [2694] = "", [2707] = "", [2722] = "", [2692] = "", [2709] = "", [2693] = "" },
	[2709] = { [2724] = "", [2708] = "", [2723] = "", [2694] = "", [2693] = "" },
	[2710] = { [2695] = "", [2696] = "", [2711] = "" },
	[2711] = { [2695] = "", [2712] = "", [2696] = "", [2710] = "", [2697] = "" },
	[2712] = { [2697] = "", [2696] = "", [2711] = "", [2713] = "", [2698] = "" },
	[2713] = { [2714] = "", [2712] = "", [2699] = "", [2698] = "", [2697] = "" },
	[2714] = { [2699] = "", [2700] = "", [2713] = "", [2698] = "", [2715] = "" },
	[2715] = { [2714] = "", [2701] = "", [2716] = "", [2700] = "", [2699] = "" },
	[2716] = { [1208] = "", [2701] = "", [1209] = "", [2717] = "", [2702] = "", [2700] = "", [2715] = "" },
	[2717] = { [1209] = "", [2701] = "", [2703] = "", [1210] = "", [2718] = "", [2702] = "", [1208] = "", [2716] = "" },
	[2718] = { [1209] = "", [2703] = "", [1210] = "", [2704] = "", [2702] = "", [2717] = "", [2719] = "" },
	[2719] = { [2703] = "", [2720] = "", [2718] = "", [2705] = "", [2704] = "" },
	[2720] = { [2706] = "", [2721] = "", [2704] = "", [2719] = "", [2705] = "" },
	[2721] = { [2706] = "", [2707] = "", [2720] = "", [2705] = "", [2722] = "" },
	[2722] = { [2723] = "", [2708] = "", [2707] = "", [2721] = "", [2706] = "" },
	[2723] = { [2724] = "", [2708] = "", [2707] = "", [2722] = "", [2709] = "" },
	[2724] = { [2708] = "", [2709] = "", [2723] = "" },
	[2725] = { [2840] = "", [2804] = "", [2843] = "" },
	[2726] = { [3076] = "", [3078] = "", [3077] = "", [3079] = "" },
	[2727] = { [255] = "", [264] = "", [263] = "", [256] = "" },
	[2728] = { [207] = "", [199] = "", [318] = "Jump" },
	[2729] = { [2333] = "", [2730] = "Jump", [2319] = "", [2326] = "" },
	[2730] = { [2736] = "", [2731] = "", [2321] = "", [2734] = "", [2739] = "", [2738] = "", [2729] = "" },
	[2731] = { [2738] = "", [2321] = "", [2794] = "", [2739] = "", [2793] = "", [2730] = "" },
	[2732] = { [2733] = "" },
	[2733] = { [2734] = "", [2735] = "", [2732] = "" },
	[2734] = { [2733] = "", [2739] = "", [2730] = "", [2735] = "", [2729] = "" },
	[2735] = { [2734] = "", [2736] = "", [2729] = "", [2733] = "" },
	[2736] = { [2739] = "", [2730] = "", [2737] = "", [2735] = "" },
	[2737] = { [2738] = "", [2739] = "", [2736] = "" },
	[2738] = { [2737] = "", [2744] = "", [2730] = "", [2739] = "", [2731] = "" },
	[2739] = { [2736] = "", [2737] = "", [2734] = "", [2730] = "", [2731] = "", [2738] = "" },
	[2740] = { [2734] = "", [2732] = "", [2735] = "" },
	[2741] = { [2736] = "", [2742] = "", [2740] = "", [2735] = "" },
	[2742] = { [2736] = "", [2741] = "", [2735] = "" },
	[2743] = { [2746] = "", [2744] = "", [2737] = "", [2745] = "" },
	[2744] = { [2738] = "", [2743] = "", [2745] = "", [2746] = "" },
	[2745] = { "", [2743] = "", [2737] = "", [15] = "", [8] = "", [2744] = "", [2746] = "", [2768] = "" },
	[2746] = { [2743] = "", [2767] = "", [2746] = "", [2744] = "", [2745] = "", [2768] = "" },
	[2747] = { [2748] = "", [2752] = "" },
	[2748] = { [2752] = "", [2747] = "", [2749] = "", [2751] = "" },
	[2749] = { [2748] = "", [2751] = "" },
	[2750] = { [2755] = "", [2754] = "", [2751] = "" },
	[2751] = { [2748] = "", [2753] = "", [2754] = "", [2750] = "", [2749] = "", [2755] = "", [2752] = "" },
	[2752] = { [2748] = "", [2753] = "", [2754] = "", [2747] = "", [2751] = "" },
	[2753] = { [2770] = "", [2754] = "", [2752] = "", [2769] = "", [2751] = "" },
	[2754] = { [2753] = "", [2752] = "", [2750] = "", [2755] = "", [2751] = "" },
	[2755] = { [2766] = "", [2750] = "", [2754] = "", [2751] = "" },
	[2756] = { [2757] = "", [2759] = "" },
	[2757] = { [2758] = "", [2756] = "" },
	[2758] = { [2757] = "", [2759] = "", [2760] = "", [2761] = "" },
	[2759] = { [2761] = "", [2760] = "", [2758] = "", [2756] = "" },
	[2760] = { [2767] = "", [2759] = "", [2758] = "", [2761] = "" },
	[2761] = { [2758] = "", [2767] = "", [2759] = "", [2760] = "", [2762] = "" },
	[2762] = { [2761] = "", [2767] = "", [2763] = "", [22] = "", [2768] = "" },
	[2763] = { [2764] = "", [23] = "", [2762] = "", [38] = "", [22] = "", [31] = "", [2766] = "" },
	[2764] = { [2790] = "", [38] = "", [2765] = "", [2763] = "", [2791] = "" },
	[2765] = { [2764] = "", [40] = "", [2790] = "", [38] = "", [39] = "", [2783] = "", [2791] = "" },
	[2766] = { [2764] = "", [2763] = "", [38] = "", [2762] = "", [2755] = "" },
	[2767] = { [2761] = "", [2746] = "", [2760] = "", [2762] = "", [2768] = "" },
	[2768] = { [8] = "", [22] = "", [15] = "", [2746] = "", [2767] = "", [2762] = "", [2745] = "" },
	[2769] = { [2783] = "", [2770] = "" },
	[2770] = { [2771] = "", [2769] = "", [2785] = "" },
	[2771] = { [2772] = "", [2770] = "", [2785] = "" },
	[2772] = { [2771] = "", [2773] = "" },
	[2773] = { [2772] = "", [2774] = "" },
	[2774] = { [2773] = "", [2775] = "" },
	[2775] = { [2774] = "", [2776] = "" },
	[2776] = { [6] = "", [2777] = "", [4] = "", [5] = "", [2775] = "" },
	[2777] = { [2776] = "", [2778] = "Jump1", [6] = "", [5] = "", [4] = "" },
	[2778] = { [2] = "", [3] = "", [4] = "", [5] = "", [2782] = "", [2779] = "", [2777] = "" },
	[2779] = { [2782] = "", [2781] = "", [2778] = "", [2780] = "" },
	[2780] = { [2781] = "", [2737] = "", [2744] = "", [2782] = "", [2779] = "" },
	[2781] = { [2779] = "Jump", [2744] = "" },
	[2782] = { [10] = "", [9] = "", [2778] = "", [2780] = "", [8] = "", [11] = "", [2779] = "" },
	[2783] = { [2784] = "", [2789] = "", [2769] = "", [2765] = "", [2791] = "" },
	[2784] = { [2783] = "", [2791] = "", [2789] = "", [2785] = "" },
	[2785] = { [2771] = "", [2784] = "", [2786] = "", [2770] = "" },
	[2786] = { [2789] = "", [2787] = "", [2785] = "" },
	[2787] = { [41] = "", [42] = "", [2786] = "", [2788] = "" },
	[2788] = { [42] = "", [2787] = "", [2790] = "", [2789] = "", [41] = "", [40] = "" },
	[2789] = { [2783] = "", [2784] = "", [2790] = "", [2788] = "", [2786] = "" },
	[2790] = {
		[2764] = "",
		[40] = "",
		[2789] = "",
		[38] = "",
		[39] = "",
		[2791] = "",
		[2788] = "",
		[2765] = "",
		[41] = "",
	},
	[2791] = { [2764] = "", [2784] = "", [2790] = "", [38] = "", [2765] = "", [39] = "", [2783] = "" },
	[2792] = {},
	[2793] = { [2320] = "", [2333] = "", [2731] = "Jump", [2321] = "" },
	[2794] = { [2731] = "Jump", [2321] = "" },
	[2795] = { [2338] = "" },
	[2796] = { [2850] = "", [2360] = "", [2797] = "", [2855] = "", [3619] = "", [2856] = "", [2846] = "" },
	[2797] = { [2850] = "", [2798] = "", [2802] = "", [3619] = "", [2845] = "", [2796] = "" },
	[2798] = { [2797] = "", [2845] = "", [2799] = "", [2800] = "", [2844] = "", [3619] = "", [2801] = "", [2857] = "" },
	[2799] = { [2798] = "", [2800] = "", [2801] = "" },
	[2800] = { [2798] = "", [2799] = "", [2844] = "", [2801] = "" },
	[2801] = { [2798] = "", [2799] = "", [2845] = "", [2802] = "", [2800] = "", [2844] = "", [2843] = "" },
	[2802] = { [2845] = "", [2797] = "", [3619] = "", [2803] = "", [2843] = "", [2801] = "" },
	[2803] = { [2802] = "" },
	[2804] = {
		[2350] = "",
		[1997] = "",
		[2354] = "",
		[2853] = "",
		[1996] = "",
		[2351] = "",
		[2353] = "",
		[2852] = "",
		[2844] = "",
		[2842] = "",
		[2347] = "",
		[2725] = "",
	},
	[2805] = { [2352] = "", [2355] = "", [2349] = "", [2807] = "", [2806] = "" },
	[2806] = { [2807] = "", [2805] = "", [2649] = "", [2664] = "" },
	[2807] = { [2808] = "", [2805] = "", [2649] = "", [2664] = "", [2679] = "", [2355] = "", [2358] = "", [2806] = "" },
	[2808] = { [2355] = "", [2358] = "", [2664] = "", [2679] = "", [2203] = "", [2807] = "", [2204] = "" },
	[2809] = { [2810] = "", [2813] = "", [2812] = "", [2238] = "", [872] = "", [2245] = "" },
	[2810] = { [2811] = "", [2817] = "", [2813] = "", [871] = "", [870] = "", [2812] = "", [872] = "", [2809] = "" },
	[2811] = { [2810] = "", [2813] = "", [871] = "", [870] = "", [869] = "", [2817] = "" },
	[2812] = { [2815] = "", [2810] = "", [2813] = "", [2231] = "", [2814] = "", [2238] = "", [2224] = "", [2809] = "" },
	[2813] = { [2811] = "", [2810] = "", [2815] = "", [2812] = "", [2814] = "", [2809] = "" },
	[2814] = { [2815] = "", [2812] = "", [2813] = "", [2231] = "" },
	[2815] = { [2816] = "", [2814] = "", [2813] = "", [2812] = "" },
	[2816] = { [2815] = "", [2817] = "" },
	[2817] = { [2811] = "", [2810] = "", [2816] = "" },
	[2818] = { [2183] = "", [2821] = "", [2822] = "", [2191] = "", [2819] = "", [2361] = "", [2187] = "" },
	[2819] = { [2822] = "", [2183] = "", [2818] = "", [2823] = "", [2821] = "", [2820] = "", [2179] = "", [2187] = "" },
	[2820] = { [2822] = "", [2179] = "", [2823] = "", [1318] = "", [2819] = "", [1319] = "" },
	[2821] = { [2362] = "", [283] = "", [2818] = "", [2825] = "", [2824] = "", [2819] = "", [2822] = "" },
	[2822] = { [2824] = "", [2826] = "", [2821] = "", [2823] = "", [2825] = "", [2818] = "", [2819] = "", [2820] = "" },
	[2823] = { [1307] = "", [2822] = "", [2826] = "", [2825] = "", [1305] = "", [2819] = "", [2820] = "" },
	[2824] = { [2362] = "", [283] = "", [2821] = "", [2828] = "", [2825] = "", [2827] = "", [282] = "", [2822] = "" },
	[2825] = { [2824] = "", [2822] = "", [2821] = "", [2823] = "", [2829] = "", [2827] = "", [2828] = "", [2826] = "" },
	[2826] = { [1306] = "", [2822] = "", [2823] = "", [2829] = "", [2828] = "", [1305] = "", [2825] = "" },
	[2827] = { [2824] = "", [283] = "", [2831] = "", [2830] = "", [282] = "", [2828] = "", [2361] = "", [2825] = "" },
	[2828] = { [2825] = "", [2829] = "", [2830] = "", [2826] = "", [2832] = "", [2827] = "", [2831] = "", [2824] = "" },
	[2829] = { [2825] = "", [2826] = "", [2831] = "", [2832] = "", [2828] = "", [1305] = "", [1304] = "" },
	[2830] = { [283] = "", [281] = "", [2833] = "", [2834] = "", [2828] = "", [2831] = "", [2827] = "" },
	[2831] = { [2834] = "", [2829] = "", [2835] = "", [2833] = "", [2832] = "", [2828] = "", [2827] = "", [2830] = "" },
	[2832] = { [2829] = "", [2835] = "", [1303] = "", [2834] = "", [2828] = "", [2831] = "", [1304] = "" },
	[2833] = { [2837] = "", [281] = "", [2836] = "", [2834] = "", [2830] = "", [2831] = "", [280] = "" },
	[2834] = { [2837] = "", [2839] = "", [2835] = "", [2836] = "", [2832] = "", [2830] = "", [2831] = "", [2833] = "" },
	[2835] = { [2837] = "", [2838] = "", [2834] = "", [2831] = "", [2832] = "" },
	[2836] = { [2468] = "", [2459] = "", [2834] = "", [2833] = "", [2837] = "" },
	[2837] = { [2468] = "", [2839] = "", [2835] = "", [2836] = "", [2834] = "", [2833] = "", [2450] = "", [2459] = "" },
	[2838] = { [2839] = "", [1302] = "", [2835] = "" },
	[2839] = { [2837] = "", [2838] = "", [2834] = "", [2450] = "", [2459] = "" },
	[2840] = { [2841] = "", [2842] = "", [2844] = "", [2843] = "", [2725] = "" },
	[2841] = { [2840] = "", [2842] = "", [3466] = "" },
	[2842] = {
		[2804] = "",
		[1997] = "",
		[2844] = "",
		[1995] = "",
		[2840] = "",
		[2841] = "",
		[3466] = "",
		[2843] = "",
		[2845] = "",
	},
	[2843] = { [2840] = "", [2845] = "", [2842] = "", [2844] = "", [2802] = "", [2801] = "", [2725] = "" },
	[2844] = { [2840] = "", [2800] = "", [2842] = "", [2804] = "", [2853] = "", [2798] = "", [2843] = "", [2801] = "" },
	[2845] = { [2798] = "", [2842] = "", [3619] = "", [2797] = "", [2802] = "", [2843] = "", [2801] = "" },
	[2846] = { [2857] = "Jump", [2796] = "Jump", [2208] = "", [2215] = "" },
	[2847] = { [2849] = "", [2289] = "", [2282] = "", [2848] = "" },
	[2848] = { [2849] = "", [2280] = "", [2847] = "", [2273] = "", [2287] = "", [2274] = "" },
	[2849] = { [2280] = "", [2847] = "", [2848] = "", [2295] = "", [2287] = "", [2294] = "" },
	[2850] = { [2858] = "", [2796] = "", [2797] = "", [2360] = "" },
	[2851] = { [2858] = "", [2357] = "", [2354] = "" },
	[2852] = { [2804] = "", [2853] = "" },
	[2853] = { [2804] = "", [2844] = "", [2852] = "" },
	[2854] = { [288] = "", [2364] = "", [298] = "", [2363] = "", [293] = "", [2366] = "" },
	[2855] = { [2207] = "", [2796] = "", [2360] = "" },
	[2856] = { [2207] = "", [2208] = "", [2796] = "Jump" },
	[2857] = { [2798] = "", [2846] = "" },
	[2858] = { [2850] = "", [2360] = "", [2354] = "", [2851] = "", [2357] = "" },
	[2859] = { [922] = "", [921] = "", [2371] = "" },
	[2860] = { [654] = "", [653] = "", [2382] = "", [643] = "", [644] = "" },
	[2861] = { [2367] = "", [2374] = "", [2381] = "" },
	[2862] = { [751] = "", [761] = "", [760] = "", [752] = "" },
	[2863] = { [761] = "", [753] = "", [2873] = "", [754] = "", [2864] = "", [2872] = "", [2869] = "" },
	[2864] = { [761] = "", [2873] = "", [2872] = "", [2863] = "", [2869] = "", [763] = "" },
	[2865] = { [2866] = "", [2870] = "", [758] = "", [2871] = "" },
	[2866] = { [2867] = "", [2872] = "", [758] = "", [2871] = "", [757] = "", [2870] = "", [2865] = "" },
	[2867] = { [2866] = "", [2872] = "", [758] = "", [2871] = "", [2873] = "", [756] = "", [2868] = "", [757] = "" },
	[2868] = { [2867] = "", [2869] = "", [755] = "", [2873] = "", [756] = "", [2872] = "", [757] = "" },
	[2869] = { [2873] = "", [2868] = "", [755] = "", [754] = "", [2863] = "", [756] = "", [2864] = "" },
	[2870] = { [2866] = "", [2871] = "", [2865] = "" },
	[2871] = { [2866] = "", [2872] = "", [2867] = "", [2870] = "", [2865] = "" },
	[2872] = {
		[2866] = "",
		[2874] = "Jump1",
		[2868] = "",
		[2871] = "",
		[2873] = "",
		[2863] = "",
		[2864] = "",
		[2867] = "",
	},
	[2873] = { [2867] = "", [2869] = "", [2868] = "", [2878] = "Jump1", [2864] = "", [2863] = "", [2872] = "" },
	[2874] = { [2872] = "", [777] = "", [2873] = "", [2871] = "" },
	[2875] = { [2381] = "" },
	[2876] = { [2383] = "" },
	[2877] = { [2859] = "Reset" },
	[2878] = { [779] = "", [777] = "", [2873] = "" },
	[2879] = { [2880] = "", [361] = "", [2881] = "", [362] = "", [363] = "" },
	[2880] = { [360] = "", [361] = "", [2881] = "", [362] = "", [2879] = "" },
	[2881] = { [2880] = "", [365] = "", [366] = "", [364] = "", [2882] = "", [2879] = "" },
	[2882] = { [366] = "", [365] = "", [2881] = "" },
	[2883] = { [371] = "", [367] = "", [2884] = "" },
	[2884] = { [371] = "", [2885] = "", [375] = "", [2883] = "" },
	[2885] = { [379] = "", [375] = "", [373] = "", [2884] = "" },
	[2886] = { [384] = "", [2888] = "", [2887] = "" },
	[2887] = { [384] = "", [380] = "", [2886] = "" },
	[2888] = { [2889] = "", [382] = "", [381] = "", [2886] = "" },
	[2889] = { [2888] = "", [2890] = "" },
	[2890] = { [2889] = "", [2891] = "" },
	[2891] = { [2892] = "", [2890] = "", [2894] = "" },
	[2892] = { [2894] = "", [2896] = "", [2891] = "", [390] = "" },
	[2893] = { [2890] = "" },
	[2894] = { [2892] = "", [2896] = "", [2891] = "", [2890] = "", [2895] = "Jump1", [390] = "" },
	[2895] = { [390] = "", [393] = "", [396] = "", [2890] = "", [2894] = "" },
	[2896] = { [2892] = "", [390] = "", [2894] = "" },
	[2897] = { [360] = "", [356] = "", [355] = "" },
	[2898] = { [357] = "", [356] = "", [355] = "" },
	[2899] = { [357] = "", [356] = "", [358] = "" },
	[2900] = { [751] = "", [741] = "", [750] = "", [363] = "", [362] = "" },
	[2901] = { [357] = "", [356] = "", [355] = "" },
	[2902] = {
		[2405] = "",
		[2423] = "",
		[2432] = "",
		[1257] = "",
		[2396] = "",
		[2903] = "",
		[2414] = "",
		[1268] = "",
		[1279] = "",
	},
	[2903] = { [1246] = "", [162] = "", [2396] = "", [2902] = "", [161] = "", [1268] = "", [1257] = "", [2405] = "" },
	[2904] = { [165] = "", [166] = "", [169] = "", [197] = "" },
	[2905] = { [96] = "", [2906] = "", [95] = "", [171] = "", [100] = "" },
	[2906] = { [90] = "", [2905] = "", [169] = "", [2907] = "" },
	[2907] = {
		[360] = "",
		[345] = "",
		[350] = "",
		[340] = "",
		[2904] = "",
		[2906] = "",
		[2908] = "",
		[2909] = "",
		[167] = "",
		[355] = "",
	},
	[2908] = { [2916] = "", [2909] = "", [2911] = "", [2907] = "" },
	[2909] = { [360] = "", [345] = "", [2908] = "", [350] = "", [2910] = "", [355] = "", [2907] = "" },
	[2910] = { [360] = "", [355] = "", [2909] = "", [2916] = "", [350] = "" },
	[2911] = { [2912] = "", [2916] = "", [2917] = "", [2908] = "" },
	[2912] = { [2918] = "", [2913] = "", [2917] = "", [2911] = "" },
	[2913] = { [2912] = "", [2919] = "", [2917] = "", [2914] = "", [2918] = "" },
	[2914] = { [2919] = "", [2915] = "", [2918] = "", [2920] = "", [2913] = "" },
	[2915] = { [2919] = "", [2922] = "", [2920] = "", [1810] = "", [2921] = "", [2914] = "", [1815] = "" },
	[2916] = { [2908] = "", [2910] = "", [2917] = "", [2911] = "" },
	[2917] = { [2912] = "", [2911] = "", [2916] = "", [2918] = "", [2913] = "" },
	[2918] = { [2912] = "", [2919] = "", [2922] = "", [2917] = "", [2914] = "", [2913] = "" },
	[2919] = { [2922] = "", [2920] = "", [2913] = "", [2915] = "", [2914] = "", [2918] = "" },
	[2920] = { [1805] = "", [2919] = "", [2922] = "", [1815] = "", [1810] = "", [2921] = "", [2914] = "", [2915] = "" },
	[2921] = { [1805] = "", [1800] = "", [1810] = "", [2922] = "", [2920] = "", [2915] = "" },
	[2922] = { [2919] = "", [2923] = "", [2915] = "", [2921] = "", [2920] = "", [2918] = "" },
	[2923] = { [2919] = "", [2924] = "", [2917] = "", [2922] = "", [2918] = "" },
	[2924] = { [2918] = "", [2925] = "Jump", [2917] = "", [2923] = "" },
	[2925] = { [2912] = "", [2926] = "", [2908] = "", [2924] = "", [2911] = "", [2910] = "", [2917] = "", [2918] = "" },
	[2926] = { [2912] = "", [2927] = "", [2928] = "", [2911] = "", [2910] = "", [2908] = "", [2925] = "" },
	[2927] = { [2929] = "", [2926] = "", [2928] = "" },
	[2928] = { [360] = "", [2926] = "", [354] = "", [2916] = "", [2910] = "", [2927] = "" },
	[2929] = { [2938] = "", [2927] = "", [2930] = "", [2937] = "" },
	[2930] = { [2936] = "", [2929] = "", [2937] = "", [2938] = "", [2931] = "" },
	[2931] = { [2936] = "", [2932] = "", [2930] = "", [2937] = "", [2935] = "" },
	[2932] = { [2931] = "", [2933] = "", [2936] = "", [2934] = "", [2935] = "" },
	[2933] = { [2932] = "", [2934] = "", [2935] = "" },
	[2934] = { [2932] = "", [2933] = "", [2941] = "", [2942] = "", [2935] = "" },
	[2935] = { [2931] = "", [2932] = "", [2933] = "", [2942] = "", [2941] = "", [2940] = "", [2934] = "", [2936] = "" },
	[2936] = { [2931] = "", [2932] = "", [2930] = "", [2940] = "", [2941] = "", [2937] = "", [2939] = "", [2935] = "" },
	[2937] = { [2936] = "", [2930] = "", [2931] = "", [2929] = "", [2940] = "", [2938] = "", [2939] = "" },
	[2938] = { [2929] = "", [2937] = "", [2930] = "", [2939] = "" },
	[2939] = { [2936] = "", [2946] = "", [2945] = "", [2940] = "", [2938] = "", [2937] = "" },
	[2940] = { [2936] = "", [2944] = "", [2945] = "", [2946] = "", [2941] = "", [2937] = "", [2935] = "", [2939] = "" },
	[2941] = { [2936] = "", [2945] = "", [2942] = "", [2943] = "", [2944] = "", [2940] = "", [2934] = "", [2935] = "" },
	[2942] = { [2943] = "", [2941] = "", [2944] = "", [2934] = "", [2935] = "" },
	[2943] = { [2950] = "", [2942] = "", [2944] = "", [2945] = "", [2941] = "", [2951] = "" },
	[2944] = { [2950] = "", [2942] = "", [2949] = "", [2943] = "", [2941] = "", [2940] = "", [2945] = "", [2951] = "" },
	[2945] = {
		[2950] = "",
		[2943] = "",
		[2941] = "",
		[2949] = "",
		[2946] = "",
		[2944] = "",
		[2940] = "",
		[2948] = "",
		[2939] = "",
	},
	[2946] = { [2947] = "", [2948] = "", [2949] = "", [2945] = "", [2940] = "", [2939] = "" },
	[2947] = { [2955] = "", [2949] = "", [2948] = "", [2946] = "" },
	[2948] = { [2955] = "", [2947] = "", [2946] = "", [2954] = "", [2945] = "", [2949] = "" },
	[2949] = {
		[2950] = "",
		[2952] = "",
		[2945] = "",
		[2955] = "",
		[2953] = "",
		[2947] = "",
		[2946] = "",
		[2944] = "",
		[2954] = "",
		[2948] = "",
	},
	[2950] = { [2954] = "", [2953] = "", [2952] = "", [2949] = "", [2944] = "", [2945] = "", [2943] = "", [2951] = "" },
	[2951] = { [2950] = "", [2953] = "", [2943] = "", [2944] = "", [2952] = "" },
	[2952] = { [2950] = "", [2953] = "", [2949] = "", [2951] = "" },
	[2953] = { [2950] = "", [2952] = "", [2954] = "", [2949] = "", [2951] = "" },
	[2954] = { [2950] = "", [2953] = "", [2949] = "", [2955] = "", [2948] = "" },
	[2955] = { [2954] = "", [2948] = "", [2947] = "", [2949] = "" },
	[2956] = { [359] = "", [2957] = "", [360] = "" },
	[2957] = { [2958] = "", [2956] = "" },
	[2958] = { [2957] = "", [2959] = "Jump" },
	[2959] = { [2960] = "", [2958] = "", [2957] = "", [2961] = "" },
	[2960] = { [2963] = "", [2962] = "", [2959] = "", [2961] = "" },
	[2961] = { [2963] = "", [2960] = "", [2959] = "", [2962] = "" },
	[2962] = { [2963] = "", [2960] = "", [2961] = "" },
	[2963] = { [2961] = "", [2960] = "", [2962] = "" },
	[2964] = { [2963] = "", [2962] = "", [2965] = "", [2967] = "", [2966] = "" },
	[2965] = { [2963] = "", [2964] = "", [2967] = "", [2962] = "", [2966] = "" },
	[2966] = { [2965] = "", [2967] = "", [2964] = "" },
	[2967] = { [2965] = "", [2964] = "", [2966] = "" },
	[2968] = { [155] = "", [149] = "", [154] = "" },
	[2969] = { [2391] = "", [2970] = "", [2392] = "", [2976] = "", [2390] = "", [2975] = "" },
	[2970] = { [2976] = "", [2971] = "", [2969] = "", [2979] = "", [2978] = "", [2974] = "", [2975] = "" },
	[2971] = { [2970] = "", [2978] = "", [2974] = "", [2972] = "", [2977] = "", [2975] = "", [2973] = "" },
	[2972] = { [2551] = "", [2971] = "", [2550] = "", [2549] = "", [2977] = "", [2974] = "", [2973] = "" },
	[2973] = { [2971] = "", [2550] = "", [2549] = "", [2972] = "", [2974] = "" },
	[2974] = { [2976] = "", [2970] = "", [2972] = "", [2971] = "", [2973] = "" },
	[2975] = { [2976] = "", [2971] = "", [2970] = "", [2969] = "" },
	[2976] = { [2391] = "", [2970] = "", [2974] = "", [2390] = "", [2969] = "", [2975] = "" },
	[2977] = { [2551] = "", [2971] = "Jump", [148] = "", [2972] = "Jump", [153] = "", [2552] = "", [2978] = "" },
	[2978] = { [2971] = "Jump", [2980] = "", [2979] = "", [2977] = "", [2970] = "Jump" },
	[2979] = { [2980] = "", [2978] = "" },
	[2980] = { [158] = "", [2393] = "", [148] = "", [2392] = "", [153] = "", [2979] = "Jump", [2978] = "Jump" },
	[2981] = { [2904] = "Reset" },
	[2982] = { [49] = "" },
	[2983] = { [147] = "", [2987] = "", [146] = "" },
	[2984] = { [2986] = "", [2985] = "" },
	[2985] = { [2986] = "", [295] = "", [2984] = "", [300] = "" },
	[2986] = { [2984] = "", [2985] = "" },
	[2987] = { [147] = "", [2983] = "", [295] = "", [146] = "", [305] = "", [290] = "", [300] = "" },
	[2988] = { [2989] = "" },
	[2989] = { [2988] = "", [110] = "" },
	[2990] = { [3017] = "", [2991] = "", [1830] = "", [3016] = "" },
	[2991] = { [2990] = "", [2992] = "TunnelBearDrop" },
	[2992] = { [2993] = "DropWait" },
	[2993] = { [2994] = "" },
	[2994] = { [2993] = "" },
	[2995] = { [1781] = "" },
	[2996] = {
		[81] = "",
		[1785] = "",
		[75] = "",
		[80] = "",
		[1780] = "",
		[86] = "",
		[93] = "",
		[2997] = "",
		[69] = "",
		[1775] = "",
		[87] = "",
		[1790] = "",
		[1795] = "",
		[74] = "",
	},
	[2997] = {
		[81] = "",
		[1785] = "",
		[75] = "",
		[80] = "",
		[1770] = "",
		[1780] = "",
		[1775] = "",
		[74] = "",
		[69] = "",
		[68] = "",
		[87] = "",
		[2996] = "",
		[1790] = "",
		[63] = "",
	},
	[2998] = { [2999] = "", [1806] = "", [1723] = "", [1716] = "", [1801] = "", [1709] = "" },
	[2999] = { [1730] = "", [1806] = "", [3000] = "", [2998] = "", [1723] = "", [1716] = "", [1801] = "", [1811] = "" },
	[3000] = { [2999] = "", [1806] = "", [1816] = "", [1730] = "", [1723] = "", [1737] = "", [3001] = "", [1811] = "" },
	[3001] = { [3000] = "", [1816] = "", [1821] = "", [1737] = "", [1730] = "", [3002] = "", [1744] = "", [1811] = "" },
	[3002] = { [3003] = "", [1826] = "", [1821] = "", [1737] = "", [1816] = "", [1751] = "", [3001] = "", [1744] = "" },
	[3003] = { [1826] = "", [1821] = "", [1744] = "", [3004] = "", [3002] = "", [1751] = "", [1758] = "" },
	[3004] = { [1765] = "", [1826] = "", [3008] = "", [3005] = "", [3003] = "", [1751] = "", [1758] = "" },
	[3005] = { [1765] = "", [3009] = "", [3004] = "", [3006] = "", [3008] = "", [1758] = "" },
	[3006] = { [3009] = "", [3005] = "", [3007] = "", [3008] = "", [3010] = "" },
	[3007] = { [3009] = "", [2560] = "MultiJump", [3010] = "", [2559] = "MultiJump", [3006] = "" },
	[3008] = { [3009] = "", [3005] = "", [3036] = "", [3004] = "", [3011] = "", [1826] = "", [3006] = "" },
	[3009] = { [3010] = "", [3005] = "", [3037] = "", [3007] = "", [3008] = "", [3006] = "" },
	[3010] = { [3009] = "", [3029] = "", [3007] = "", [3027] = "", [3006] = "" },
	[3011] = { [3012] = "", [1826] = "", [1827] = "", [3008] = "" },
	[3012] = { [3011] = "", [3013] = "", [1827] = "", [1828] = "" },
	[3013] = { [3012] = "", [1829] = "", [3014] = "", [1828] = "" },
	[3014] = { [3013] = "", [1829] = "", [1830] = "", [3015] = "" },
	[3015] = { [3016] = "", [1830] = "", [3014] = "" },
	[3016] = { [3015] = "", [2990] = "", [3024] = "" },
	[3017] = { [2990] = "", [1830] = "", [3018] = "", [1825] = "", [1820] = "", [3023] = "" },
	[3018] = { [3017] = "", [3019] = "", [3023] = "" },
	[3019] = { [3018] = "" },
	[3020] = { [3021] = "", [3024] = "" },
	[3021] = { [3022] = "", [3020] = "" },
	[3022] = { [3021] = "", [3023] = "" },
	[3023] = { [3017] = "", [3018] = "", [3022] = "", [1825] = "", [1820] = "" },
	[3024] = { [3016] = "", [3020] = "" },
	[3025] = { [3024] = "" },
	[3026] = { [3018] = "", [1820] = "" },
	[3027] = { [3010] = "", [3028] = "", [3030] = "", [3029] = "" },
	[3028] = { [3029] = "", [3027] = "", [3030] = "" },
	[3029] = { [3010] = "", [3031] = "", [3030] = "", [3027] = "", [3028] = "" },
	[3030] = { [3028] = "", [3029] = "", [3027] = "", [3031] = "" },
	[3031] = { [3029] = "", [3035] = "", [3033] = "", [3030] = "", [3032] = "", [3034] = "" },
	[3032] = { [3033] = "", [3031] = "" },
	[3033] = { [3034] = "", [3032] = "", [3031] = "" },
	[3034] = { [3031] = "", [3035] = "", [3033] = "" },
	[3035] = { [3034] = "", [3031] = "" },
	[3036] = { [3012] = "", [3037] = "", [3038] = "", [3013] = "", [3039] = "", [3008] = "", [3011] = "" },
	[3037] = { [3036] = "", [3038] = "", [3007] = "", [3039] = "", [3009] = "", [3010] = "" },
	[3038] = { [3010] = "", [3041] = "", [3037] = "", [3007] = "", [3040] = "", [3039] = "", [3036] = "" },
	[3039] = { [3036] = "", [3041] = "", [3037] = "", [3038] = "", [3013] = "", [3040] = "", [3014] = "", [3012] = "" },
	[3040] = { [3041] = "", [3043] = "", [3038] = "", [3013] = "", [3042] = "", [3014] = "", [3039] = "" },
	[3041] = { [3040] = "", [3042] = "", [3038] = "", [3039] = "", [3051] = "Jump", [3043] = "" },
	[3042] = { [3040] = "", [3043] = "", [3050] = "Jump", [3041] = "", [3045] = "", [3044] = "" },
	[3043] = { [3040] = "", [3041] = "", [3045] = "", [3044] = "", [3042] = "", [3014] = "", [3015] = "" },
	[3044] = { [3046] = "", [3042] = "", [3016] = "", [3015] = "", [3047] = "", [3045] = "", [3043] = "" },
	[3045] = { [3046] = "", [3043] = "", [3047] = "", [3044] = "", [3042] = "" },
	[3046] = { [3044] = "", [3049] = "", [3048] = "", [3047] = "", [3045] = "" },
	[3047] = { [3046] = "", [3044] = "", [3049] = "", [3048] = "", [3045] = "" },
	[3048] = { [3046] = "", [3062] = "", [3049] = "", [3061] = "", [3056] = "", [3047] = "", [3057] = "", [3060] = "" },
	[3049] = { [3046] = "", [3048] = "", [3056] = "", [3047] = "", [3057] = "" },
	[3050] = { [3051] = "", [3042] = "", [3052] = "" },
	[3051] = { [3052] = "", [3041] = "", [3055] = "", [3050] = "" },
	[3052] = { [3050] = "", [3053] = "", [3055] = "", [3051] = "", [3054] = "" },
	[3053] = { [3052] = "", [3054] = "" },
	[3054] = { [3052] = "", [3055] = "", [3053] = "", [3028] = "", [3030] = "" },
	[3055] = { [3052] = "", [3028] = "", [3054] = "", [3030] = "", [3027] = "", [3051] = "" },
	[3056] = { [3049] = "", [3048] = "", [3057] = "", [3059] = "", [3058] = "" },
	[3057] = { [3062] = "", [3061] = "", [3049] = "", [3048] = "", [3056] = "", [3058] = "", [3059] = "", [3060] = "" },
	[3058] = { [3062] = "", [3059] = "", [3057] = "", [3056] = "", [3061] = "" },
	[3059] = { [3057] = "", [3056] = "", [3058] = "" },
	[3060] = { [3057] = "", [3072] = "Jump1", [3061] = "", [3048] = "" },
	[3061] = { [3062] = "", [3072] = "Jump", [3058] = "", [3057] = "", [3071] = "Jump", [3048] = "", [3060] = "" },
	[3062] = {
		[3071] = "Jump",
		[3065] = "",
		[3061] = "",
		[3058] = "",
		[3057] = "",
		[3063] = "",
		[3066] = "",
		[3048] = "",
	},
	[3063] = { [3062] = "", [3065] = "", [3066] = "", [3074] = "Jump", [3071] = "Jump", [3067] = "", [3064] = "" },
	[3064] = { [3067] = "", [3074] = "Jump", [3066] = "", [3063] = "", [2917] = "Jump" },
	[3065] = { [3062] = "", [3063] = "", [3066] = "", [3068] = "" },
	[3066] = { [3062] = "", [3065] = "", [3070] = "", [3069] = "", [3068] = "", [3063] = "", [3067] = "", [3064] = "" },
	[3067] = { [3064] = "", [3066] = "", [3070] = "", [3069] = "", [3063] = "", [2917] = "Jump", [2916] = "Jump" },
	[3068] = { [3065] = "", [3066] = "", [3069] = "" },
	[3069] = { [3067] = "", [3070] = "", [3066] = "", [3068] = "" },
	[3070] = {
		[3067] = "",
		[2927] = "Jump",
		[3066] = "",
		[2910] = "Jump",
		[3069] = "",
		[2917] = "Jump",
		[2916] = "Jump",
	},
	[3071] = { [3062] = "", [3072] = "", [3061] = "", [3073] = "", [3063] = "", [3075] = "", [3074] = "" },
	[3072] = { [3071] = "", [3074] = "", [3061] = "", [3073] = "", [3075] = "", [3026] = "", [3060] = "" },
	[3073] = { [3071] = "", [3072] = "", [3026] = "", [3075] = "" },
	[3074] = { [3064] = "", [3072] = "", [3075] = "", [3063] = "", [3071] = "" },
	[3075] = { [3071] = "", [3072] = "", [3073] = "", [3074] = "" },
	[3076] = { [3062] = "", [2726] = "", [3061] = "", [3057] = "" },
	[3077] = { [2931] = "Jump", [2932] = "Jump", [2933] = "Jump", [2726] = "", [3079] = "" },
	[3078] = { [3062] = "", [3076] = "", [3061] = "", [3048] = "", [3079] = "", [3066] = "" },
	[3079] = { [2931] = "Jump", [2932] = "Jump", [3078] = "", [2930] = "Jump" },
	[3080] = {
		[3081] = "",
		[2558] = "MultiJump",
		[1763] = "",
		[2560] = "MultiJump",
		[1764] = "",
		[2559] = "MultiJump",
		[2557] = "MultiJump",
	},
	[3081] = { [3080] = "", [1763] = "", [3082] = "", [2558] = "MultiJump", [1762] = "", [2559] = "MultiJump" },
	[3082] = { [2556] = "", [2557] = "", [3081] = "MultiJump", [3083] = "", [2558] = "" },
	[3083] = { [3082] = "", [3084] = "Jump" },
	[3084] = { [3083] = "", [3090] = "", [3085] = "" },
	[3085] = { [3086] = "", [3090] = "", [3084] = "" },
	[3086] = { [3087] = "", [3091] = "", [3090] = "", [3085] = "" },
	[3087] = { [3091] = "", [3090] = "", [3088] = "", [3086] = "", [3092] = "" },
	[3088] = { [3089] = "", [3091] = "", [3092] = "", [3087] = "" },
	[3089] = { [3092] = "", [3095] = "MultiJump", [3093] = "", [3088] = "" },
	[3090] = {
		[2564] = "Jump",
		[3082] = "",
		[3084] = "",
		[3083] = "",
		[3086] = "",
		[2556] = "Jump",
		[2572] = "Jump",
		[3085] = "",
		[3091] = "",
		[3087] = "",
	},
	[3091] = {
		[3087] = "",
		[3092] = "",
		[2580] = "Jump",
		[3090] = "",
		[3088] = "",
		[3086] = "",
		[2572] = "Jump",
		[2588] = "Jump",
	},
	[3092] = {
		[3087] = "",
		[3091] = "",
		[2580] = "Jump",
		[2588] = "Jump",
		[3088] = "",
		[2596] = "Jump",
		[3093] = "",
		[3089] = "",
	},
	[3093] = { [2604] = "Jump", [3092] = "", [3094] = "", [2612] = "Jump", [3089] = "" },
	[3094] = { [3093] = "", [2612] = "Jump" },
	[3095] = { [3089] = "", [3096] = "", [3099] = "" },
	[3096] = { [3087] = "", [3088] = "", [3095] = "", [3099] = "", [3097] = "" },
	[3097] = { [3098] = "", [3096] = "", [3087] = "", [3086] = "", [3099] = "", [3100] = "" },
	[3098] = { [3097] = "", [3085] = "", [3099] = "", [3086] = "", [3100] = "" },
	[3099] = { [3098] = "", [3096] = "", [3095] = "", [3097] = "", [3100] = "" },
	[3100] = { [3098] = "", [3099] = "", [3097] = "", [3103] = "MultiJump" },
	[3101] = { [3102] = "", [3099] = "" },
	[3102] = { [3101] = "", [3103] = "" },
	[3103] = { [3102] = "", [3104] = "", [3100] = "" },
	[3104] = { [3105] = "", [3103] = "" },
	[3105] = { [3104] = "", [3106] = "" },
	[3106] = { [3107] = "", [3105] = "" },
	[3107] = { [3106] = "", [3108] = "Jump" },
	[3108] = { [3107] = "", [3109] = "Jump" },
	[3109] = { [3110] = "", [3118] = "", [3108] = "", [3114] = "" },
	[3110] = { [3118] = "", [3119] = "", [3109] = "", [3114] = "" },
	[3111] = { [3097] = "", [3101] = "", [3112] = "", [3116] = "", [3115] = "", [3098] = "" },
	[3112] = { [3113] = "", [3103] = "", [3111] = "", [3116] = "", [3104] = "", [3105] = "" },
	[3113] = { [3112] = "", [3106] = "", [3114] = "", [3104] = "", [3105] = "" },
	[3114] = { [3113] = "", [3109] = "", [3106] = "", [3107] = "", [3110] = "", [3105] = "" },
	[3115] = { [3097] = "", [3096] = "", [3122] = "", [3121] = "", [3111] = "", [3116] = "", [3117] = "", [3098] = "" },
	[3116] = { [3115] = "", [3117] = "", [3112] = "", [3111] = "", [3121] = "" },
	[3117] = { [3097] = "", [3096] = "", [3115] = "", [3124] = "", [3121] = "", [3116] = "", [3120] = "", [3123] = "" },
	[3118] = { [3110] = "", [3109] = "" },
	[3119] = { [3110] = "", [3121] = "" },
	[3120] = { [3131] = "", [3096] = "", [3129] = "", [3124] = "", [3092] = "", [3091] = "", [3117] = "", [3123] = "" },
	[3121] = { [3115] = "", [3117] = "", [3122] = "", [3119] = "", [3116] = "" },
	[3122] = { [3115] = "", [3121] = "", [3123] = "Jump" },
	[3123] = { [3116] = "", [3117] = "", [3122] = "", [3124] = "", [3126] = "", [3120] = "", [3125] = "", [3129] = "" },
	[3124] = { [3117] = "", [3126] = "", [3131] = "", [3116] = "", [3120] = "", [3125] = "", [3123] = "" },
	[3125] = { [3127] = "", [3124] = "", [3129] = "", [3130] = "", [3126] = "", [3123] = "" },
	[3126] = { [3124] = "", [3129] = "", [3128] = "", [3125] = "", [3123] = "" },
	[3127] = { [3129] = "", [3130] = "", [3125] = "", [3128] = "" },
	[3128] = { [3126] = "", [3127] = "", [3129] = "" },
	[3129] = { [3125] = "", [3128] = "", [3127] = "", [3120] = "", [3126] = "", [3123] = "" },
	[3130] = { [3127] = "", [3125] = "" },
	[3131] = { [3091] = "", [3132] = "", [3124] = "Jump", [3092] = "", [3120] = "Jump" },
	[3132] = { [3092] = "", [3091] = "", [3133] = "", [3131] = "" },
	[3133] = { [3132] = "", [3134] = "" },
	[3134] = { [3135] = "", [3133] = "" },
	[3135] = { [3136] = "", [3134] = "" },
	[3136] = { [3135] = "Jump", [3137] = "" },
	[3137] = { [3136] = "Jump", [3138] = "" },
	[3138] = { [3137] = "Jump", [3139] = "" },
	[3139] = { [3141] = "", [3140] = "", [3138] = "" },
	[3140] = { [3141] = "", [3139] = "" },
	[3141] = { [3139] = "", [3140] = "" },
	[3142] = { [483] = "", [3289] = "", [471] = "", [3286] = "", [3203] = "", [495] = "" },
	[3143] = { [3147] = "Jump", [1587] = "", [3144] = "", [1585] = "" },
	[3144] = { [3147] = "Jump", [3151] = "Jump", [1583] = "", [1585] = "", [3143] = "" },
	[3145] = { [1576] = "", [3150] = "Jump", [1573] = "", [1569] = "" },
	[3146] = { [1583] = "", [3151] = "Jump", [1576] = "", [1580] = "" },
	[3147] = { [3144] = "", [3151] = "", [3148] = "", [1602] = "Jump", [3143] = "" },
	[3148] = { [3147] = "", [3149] = "", [3151] = "", [1601] = "Jump" },
	[3149] = { [3148] = "", [3151] = "", [1599] = "Jump", [3150] = "", [1576] = "" },
	[3150] = { [3145] = "", [3149] = "", [1597] = "Jump", [3151] = "" },
	[3151] = { [3147] = "", [3146] = "", [3148] = "", [1583] = "", [3149] = "", [3144] = "", [3150] = "" },
	[3152] = { [3153] = "", [3155] = "", [1608] = "", [3154] = "", [1609] = "" },
	[3153] = { [3155] = "", [3152] = "", [3154] = "", [3156] = "" },
	[3154] = { [3156] = "", [3152] = "", [1608] = "", [3157] = "", [3155] = "", [3153] = "", [3158] = "", [1609] = "" },
	[3155] = { [3156] = "", [3152] = "", [3157] = "", [3153] = "", [3154] = "", [1609] = "" },
	[3156] = { [3160] = "Jump", [3155] = "", [3153] = "", [3154] = "", [3161] = "Jump" },
	[3157] = { [1606] = "", [3158] = "", [3160] = "Jump", [3155] = "", [1607] = "", [3154] = "", [1608] = "" },
	[3158] = { [3157] = "", [3159] = "Jump", [1606] = "", [1607] = "", [1608] = "", [3154] = "", [1609] = "" },
	[3159] = { [3161] = "", [3162] = "", [3158] = "", [3160] = "" },
	[3160] = { [3156] = "", [3157] = "", [3161] = "", [3162] = "", [3159] = "" },
	[3161] = { [3156] = "", [3160] = "", [3163] = "Jump", [3162] = "", [3159] = "" },
	[3162] = { [3161] = "", [3163] = "Jump", [3159] = "", [3160] = "" },
	[3163] = { [1633] = "", [3164] = "", [3161] = "", [3162] = "", [1632] = "", [1634] = "" },
	[3164] = { [3165] = "Jump", [1634] = "", [3155] = "", [3153] = "", [1635] = "", [3163] = "" },
	[3165] = { [1651] = "", [1646] = "", [3166] = "", [1656] = "", [3164] = "" },
	[3166] = { [1651] = "", [1609] = "", [3165] = "", [1656] = "", [1661] = "", [1610] = "" },
	[3167] = { [1514] = "", [1515] = "", [3168] = "" },
	[3168] = { [3169] = "", [3167] = "" },
	[3169] = { [3170] = "", [3172] = "", [3168] = "" },
	[3170] = { [3171] = "", [3172] = "", [3169] = "" },
	[3171] = { [3170] = "", [3172] = "" },
	[3172] = { [3170] = "", [3173] = "", [3169] = "", [3171] = "" },
	[3173] = { [3175] = "", [3172] = "", [3185] = "" },
	[3174] = { [3192] = "", [3176] = "", [3186] = "Jump1", [3175] = "", [3185] = "" },
	[3175] = { [3192] = "", [3176] = "", [3182] = "", [3177] = "", [3173] = "", [3174] = "", [3185] = "" },
	[3176] = { [3192] = "", [3175] = "", [3182] = "", [3190] = "", [3191] = "", [3174] = "" },
	[3177] = { [3175] = "", [3182] = "", [3181] = "", [3180] = "", [3178] = "" },
	[3178] = { [990] = "", [3179] = "", [3177] = "", [3180] = "", [1012] = "", [1001] = "" },
	[3179] = {
		[58] = "",
		[1001] = "",
		[52] = "",
		[990] = "",
		[141] = "",
		[3178] = "",
		[46] = "",
		[1012] = "",
		[3180] = "",
	},
	[3180] = { [105] = "", [3178] = "", [3179] = "", [3177] = "", [123] = "", [114] = "", [132] = "", [3181] = "" },
	[3181] = { [3183] = "", [3182] = "", [3180] = "", [3177] = "" },
	[3182] = {
		[3192] = "",
		[3177] = "",
		[2417] = "",
		[3176] = "",
		[2444] = "",
		[3181] = "",
		[2435] = "",
		[2426] = "",
		[3175] = "",
	},
	[3183] = { [3184] = "DropWait", [3181] = "" },
	[3184] = {},
	[3185] = { [3187] = "Jump1", [3175] = "", [3173] = "", [3174] = "" },
	[3186] = { [3187] = "", [3174] = "", [3188] = "" },
	[3187] = { [3185] = "", [3188] = "", [3186] = "" },
	[3188] = { [3187] = "", [3189] = "", [3186] = "" },
	[3189] = { [611] = "", [624] = "", [623] = "", [3188] = "", [612] = "" },
	[3190] = { [3192] = "", [3176] = "", [3191] = "", [614] = "Jump", [613] = "Jump", [612] = "Jump", [615] = "Jump" },
	[3191] = {
		[2552] = "Jump",
		[2400] = "Jump",
		[3190] = "",
		[148] = "Jump",
		[2551] = "Jump",
		[3176] = "",
		[2392] = "Jump",
		[2540] = "Jump",
		[3192] = "",
		[2401] = "Jump",
	},
	[3192] = {
		[3174] = "",
		[2400] = "Jump",
		[3191] = "",
		[3175] = "",
		[3182] = "",
		[2392] = "Jump",
		[3190] = "",
		[3176] = "",
		[2401] = "Jump",
	},
	[3193] = { [1691] = "", [1520] = "", [1692] = "", [1693] = "", [3194] = "", [1521] = "" },
	[3194] = { [1520] = "", [3193] = "", [1692] = "", [1521] = "", [1694] = "", [1693] = "", [1695] = "" },
	[3195] = { [1556] = "", [3196] = "", [411] = "", [423] = "", [1557] = "" },
	[3196] = { [3195] = "", [423] = "", [3197] = "" },
	[3197] = { [3198] = "", [3199] = "", [1866] = "", [3196] = "", [1859] = "" },
	[3198] = {
		[3200] = "",
		[3199] = "",
		[3197] = "",
		[1839] = "",
		[1861] = "",
		[1838] = "",
		[1866] = "",
		[1867] = "",
		[1853] = "",
	},
	[3199] = { [3198] = "", [3197] = "", [3200] = "" },
	[3200] = { [3210] = "Jump" },
	[3201] = { [3202] = "", [3207] = "", [3204] = "", [459] = "", [447] = "", [3203] = "" },
	[3202] = { [3201] = "", [435] = "", [423] = "", [3204] = "", [3207] = "" },
	[3203] = { [3142] = "", [3201] = "", [459] = "", [471] = "", [3289] = "", [3286] = "" },
	[3204] = { [3205] = "", [3201] = "", [3202] = "" },
	[3205] = { [3209] = "", [3204] = "", [3206] = "" },
	[3206] = { [3208] = "", [3209] = "", [3205] = "", [1852] = "", [1866] = "", [1859] = "" },
	[3207] = { [3201] = "", [3202] = "", [3208] = "" },
	[3208] = { [3209] = "", [3207] = "", [3206] = "" },
	[3209] = { [1845] = "", [3206] = "", [3205] = "", [1852] = "", [1859] = "", [3208] = "" },
	[3210] = { [3213] = "", [3237] = "", [3216] = "", [3231] = "", [3232] = "", [3233] = "", [3230] = "", [3218] = "" },
	[3211] = { [3213] = "Jump1", [1840] = "", [1839] = "", [1833] = "", [1832] = "", [3237] = "Jump1", [3212] = "" },
	[3212] = { [3213] = "Jump1", [1831] = "", [3211] = "", [1838] = "", [1832] = "", [3236] = "Jump1", [1839] = "" },
	[3213] = { [3237] = "", [3236] = "", [3212] = "", [3210] = "MultiJump", [3230] = "Jump", [3211] = "" },
	[3214] = { [3215] = "Jump1", [3217] = "MultiJump" },
	[3215] = { [3214] = "", [3237] = "", [3216] = "MultiJump", [3293] = "" },
	[3216] = { [3237] = "", [3221] = "", [3211] = "", [3212] = "", [3210] = "", [3217] = "", [3215] = "", [3218] = "" },
	[3217] = { [3214] = "", [3216] = "Jump1", [3221] = "Jump1", [3215] = "", [3223] = "" },
	[3218] = { [3216] = "", [3221] = "", [3219] = "Jump1", [3224] = "", [3210] = "" },
	[3219] = { [3311] = "", [3222] = "", [3310] = "", [3220] = "", [3218] = "" },
	[3220] = { [3213] = "", [3216] = "", [3219] = "", [3310] = "", [3210] = "" },
	[3221] = { [3216] = "", [3217] = "", [3223] = "", [3224] = "", [3218] = "" },
	[3222] = { [3309] = "", [3221] = "", [3219] = "", [3310] = "", [3225] = "" },
	[3223] = { [3221] = "Jump1", [3224] = "", [3229] = "", [3217] = "", [3226] = "" },
	[3224] = { [3229] = "", [3221] = "Jump1", [3225] = "", [3223] = "", [3227] = "", [3218] = "Jump1" },
	[3225] = { [3222] = "Jump1", [3228] = "", [3227] = "", [3224] = "" },
	[3226] = { [3223] = "Jump1", [3227] = "", [3229] = "" },
	[3227] = { [3224] = "Jump1", [3229] = "", [3226] = "" },
	[3228] = { [3225] = "Jump1" },
	[3229] = { [3226] = "", [3223] = "Jump1", [3227] = "", [3224] = "Jump1" },
	[3230] = { [3213] = "", [3231] = "Jump1", [3210] = "MultiJump", [3235] = "", [3236] = "" },
	[3231] = { [3238] = "", [3210] = "Jump1", [3235] = "", [3232] = "", [3230] = "" },
	[3232] = { [3231] = "", [3210] = "Jump1", [3233] = "", [3238] = "", [3239] = "" },
	[3233] = { [3210] = "Jump1", [3240] = "", [3232] = "", [3234] = "" },
	[3234] = { [3233] = "" },
	[3235] = { [3238] = "", [3236] = "", [3231] = "Jump1", [3230] = "" },
	[3236] = { [3213] = "", [1831] = "", [3212] = "", [3237] = "", [3235] = "Jump1", [3230] = "Jump1" },
	[3237] = { [3213] = "", [3236] = "", [3211] = "", [3215] = "", [3293] = "", [1833] = "" },
	[3238] = { [3231] = "Jump1", [3232] = "Jump1", [3235] = "" },
	[3239] = { [3232] = "Jump1", [3240] = "" },
	[3240] = { [3233] = "Jump1", [3239] = "" },
	[3241] = { [1899] = "", [1900] = "", [2642] = "", [3242] = "", [2628] = "", [3243] = "", [3261] = "", [2641] = "" },
	[3242] = {
		[3244] = "",
		[2629] = "",
		[2644] = "",
		[2643] = "",
		[3241] = "",
		[1900] = "",
		[3245] = "",
		[2628] = "",
		[3243] = "",
	},
	[3243] = { [3244] = "", [1900] = "", [3252] = "", [3245] = "", [1893] = "", [3242] = "" },
	[3244] = {
		[2645] = "",
		[2629] = "",
		[2644] = "",
		[2643] = "",
		[3247] = "",
		[3246] = "",
		[2630] = "",
		[3245] = "",
		[2628] = "",
		[3242] = "",
		[3243] = "",
	},
	[3245] = { [3244] = "", [3242] = "", [3246] = "", [3253] = "", [3243] = "", [3252] = "", [3247] = "" },
	[3246] = {
		[3244] = "",
		[2645] = "",
		[2629] = "",
		[3249] = "",
		[2644] = "",
		[2631] = "",
		[3247] = "",
		[2630] = "",
		[3245] = "",
		[3248] = "",
		[2646] = "",
	},
	[3247] = { [3244] = "", [3254] = "", [3246] = "", [3249] = "", [3245] = "", [3253] = "", [3252] = "", [3248] = "" },
	[3248] = {
		[2645] = "",
		[3249] = "",
		[3250] = "",
		[2632] = "",
		[2631] = "",
		[3247] = "",
		[3246] = "",
		[2647] = "",
		[2630] = "",
		[3251] = "",
		[2646] = "",
	},
	[3249] = { [3253] = "", [3247] = "", [3246] = "", [3248] = "", [3250] = "", [3254] = "", [3251] = "" },
	[3250] = {
		[3251] = "",
		[3256] = "",
		[2648] = "",
		[2632] = "",
		[2649] = "",
		[2647] = "",
		[3248] = "",
		[3255] = "",
		[2633] = "",
		[3249] = "",
	},
	[3251] = { [3254] = "", [3249] = "", [3248] = "", [3250] = "", [3260] = "", [3255] = "" },
	[3252] = { [3253] = "", [3247] = "", [1893] = "", [3243] = "", [3245] = "" },
	[3253] = { [1932] = "", [3247] = "", [3252] = "", [3249] = "", [3245] = "", [3254] = "", [1934] = "", [1933] = "" },
	[3254] = { [3253] = "", [3247] = "", [3249] = "", [1934] = "", [1932] = "", [3251] = "", [1933] = "" },
	[3255] = { [3251] = "", [3256] = "", [3250] = "", [3260] = "", [3257] = "Jump1" },
	[3256] = { [3250] = "", [3255] = "", [3257] = "Jump1", [3259] = "Jump1" },
	[3257] = { [3256] = "", [3258] = "", [3255] = "", [3260] = "", [3259] = "" },
	[3258] = { [2352] = "", [3257] = "", [2806] = "", [2349] = "", [2805] = "", [2649] = "", [3259] = "" },
	[3259] = { [3257] = "", [2648] = "", [3258] = "", [3256] = "", [2649] = "", [2806] = "" },
	[3260] = { [3255] = "", [3257] = "Jump1", [3251] = "" },
	[3261] = { [3241] = "", [3262] = "" },
	[3262] = { [3263] = "", [2638] = "", [1888] = "", [3281] = "", [3261] = "", [3266] = "" },
	[3263] = { [3298] = "", [2638] = "", [3275] = "", [2623] = "", [3297] = "", [2653] = "", [3264] = "", [3280] = "" },
	[3264] = { [3263] = "", [2668] = "", [3280] = "", [2683] = "", [2653] = "", [3298] = "", [3265] = "" },
	[3265] = { [3297] = "", [3264] = "Jump", [2528] = "" },
	[3266] = { [3282] = "", [3281] = "", [3262] = "", [3267] = "" },
	[3267] = { [3282] = "", [3266] = "", [3268] = "" },
	[3268] = { [3284] = "", [3269] = "", [3302] = "", [3283] = "", [3285] = "", [3267] = "" },
	[3269] = { [3270] = "", [3283] = "", [3302] = "", [3284] = "", [3285] = "", [3268] = "" },
	[3270] = { [3271] = "", [3288] = "Jump", [3272] = "", [3269] = "" },
	[3271] = { [3270] = "", [3286] = "", [3209] = "", [3289] = "", [3206] = "", [3204] = "", [3272] = "" },
	[3272] = { [3270] = "", [3286] = "", [3287] = "Jump", [3271] = "", [3289] = "", [3288] = "Jump" },
	[3273] = { [3288] = "", [3287] = "", [3274] = "" },
	[3274] = { [3275] = "Jump", [3273] = "" },
	[3275] = { [3263] = "", [519] = "", [3280] = "", [3298] = "", [3279] = "", [3276] = "", [543] = "", [531] = "" },
	[3276] = { [3298] = "", [3275] = "", [3299] = "", [2506] = "", [2507] = "", [2505] = "", [2508] = "" },
	[3277] = { [3278] = "" },
	[3278] = { [3279] = "", [3277] = "" },
	[3279] = { [3278] = "", [3275] = "Jump", [3280] = "" },
	[3280] = { [3263] = "", [3264] = "", [3275] = "Jump", [3279] = "" },
	[3281] = { [3263] = "", [3266] = "", [3284] = "", [3283] = "", [3262] = "", [3282] = "" },
	[3282] = { [3281] = "", [3266] = "", [3283] = "", [3284] = "", [3267] = "" },
	[3283] = { [3281] = "", [3282] = "", [3284] = "", [3268] = "", [3269] = "" },
	[3284] = {
		[3281] = "",
		[3282] = "",
		[3269] = "",
		[1874] = "",
		[1888] = "",
		[3285] = "",
		[3283] = "",
		[1881] = "",
		[3268] = "",
	},
	[3285] = { [1874] = "", [3268] = "", [1867] = "", [3284] = "", [1881] = "", [3269] = "" },
	[3286] = { [3142] = "", [3287] = "Jump", [3271] = "", [3272] = "", [3203] = "" },
	[3287] = { [3288] = "", [3273] = "", [3286] = "", [3272] = "" },
	[3288] = { [3270] = "", [3287] = "", [3273] = "", [3272] = "" },
	[3289] = { [3142] = "", [3271] = "", [3205] = "", [3272] = "", [3203] = "", [3208] = "" },
	[3290] = { [3291] = "", [1965] = "", [1961] = "", [3292] = "", [1956] = "" },
	[3291] = { [1965] = "", [3290] = "", [3304] = "", [1973] = "", [1969] = "" },
	[3292] = { [2024] = "", [2031] = "", [3290] = "", [2038] = "", [2018] = "", [2017] = "", [2039] = "" },
	[3293] = { [3215] = "", [1833] = "", [3237] = "" },
	[3294] = { [3295] = "", [2023] = "" },
	[3295] = { [3294] = "", [2022] = "", [3296] = "" },
	[3296] = { [3295] = "", [2021] = "" },
	[3297] = { [3263] = "", [3298] = "", [152] = "", [2537] = "", [2528] = "", [3265] = "" },
	[3298] = { [3276] = "", [3275] = "", [3297] = "", [3264] = "", [3263] = "" },
	[3299] = { [3276] = "", [543] = "", [2504] = "", [531] = "" },
	[3300] = { [3301] = "" },
	[3301] = { [3300] = "", [3302] = "" },
	[3302] = { [3268] = "", [3269] = "", [3301] = "" },
	[3303] = { [3304] = "", [3305] = "" },
	[3304] = { [3303] = "", [1965] = "", [3291] = "" },
	[3305] = { [3303] = "", [1956] = "", [1961] = "" },
	[3306] = { [3311] = "", [3218] = "" },
	[3307] = { [3306] = "Reset" },
	[3308] = { [3307] = "Reset", [3309] = "" },
	[3309] = { [3222] = "", [3308] = "", [3310] = "" },
	[3310] = { [3222] = "", [3220] = "", [3309] = "", [3219] = "" },
	[3311] = { [3306] = "", [3219] = "" },
	[3312] = { [3321] = "", [3145] = "", [3313] = "", [3320] = "" },
	[3313] = { [3146] = "", [3312] = "", [1576] = "", [3320] = "", [3321] = "", [3145] = "", [3314] = "", [3322] = "" },
	[3314] = {
		[3146] = "",
		[3322] = "",
		[3323] = "",
		[1583] = "",
		[3313] = "",
		[1576] = "",
		[3321] = "",
		[3145] = "",
		[3315] = "",
	},
	[3315] = {
		[3146] = "",
		[3322] = "",
		[3323] = "",
		[1583] = "",
		[1586] = "",
		[3324] = "",
		[1576] = "",
		[3316] = "",
		[3314] = "",
		[1585] = "",
	},
	[3316] = {
		[3146] = "",
		[3144] = "",
		[3324] = "",
		[3323] = "",
		[3325] = "",
		[1586] = "",
		[1585] = "",
		[3317] = "",
		[3315] = "",
	},
	[3317] = {
		[3144] = "",
		[3316] = "",
		[408] = "",
		[422] = "",
		[421] = "",
		[3325] = "",
		[423] = "",
		[3326] = "",
		[3324] = "",
	},
	[3320] = { [3312] = "", [3313] = "", [3321] = "", [3328] = "", [3329] = "" },
	[3321] = { [3322] = "", [3312] = "", [3313] = "", [3320] = "", [3328] = "", [3330] = "", [3314] = "", [3329] = "" },
	[3322] = { [3329] = "", [3331] = "", [3313] = "", [3323] = "", [3321] = "", [3330] = "", [3314] = "", [3315] = "" },
	[3323] = { [3316] = "", [3331] = "", [3324] = "", [3322] = "", [3332] = "", [3330] = "", [3314] = "", [3315] = "" },
	[3324] = { [3316] = "", [3331] = "", [3332] = "", [3325] = "", [3323] = "", [3317] = "", [3333] = "", [3315] = "" },
	[3325] = { [3334] = "", [3317] = "", [3333] = "", [3324] = "", [3332] = "", [3316] = "", [3326] = "" },
	[3326] = {
		[409] = "",
		[3317] = "",
		[3335] = "",
		[434] = "",
		[3334] = "",
		[422] = "",
		[421] = "",
		[3325] = "",
		[423] = "",
		[3333] = "",
	},
	[3328] = { [3336] = "", [3320] = "", [3321] = "", [3337] = "", [3329] = "" },
	[3329] = { [3322] = "", [3337] = "", [3336] = "", [3320] = "", [3321] = "", [3330] = "", [3328] = "", [3338] = "" },
	[3330] = { [3339] = "", [3331] = "", [3338] = "", [3322] = "", [3321] = "", [3337] = "", [3323] = "", [3329] = "" },
	[3331] = { [3332] = "", [3340] = "", [3339] = "", [3322] = "", [3323] = "", [3330] = "", [3324] = "", [3338] = "" },
	[3332] = { [3341] = "", [3331] = "", [3340] = "", [3324] = "", [3323] = "", [3339] = "", [3333] = "", [3325] = "" },
	[3333] = { [3324] = "", [3340] = "", [3341] = "", [3325] = "", [3332] = "", [3326] = "", [3334] = "", [3342] = "" },
	[3334] = { [3343] = "", [3341] = "", [3326] = "", [3325] = "", [3335] = "", [3333] = "", [3342] = "" },
	[3335] = { [422] = "", [3343] = "", [459] = "", [447] = "", [3326] = "", [434] = "", [3334] = "", [3342] = "" },
	[3336] = { [3345] = "", [3344] = "", [3337] = "", [3328] = "", [3329] = "" },
	[3337] = { [3346] = "", [3344] = "", [3336] = "", [3345] = "", [3329] = "", [3330] = "", [3328] = "", [3338] = "" },
	[3338] = { [3347] = "", [3331] = "", [3337] = "", [3345] = "", [3339] = "", [3330] = "", [3346] = "", [3329] = "" },
	[3339] = { [3347] = "", [3331] = "", [3348] = "", [3340] = "", [3332] = "", [3330] = "", [3346] = "", [3338] = "" },
	[3340] = { [3348] = "", [3331] = "", [3349] = "", [3347] = "", [3332] = "", [3339] = "", [3341] = "", [3333] = "" },
	[3341] = { [3348] = "", [3340] = "", [3334] = "", [3350] = "", [3332] = "", [3349] = "", [3333] = "", [3342] = "" },
	[3342] = { [3351] = "", [3334] = "", [3333] = "", [3350] = "", [3335] = "", [3349] = "", [3341] = "", [3343] = "" },
	[3343] = {
		[435] = "",
		[3335] = "",
		[3334] = "",
		[3208] = "",
		[447] = "",
		[459] = "",
		[3350] = "",
		[3205] = "",
		[3351] = "",
		[3207] = "",
		[3342] = "",
	},
	[3344] = { [3336] = "", [3345] = "", [3353] = "", [3337] = "", [3352] = "" },
	[3345] = { [3352] = "", [3354] = "", [3336] = "", [3346] = "", [3353] = "", [3337] = "", [3344] = "", [3338] = "" },
	[3346] = { [3347] = "", [3354] = "", [3355] = "", [3345] = "", [3353] = "", [3337] = "", [3339] = "", [3338] = "" },
	[3347] = { [3348] = "", [3340] = "", [3356] = "", [3354] = "", [3355] = "", [3339] = "", [3346] = "", [3338] = "" },
	[3348] = { [3347] = "", [3340] = "", [3357] = "", [3356] = "", [3355] = "", [3339] = "", [3341] = "", [3349] = "" },
	[3349] = { [3348] = "", [3340] = "", [3357] = "", [3350] = "", [3358] = "", [3356] = "", [3341] = "", [3342] = "" },
	[3350] = { [3359] = "", [3357] = "", [3351] = "", [3343] = "", [3358] = "", [3349] = "", [3341] = "", [3342] = "" },
	[3351] = {
		[435] = "",
		[3205] = "",
		[3343] = "",
		[3208] = "",
		[3206] = "",
		[459] = "",
		[3350] = "",
		[3358] = "",
		[447] = "",
		[3359] = "",
		[3342] = "",
	},
	[3352] = { [3345] = "", [3353] = "", [3361] = "", [3344] = "", [3360] = "" },
	[3353] = { [3360] = "", [3354] = "", [3362] = "", [3345] = "", [3361] = "", [3346] = "", [3344] = "", [3352] = "" },
	[3354] = { [3347] = "", [3361] = "", [3362] = "", [3345] = "", [3353] = "", [3363] = "", [3346] = "", [3355] = "" },
	[3355] = { [3347] = "", [3354] = "", [3362] = "", [3364] = "", [3363] = "", [3356] = "", [3346] = "", [3348] = "" },
	[3356] = { [3348] = "", [3357] = "", [3365] = "", [3363] = "", [3355] = "", [3349] = "", [3364] = "", [3347] = "" },
	[3357] = { [3348] = "", [3366] = "", [3365] = "", [3350] = "", [3358] = "", [3349] = "", [3364] = "", [3356] = "" },
	[3358] = { [3367] = "", [3357] = "", [3365] = "", [3350] = "", [3366] = "", [3349] = "", [3351] = "", [3359] = "" },
	[3359] = { [3206] = "", [3366] = "", [459] = "", [3350] = "", [3358] = "", [3351] = "", [447] = "", [3367] = "" },
	[3360] = { [3392] = "", [3368] = "", [3353] = "", [3361] = "", [3352] = "" },
	[3361] = {
		[3392] = "",
		[3352] = "",
		[3354] = "",
		[3362] = "",
		[3360] = "",
		[3353] = "",
		[3393] = "",
		[3368] = "",
		[3370] = "",
	},
	[3362] = { [3393] = "", [3354] = "", [3370] = "", [3371] = "", [3361] = "", [3363] = "", [3355] = "", [3353] = "" },
	[3363] = { [3370] = "", [3354] = "", [3362] = "", [3371] = "", [3355] = "", [3356] = "", [3364] = "", [3372] = "" },
	[3364] = { [3373] = "", [3357] = "", [3356] = "", [3371] = "", [3355] = "", [3365] = "", [3363] = "", [3372] = "" },
	[3365] = { [3373] = "", [3357] = "", [3374] = "", [3366] = "", [3358] = "", [3356] = "", [3364] = "", [3372] = "" },
	[3366] = { [3373] = "", [3357] = "", [3374] = "", [3367] = "", [3358] = "", [3365] = "", [3375] = "", [3359] = "" },
	[3367] = { [3374] = "", [3366] = "", [3358] = "", [3206] = "", [3375] = "", [3359] = "" },
	[3368] = { [3376] = "", [3393] = "", [3360] = "", [3361] = "", [3392] = "", [3377] = "" },
	[3370] = { [3379] = "", [3378] = "", [3362] = "", [3377] = "", [3361] = "", [3363] = "", [3393] = "", [3371] = "" },
	[3371] = { [3379] = "", [3378] = "", [3370] = "", [3380] = "", [3362] = "", [3363] = "", [3364] = "", [3372] = "" },
	[3372] = { [3373] = "", [3381] = "", [3380] = "", [3371] = "", [3379] = "", [3363] = "", [3364] = "", [3365] = "" },
	[3373] = { [3382] = "", [3374] = "", [3380] = "", [3366] = "", [3381] = "", [3365] = "", [3364] = "", [3372] = "" },
	[3374] = { [3373] = "", [3381] = "", [3383] = "", [3366] = "", [3367] = "", [3365] = "", [3375] = "", [3382] = "" },
	[3375] = { [3198] = "", [3374] = "", [3366] = "", [3367] = "", [3206] = "", [1866] = "", [3383] = "", [3382] = "" },
	[3376] = { [3392] = "", [3368] = "", [3377] = "", [3385] = "", [3384] = "" },
	[3377] = { [3392] = "", [3376] = "", [3370] = "", [3386] = "", [3378] = "", [3385] = "", [3384] = "", [3368] = "" },
	[3378] = { [3379] = "", [3387] = "", [3370] = "", [3377] = "", [3386] = "", [3385] = "", [3371] = "" },
	[3379] = { [3387] = "", [3378] = "", [3380] = "", [3371] = "", [3388] = "", [3386] = "", [3370] = "", [3372] = "" },
	[3380] = { [3379] = "", [3381] = "", [3388] = "", [3371] = "", [3389] = "", [3387] = "", [3373] = "", [3372] = "" },
	[3381] = { [3373] = "", [3374] = "", [3380] = "", [3390] = "", [3388] = "", [3389] = "", [3372] = "", [3382] = "" },
	[3382] = { [3373] = "", [3383] = "", [3390] = "", [3389] = "", [3381] = "", [3375] = "", [3374] = "" },
	[3383] = { [3198] = "", [3374] = "", [3211] = "", [3390] = "", [1866] = "", [3375] = "", [3382] = "" },
	[3384] = { [3385] = "", [3376] = "", [3377] = "" },
	[3385] = { [3376] = "", [3386] = "", [3377] = "", [3384] = "", [3378] = "" },
	[3386] = { [3387] = "", [3378] = "", [3377] = "", [3385] = "", [3379] = "" },
	[3387] = { [3379] = "", [3378] = "", [3386] = "", [3380] = "", [3388] = "" },
	[3388] = { [3379] = "", [3381] = "", [3380] = "", [1846] = "", [3389] = "", [3387] = "", [1853] = "" },
	[3389] = {
		[3388] = "",
		[3200] = "",
		[3381] = "",
		[3380] = "",
		[1846] = "",
		[1853] = "",
		[1852] = "",
		[3390] = "",
		[3382] = "",
	},
	[3390] = { [3198] = "", [3383] = "", [3389] = "", [3200] = "", [3381] = "", [1866] = "", [1853] = "", [3382] = "" },
	[3392] = { [3376] = "", [3368] = "", [3377] = "", [3361] = "", [3394] = "", [3360] = "" },
	[3393] = { [3370] = "", [3361] = "", [3394] = "", [3368] = "", [3362] = "" },
	[3394] = { [3393] = "", [3392] = "" },
	[3395] = { [3177] = "DropWait" },
	[3396] = { [3415] = "", [929] = "", [1036] = "", [3398] = "", [930] = "", [3397] = "" },
	[3397] = { [3415] = "", [3396] = "", [3416] = "" },
	[3398] = { [3415] = "", [3396] = "", [929] = "" },
	[3399] = { [3170] = "", [3400] = "", [3169] = "", [3173] = "", [3171] = "", [3403] = "" },
	[3400] = { [3416] = "", [3401] = "", [3403] = "", [3402] = "", [3404] = "", [3399] = "" },
	[3401] = { [3418] = "", [3402] = "", [3403] = "", [3400] = "" },
	[3402] = { [3417] = "", [939] = "", [937] = "", [3400] = "", [938] = "", [3401] = "", [3404] = "", [3403] = "" },
	[3403] = { [3402] = "", [3400] = "", [3405] = "Jump", [3401] = "", [3404] = "", [3399] = "" },
	[3404] = { [3417] = "", [3402] = "", [3400] = "", [3403] = "" },
	[3405] = { [3406] = "Jump", [3400] = "", [3401] = "", [3399] = "", [3403] = "" },
	[3406] = { [3405] = "", [3407] = "" },
	[3407] = { [3406] = "", [3408] = "DiamondGlider" },
	[3408] = { [460] = "", [3409] = "", [472] = "", [1506] = "", [424] = "", [1503] = "", [436] = "", [448] = "" },
	[3409] = { [3408] = "", [3410] = "Diamond1" },
	[3410] = { [3409] = "Diamond3", [3411] = "" },
	[3411] = { [3412] = "Diamond1", [3410] = "" },
	[3412] = { [3411] = "Diamond3", [3413] = "" },
	[3413] = { [3412] = "", [3414] = "Diamond1" },
	[3414] = { [3413] = "Diamond2" },
	[3415] = { [3416] = "", [3398] = "", [3397] = "", [3396] = "" },
	[3416] = { [3415] = "", [3397] = "", [3400] = "Jump" },
	[3417] = { [925] = "", [3402] = "Jump", [3418] = "" },
	[3418] = { [3401] = "Jump", [939] = "", [938] = "", [3417] = "" },
	[3419] = { [1015] = "", [3421] = "", [3423] = "", [3427] = "", [3426] = "", [3420] = "" },
	[3420] = { [1003] = "", [1004] = "", [3419] = "" },
	[3421] = { [3429] = "", [3425] = "", [3427] = "", [3428] = "", [3426] = "" },
	[3422] = { [3424] = "", [3423] = "", [1018] = "Jump" },
	[3423] = { [3422] = "", [1017] = "Jump" },
	[3424] = { [3422] = "", [3425] = "" },
	[3425] = { [3421] = "", [3427] = "", [3426] = "", [3428] = "", [3424] = "Jump" },
	[3426] = { [3429] = "", [3421] = "", [3425] = "", [3427] = "", [1782] = "", [1787] = "", [1777] = "" },
	[3427] = { [3429] = "", [3421] = "", [3425] = "", [3428] = "", [1806] = "", [2999] = "", [3426] = "" },
	[3428] = { [3429] = "", [3421] = "", [3425] = "", [3427] = "", [1736] = "", [1734] = "", [1737] = "", [3000] = "" },
	[3429] = { [3428] = "", [3421] = "", [3426] = "", [3427] = "" },
	[3430] = { [3458] = "", [3457] = "", [3432] = "", [3431] = "Jump", [3434] = "", [947] = "" },
	[3431] = { [3433] = "", [1113] = "", [1157] = "", [3430] = "", [3432] = "", [1124] = "", [1135] = "", [1146] = "" },
	[3432] = { [3433] = "Jump", [3457] = "", [3458] = "", [3430] = "" },
	[3433] = { [1113] = "", [1135] = "", [3430] = "", [3432] = "", [3431] = "", [1102] = "", [1124] = "" },
	[3434] = { [3435] = "", [3430] = "" },
	[3435] = { [1201] = "Jump", [3434] = "", [3436] = "Night" },
	[3436] = { [3435] = "Night", [3437] = "" },
	[3437] = { [3436] = "", [3438] = "Night" },
	[3438] = { [3437] = "Night", [3439] = "" },
	[3439] = { [3438] = "", [3440] = "Night" },
	[3440] = { [3439] = "Night", [3441] = "" },
	[3441] = { [3440] = "", [3442] = "Night" },
	[3442] = { [3441] = "Night", [3443] = "" },
	[3443] = { [3442] = "", [3444] = "Night" },
	[3444] = { [3445] = "", [3443] = "Night" },
	[3445] = { [3446] = "Night", [3444] = "" },
	[3446] = { [3445] = "Night", [3447] = "" },
	[3447] = { [3448] = "Night", [3446] = "" },
	[3448] = { [3449] = "", [3447] = "Night" },
	[3449] = { [3450] = "Night", [3448] = "" },
	[3450] = { [3451] = "", [3449] = "Night" },
	[3451] = { [3452] = "Night", [3450] = "" },
	[3452] = { [3453] = "", [3451] = "Night" },
	[3453] = { [3452] = "", [3456] = "", [3454] = "" },
	[3454] = { [3453] = "", [3455] = "" },
	[3455] = { [3453] = "", [3454] = "" },
	[3456] = { [3457] = "" },
	[3457] = { [3458] = "", [936] = "", [3430] = "", [3432] = "", [947] = "", [925] = "" },
	[3458] = { [3457] = "", [936] = "", [3430] = "", [925] = "", [3459] = "Jump1", [947] = "", [3432] = "" },
	[3459] = { [3458] = "", [3460] = "" },
	[3460] = { [3463] = "", [3459] = "", [3462] = "", [3461] = "" },
	[3461] = { [3463] = "", [3462] = "" },
	[3462] = { [3463] = "", [3461] = "" },
	[3463] = { [3460] = "Jump", [3461] = "", [3462] = "" },
	[3464] = { [1153] = "", [1143] = "", [1110] = "", [1152] = "", [1097] = "", [1121] = "", [1098] = "", [1132] = "" },
	[3465] = { [2120] = "", [2085] = "", [2088] = "", [2080] = "", [2079] = "", [2082] = "" },
	[3466] = { [2841] = "", [2842] = "", [1993] = "", [1995] = "", [3467] = "Jump1" },
	[3467] = { [3466] = "", [2059] = "Jump1" },
	[3468] = { [2107] = "", [2103] = "", [2100] = "", [2148] = "CoconutJump", [2106] = "", [2059] = "" },
	[3469] = { [2148] = "CoconutJump", [2097] = "", [2094] = "", [2100] = "" },
	[3470] = { [2158] = "", [3471] = "", [3604] = "Jump1", [2148] = "", [3605] = "Jump1", [2159] = "", [2157] = "" },
	[3471] = { [3470] = "", [2148] = "", [3604] = "Jump1", [2157] = "", [3605] = "Jump1", [2159] = "", [2158] = "" },
	[3472] = { [2106] = "", [2103] = "", [2105] = "", [2100] = "", [2099] = "" },
	[3473] = {
		[814] = "",
		[2176] = "",
		[815] = "",
		[3478] = "",
		[3474] = "",
		[2173] = "",
		[816] = "",
		[3479] = "",
		[817] = "",
	},
	[3474] = { [3480] = "", [816] = "", [817] = "", [818] = "", [3479] = "", [3473] = "", [3478] = "", [3475] = "" },
	[3475] = { [3480] = "", [817] = "", [818] = "", [3481] = "", [3476] = "", [3479] = "", [3474] = "" },
	[3476] = { [3481] = "", [819] = "", [817] = "", [3480] = "", [3477] = "", [3482] = "", [818] = "", [3475] = "" },
	[3477] = { [3481] = "", [819] = "", [3476] = "", [3483] = "", [818] = "", [3482] = "" },
	[3478] = {
		[3485] = "",
		[2176] = "",
		[2177] = "",
		[3474] = "",
		[2174] = "",
		[3484] = "",
		[2173] = "",
		[3473] = "",
		[3479] = "",
		[2171] = "",
	},
	[3479] = { [3480] = "", [3486] = "", [3485] = "", [3484] = "", [3475] = "", [3473] = "", [3478] = "", [3474] = "" },
	[3480] = { [3481] = "", [3485] = "", [3487] = "", [3486] = "", [3476] = "", [3475] = "", [3479] = "", [3474] = "" },
	[3481] = { [3480] = "", [3488] = "", [3487] = "", [3486] = "", [3477] = "", [3482] = "", [3476] = "", [3475] = "" },
	[3482] = { [3481] = "", [3489] = "", [3488] = "", [3477] = "", [3483] = "", [3487] = "", [3476] = "" },
	[3483] = { [3489] = "", [3488] = "", [3540] = "", [3477] = "", [3482] = "" },
	[3484] = { [3490] = "", [3491] = "", [3485] = "", [2174] = "", [2171] = "", [2177] = "", [3479] = "", [3478] = "" },
	[3485] = { [3486] = "", [3491] = "", [3492] = "", [3490] = "", [3480] = "", [3484] = "", [3479] = "", [3478] = "" },
	[3486] = { [3480] = "", [3491] = "", [3487] = "", [3493] = "", [3492] = "", [3481] = "", [3479] = "", [3485] = "" },
	[3487] = { [3486] = "", [3494] = "", [3488] = "", [3493] = "", [3492] = "", [3482] = "", [3481] = "", [3480] = "" },
	[3488] = { [3481] = "", [3489] = "", [3487] = "", [3493] = "", [3495] = "", [3482] = "", [3494] = "", [3483] = "" },
	[3489] = { [3494] = "", [3488] = "", [3540] = "", [3495] = "", [3482] = "", [3483] = "" },
	[3490] = {
		[3484] = "",
		[3491] = "",
		[2168] = "",
		[2173] = "",
		[3496] = "",
		[3497] = "",
		[2174] = "",
		[2171] = "",
		[3485] = "",
	},
	[3491] = { [3490] = "", [3485] = "", [3492] = "", [3497] = "", [3496] = "", [3486] = "", [3484] = "", [3498] = "" },
	[3492] = { [3486] = "", [3491] = "", [3487] = "", [3493] = "", [3485] = "", [3497] = "", [3499] = "", [3498] = "" },
	[3493] = { [3486] = "", [3494] = "", [3492] = "", [3500] = "", [3487] = "", [3488] = "", [3499] = "", [3498] = "" },
	[3494] = { [3501] = "", [3489] = "", [3488] = "", [3493] = "", [3495] = "", [3500] = "", [3499] = "", [3487] = "" },
	[3495] = { [3494] = "", [3488] = "", [3501] = "", [3540] = "", [3500] = "", [3489] = "" },
	[3496] = { [3490] = "", [3491] = "", [3502] = "", [3497] = "", [3503] = "", [3604] = "", [2171] = "", [2173] = "" },
	[3497] = { [3496] = "", [3491] = "", [3492] = "", [3504] = "", [3503] = "", [3502] = "", [3490] = "", [3498] = "" },
	[3498] = { [3503] = "", [3491] = "", [3492] = "", [3497] = "", [3504] = "", [3505] = "", [3499] = "", [3493] = "" },
	[3499] = { [3506] = "", [3494] = "", [3492] = "", [3493] = "", [3504] = "", [3505] = "", [3500] = "", [3498] = "" },
	[3500] = { [3507] = "", [3494] = "", [3501] = "", [3493] = "", [3495] = "", [3505] = "", [3499] = "", [3506] = "" },
	[3501] = { [3494] = "", [3500] = "", [3495] = "", [3540] = "", [3507] = "", [3506] = "" },
	[3502] = { [3503] = "", [3508] = "", [3497] = "", [2168] = "", [3496] = "", [2171] = "", [3509] = "" },
	[3503] = { [3496] = "", [3508] = "", [3502] = "", [3497] = "", [3509] = "", [3510] = "", [3504] = "", [3498] = "" },
	[3504] = { [3503] = "", [3510] = "", [3509] = "", [3497] = "", [3511] = "", [3505] = "", [3499] = "", [3498] = "" },
	[3505] = { [3506] = "", [3512] = "", [3504] = "", [3500] = "", [3511] = "", [3510] = "", [3499] = "", [3498] = "" },
	[3506] = { [3512] = "", [3501] = "", [3500] = "", [3511] = "", [3505] = "", [3499] = "", [3507] = "" },
	[3507] = { [3595] = "Jump1", [3517] = "", [3501] = "", [3540] = "", [3512] = "", [3500] = "", [3506] = "" },
	[3508] = { [3513] = "", [3502] = "", [3604] = "", [2168] = "", [3514] = "", [3503] = "", [3509] = "" },
	[3509] = { [3503] = "", [3508] = "", [3502] = "", [3515] = "", [3514] = "", [3510] = "", [3513] = "", [3504] = "" },
	[3510] = { [3503] = "", [3516] = "", [3504] = "", [3514] = "", [3511] = "", [3505] = "", [3515] = "", [3509] = "" },
	[3511] = { [3517] = "", [3512] = "", [3504] = "", [3515] = "", [3516] = "", [3505] = "", [3510] = "", [3506] = "" },
	[3512] = { [3517] = "", [3507] = "", [3511] = "", [3505] = "", [3516] = "", [3506] = "" },
	[3513] = { [3514] = "", [3518] = "", [3604] = "", [3508] = "", [3519] = "", [2157] = "", [3509] = "" },
	[3514] = { [3513] = "", [3508] = "", [3519] = "", [3520] = "", [3518] = "", [3515] = "", [3510] = "", [3509] = "" },
	[3515] = { [3514] = "", [3521] = "", [3519] = "", [3520] = "", [3511] = "", [3516] = "", [3510] = "", [3509] = "" },
	[3516] = { [3517] = "", [3521] = "", [3520] = "", [3511] = "", [3510] = "", [3512] = "", [3515] = "" },
	[3517] = {
		[3525] = "",
		[3516] = "",
		[3512] = "",
		[3511] = "",
		[3507] = "",
		[3521] = "",
		[3586] = "Jump1",
		[3592] = "Jump1",
		[3529] = "",
	},
	[3518] = { [3514] = "", [3523] = "", [3522] = "", [3519] = "", [2158] = "", [3513] = "" },
	[3519] = {
		[3518] = "",
		[3515] = "",
		[3524] = "",
		[3513] = "",
		[3523] = "",
		[3522] = "",
		[3604] = "",
		[3514] = "",
		[3520] = "",
	},
	[3520] = { [3514] = "", [3525] = "", [3523] = "", [3519] = "", [3521] = "", [3515] = "", [3516] = "", [3524] = "" },
	[3521] = { [3517] = "", [3525] = "", [3520] = "", [3516] = "", [3515] = "", [3524] = "" },
	[3522] = { [2158] = "", [3518] = "", [3523] = "", [2154] = "", [3519] = "", [3527] = "", [3526] = "" },
	[3523] = { [3527] = "", [3518] = "", [3526] = "", [3522] = "", [3528] = "", [3519] = "", [3520] = "", [3524] = "" },
	[3524] = { [3525] = "", [3527] = "", [3523] = "", [3520] = "", [3521] = "", [3519] = "", [3528] = "", [3529] = "" },
	[3525] = { [3517] = "", [3520] = "", [3521] = "", [3528] = "", [3529] = "", [3524] = "" },
	[3526] = { [2158] = "", [3527] = "", [3522] = "", [3530] = "", [2154] = "", [3531] = "", [3523] = "" },
	[3527] = { [3532] = "", [3523] = "", [3526] = "", [3522] = "", [3528] = "", [3530] = "", [3531] = "", [3524] = "" },
	[3528] = { [3527] = "", [3523] = "", [3532] = "", [3525] = "", [3529] = "", [3531] = "", [3524] = "" },
	[3529] = { [3517] = "", [3525] = "", [3535] = "", [3528] = "", [3532] = "", [3572] = "Jump1", [3524] = "" },
	[3530] = { [3533] = "", [2150] = "", [3526] = "", [2158] = "", [3534] = "", [2154] = "", [3531] = "", [3527] = "" },
	[3531] = { [3533] = "", [3534] = "", [3530] = "", [3535] = "", [3528] = "", [3532] = "", [3527] = "", [3526] = "" },
	[3532] = { [3527] = "", [3535] = "", [3528] = "", [3534] = "", [3531] = "", [3529] = "" },
	[3533] = { [3537] = "", [2146] = "", [3530] = "", [2150] = "", [3534] = "", [3536] = "", [3531] = "", [2154] = "" },
	[3534] = { [3533] = "", [3530] = "", [3535] = "", [3537] = "", [3536] = "", [3531] = "", [3532] = "" },
	[3535] = { [3537] = "", [3532] = "", [3563] = "Jump1", [3534] = "", [3539] = "", [3531] = "", [3529] = "" },
	[3536] = { [3537] = "", [2146] = "", [3539] = "", [2154] = "", [3534] = "", [3538] = "", [2150] = "", [3533] = "" },
	[3537] = { [3533] = "", [3535] = "", [3534] = "", [3538] = "", [3539] = "", [3536] = "" },
	[3538] = { [3537] = "", [2146] = "", [3536] = "", [2150] = "", [3539] = "" },
	[3539] = { [3537] = "", [3538] = "", [3536] = "", [3535] = "" },
	[3540] = { [3489] = "", [3507] = "", [3495] = "", [3483] = "", [3501] = "" },
	[3541] = { [3542] = "", [1398] = "Jump1", [3554] = "", [3553] = "" },
	[3542] = { [1397] = "Jump1", [1398] = "Jump1", [3555] = "", [3554] = "", [3541] = "", [3543] = "", [3553] = "" },
	[3543] = { [3542] = "", [1397] = "Jump1", [3544] = "", [3556] = "", [3554] = "", [3555] = "" },
	[3544] = { [3557] = "", [3545] = "", [1397] = "Jump1", [1396] = "Jump1", [3556] = "", [3543] = "", [3555] = "" },
	[3545] = { [3557] = "", [1395] = "Jump1", [1396] = "Jump1", [3544] = "", [3556] = "", [3558] = "", [3546] = "" },
	[3546] = {
		[3557] = "",
		[3547] = "",
		[3545] = "",
		[1394] = "Jump1",
		[3558] = "",
		[1395] = "Jump1",
		[1396] = "Jump1",
		[3559] = "",
	},
	[3547] = {
		[1395] = "Jump1",
		[3546] = "",
		[3559] = "",
		[1393] = "Jump1",
		[3560] = "",
		[3558] = "",
		[1394] = "Jump1",
		[1396] = "Jump1",
		[3548] = "",
	},
	[3548] = {
		[1393] = "Jump1",
		[3547] = "",
		[1395] = "Jump1",
		[3560] = "",
		[3561] = "",
		[1394] = "Jump1",
		[3549] = "",
		[3559] = "",
	},
	[3549] = {
		[1394] = "Jump1",
		[1392] = "Jump1",
		[1393] = "Jump1",
		[3560] = "",
		[3561] = "",
		[3562] = "",
		[3550] = "",
		[3548] = "",
	},
	[3550] = {
		[3563] = "",
		[1392] = "Jump1",
		[1393] = "Jump1",
		[3551] = "",
		[3561] = "",
		[3562] = "",
		[3549] = "",
		[1391] = "Jump1",
	},
	[3551] = {
		[3563] = "",
		[3552] = "",
		[1393] = "Jump1",
		[1392] = "Jump1",
		[1391] = "Jump1",
		[3562] = "",
		[1390] = "Jump1",
		[3550] = "",
	},
	[3552] = { [3537] = "", [3551] = "", [3539] = "", [3534] = "", [3563] = "" },
	[3553] = { [3542] = "", [3541] = "", [3554] = "", [3564] = "" },
	[3554] = { [3542] = "", [3565] = "", [3564] = "", [3555] = "", [3541] = "", [3543] = "", [3553] = "" },
	[3555] = { [3542] = "", [3566] = "", [3564] = "", [3565] = "", [3544] = "", [3556] = "", [3543] = "", [3554] = "" },
	[3556] = { [3557] = "", [3545] = "", [3565] = "", [3544] = "", [3566] = "", [3543] = "", [3555] = "" },
	[3557] = { [3568] = "", [3566] = "", [3545] = "", [3544] = "", [3556] = "", [3558] = "", [3546] = "" },
	[3558] = { [3557] = "", [3547] = "", [3545] = "", [3569] = "", [3546] = "", [3568] = "", [3559] = "" },
	[3559] = { [3569] = "", [3547] = "", [3568] = "", [3560] = "", [3558] = "", [3546] = "", [3570] = "", [3548] = "" },
	[3560] = { [3571] = "", [3547] = "", [3569] = "", [3570] = "", [3561] = "", [3548] = "", [3549] = "", [3559] = "" },
	[3561] = { [3572] = "", [3570] = "", [3548] = "", [3560] = "", [3571] = "", [3562] = "", [3549] = "", [3550] = "" },
	[3562] = { [3563] = "", [3600] = "", [3571] = "", [3572] = "", [3551] = "", [3561] = "", [3549] = "", [3550] = "" },
	[3563] = { [3552] = "", [3535] = "", [3551] = "", [3562] = "", [3600] = "", [3550] = "" },
	[3564] = { [3565] = "", [3573] = "", [3555] = "", [3554] = "", [3553] = "" },
	[3565] = { [3574] = "", [3573] = "", [3564] = "", [3556] = "", [3566] = "", [3554] = "", [3555] = "" },
	[3566] = { [3557] = "", [3565] = "", [3574] = "", [3556] = "", [3573] = "", [3555] = "" },
	[3568] = { [3557] = "", [3577] = "", [3559] = "", [3576] = "", [3558] = "", [3569] = "" },
	[3569] = { [3578] = "", [3577] = "", [3568] = "", [3560] = "", [3558] = "", [3576] = "", [3570] = "", [3559] = "" },
	[3570] = { [3579] = "", [3577] = "", [3569] = "", [3560] = "", [3571] = "", [3561] = "", [3578] = "", [3559] = "" },
	[3571] = { [3579] = "", [3580] = "", [3578] = "", [3560] = "", [3561] = "", [3562] = "", [3570] = "", [3572] = "" },
	[3572] = { [3579] = "", [3562] = "", [3561] = "", [3571] = "", [3580] = "", [3600] = "", [3529] = "" },
	[3573] = { [3574] = "", [3565] = "", [3566] = "", [3581] = "", [3564] = "" },
	[3574] = { [3581] = "", [3565] = "", [3566] = "", [3573] = "" },
	[3576] = { [3583] = "", [3584] = "", [3568] = "", [3577] = "", [3569] = "" },
	[3577] = { [3583] = "", [3584] = "", [3568] = "", [3585] = "", [3570] = "", [3576] = "", [3578] = "", [3569] = "" },
	[3578] = { [3579] = "", [3584] = "", [3586] = "", [3585] = "", [3571] = "", [3577] = "", [3570] = "", [3569] = "" },
	[3579] = { [3572] = "", [3587] = "", [3586] = "", [3585] = "", [3571] = "", [3580] = "", [3578] = "", [3570] = "" },
	[3580] = { [3579] = "", [3587] = "", [3571] = "", [3600] = "", [3572] = "", [3586] = "" },
	[3581] = { [3574] = "", [3588] = "", [3573] = "" },
	[3583] = { [3590] = "", [3584] = "", [3589] = "", [3588] = "", [3576] = "", [3577] = "" },
	[3584] = { [3583] = "", [3590] = "", [3589] = "", [3585] = "", [3591] = "", [3576] = "", [3577] = "", [3578] = "" },
	[3585] = { [3579] = "", [3584] = "", [3592] = "", [3590] = "", [3586] = "", [3591] = "", [3578] = "", [3577] = "" },
	[3586] = { [3579] = "", [3587] = "", [3517] = "", [3585] = "", [3591] = "", [3580] = "", [3578] = "", [3592] = "" },
	[3587] = { [3579] = "", [3516] = "", [3520] = "", [3586] = "", [3580] = "", [3521] = "", [3524] = "" },
	[3588] = { [3583] = "", [3593] = "", [3581] = "", [3589] = "" },
	[3589] = { [3583] = "", [3590] = "", [3588] = "", [3594] = "", [3593] = "", [3584] = "" },
	[3590] = { [3583] = "", [3584] = "", [3595] = "", [3589] = "", [3591] = "", [3593] = "", [3594] = "", [3585] = "" },
	[3591] = { [3595] = "", [3584] = "", [3596] = "", [3585] = "", [3586] = "", [3594] = "", [3592] = "", [3590] = "" },
	[3592] = { [3595] = "", [3596] = "", [3585] = "", [3591] = "", [3517] = "", [3586] = "" },
	[3593] = { [3590] = "", [3589] = "", [3594] = "", [3597] = "", [3588] = "" },
	[3594] = { [3595] = "", [3593] = "", [3589] = "", [3591] = "", [3598] = "", [3597] = "", [3590] = "" },
	[3595] = { [3596] = "", [3507] = "", [3598] = "", [3594] = "", [3591] = "", [3592] = "", [3590] = "" },
	[3596] = { [3595] = "", [3501] = "", [3511] = "", [3500] = "", [3591] = "", [3516] = "", [3592] = "", [3506] = "" },
	[3597] = { [3594] = "", [3593] = "", [3599] = "", [3598] = "" },
	[3598] = { [3594] = "", [3599] = "", [3595] = "", [3597] = "" },
	[3599] = { [3597] = "", [3489] = "", [3488] = "", [3598] = "", [3500] = "", [3483] = "", [3494] = "", [3506] = "" },
	[3600] = {
		[3527] = "",
		[3535] = "",
		[3528] = "",
		[3572] = "",
		[3524] = "",
		[3563] = "",
		[3523] = "",
		[3532] = "",
		[3537] = "",
		[3534] = "",
		[3562] = "",
		[3531] = "",
		[3580] = "",
	},
	[3601] = { [868] = "", [865] = "", [867] = "", [3603] = "", [3602] = "", [866] = "" },
	[3602] = { [868] = "", [3601] = "", [867] = "", [3603] = "", [866] = "" },
	[3603] = { [3602] = "", [3601] = "" },
	[3604] = {
		[3470] = "",
		[3508] = "Jump1",
		[3471] = "",
		[3605] = "",
		[2168] = "",
		[3519] = "Jump1",
		[3513] = "Jump1",
		[2169] = "",
	},
	[3605] = { [3470] = "", [3471] = "", [3604] = "", [2168] = "", [3622] = "Jump1", [2169] = "" },
	[3606] = {
		[1439] = "",
		[1453] = "",
		[1445] = "",
		[1462] = "",
		[1438] = "",
		[1461] = "",
		[1437] = "",
		[1464] = "",
		[1463] = "",
		[1456] = "",
		[1448] = "",
	},
	[3607] = { [3608] = "", [1323] = "" },
	[3608] = { [1323] = "", [3609] = "", [3607] = "", [1334] = "" },
	[3609] = { [3608] = "", [1334] = "", [3610] = "", [1323] = "" },
	[3610] = { [1345] = "", [3609] = "", [1334] = "", [3611] = "" },
	[3611] = { [3612] = "", [1345] = "", [1334] = "", [3610] = "", [1356] = "" },
	[3612] = { [3613] = "", [1345] = "", [1356] = "", [1367] = "", [3611] = "" },
	[3613] = { [3612] = "", [1367] = "", [1356] = "", [3614] = "" },
	[3614] = { [3613] = "", [1356] = "", [1378] = "", [3615] = "", [1367] = "" },
	[3615] = { [1367] = "", [1389] = "", [1378] = "", [3614] = "", [3616] = "" },
	[3616] = { [3615] = "", [1389] = "", [1378] = "", [3617] = "" },
	[3617] = { [3616] = "", [1389] = "", [1378] = "", [3618] = "", [1400] = "" },
	[3618] = { [1400] = "", [1389] = "", [3617] = "" },
	[3619] = { [2845] = "", [2802] = "", [2796] = "", [2797] = "", [2798] = "" },
	[3620] = {
		[3621] = "",
		[2176] = "",
		[2061] = "",
		[2173] = "",
		[2073] = "",
		[2065] = "",
		[806] = "",
		[2069] = "",
		[2843] = "",
		[813] = "",
	},
	[3621] = { [2840] = "", [820] = "", [813] = "", [2070] = "", [806] = "", [3620] = "", [2843] = "", [2066] = "" },
	[3622] = { [3626] = "", [3627] = "", [2168] = "", [3623] = "", [3605] = "", [3625] = "" },
	[3623] = {
		[3624] = "",
		[2168] = "",
		[3622] = "",
		[2170] = "",
		[3627] = "",
		[3626] = "",
		[3625] = "",
		[2171] = "",
		[2173] = "",
	},
	[3624] = { [3625] = "", [2176] = "", [3627] = "", [2173] = "", [3623] = "", [3620] = "", [2170] = "" },
	[3625] = { [3626] = "", [2069] = "", [3624] = "", [2065] = "", [2061] = "", [3623] = "", [3622] = "", [2057] = "" },
	[3626] = { [2061] = "", [2065] = "", [3627] = "", [2062] = "", [3622] = "", [3623] = "", [3625] = "" },
	[3627] = { [3628] = "", [3624] = "", [3626] = "", [3622] = "", [3623] = "" },
	[3628] = { [2100] = "", [2056] = "", [3629] = "", [3627] = "Jump1" },
	[3629] = { [3630] = "", [3628] = "" },
	[3630] = { [2052] = "", [3629] = "", [3631] = "Jump1", [2051] = "", [2055] = "" },
	[3631] = {
		[2097] = "",
		[2052] = "",
		[2096] = "",
		[3632] = "Jump1",
		[3468] = "",
		[3630] = "",
		[2051] = "",
		[3633] = "",
	},
	[3632] = { [3634] = "", [1987] = "", [2096] = "", [2100] = "", [2047] = "", [2097] = "", [2103] = "", [3631] = "" },
	[3633] = { [3631] = "", [1987] = "", [3634] = "" },
	[3634] = { [1950] = "", [1946] = "", [1955] = "", [1954] = "", [3633] = "" },
	[3635] = { [2052] = "Jump1" },
	[3636] = { [3631] = "", [3632] = "" },
	[3637] = {
		[2489] = "",
		[3663] = "",
		[3641] = "",
		[3639] = "",
		[3642] = "",
		[2488] = "",
		[3643] = "",
		[3638] = "",
		[2487] = "",
	},
	[3638] = { [3641] = "", [3640] = "", [3637] = "" },
	[3639] = { [2489] = "", [3663] = "", [3637] = "", [2490] = "", [2488] = "", [3643] = "", [3642] = "", [2491] = "" },
	[3640] = {
		[678] = "",
		[698] = "",
		[3641] = "",
		[2489] = "",
		[668] = "",
		[2488] = "",
		[688] = "",
		[3638] = "",
		[708] = "",
	},
	[3641] = {
		[678] = "",
		[3640] = "",
		[688] = "",
		[648] = "",
		[2386] = "",
		[2489] = "",
		[658] = "",
		[668] = "",
		[3638] = "",
		[3637] = "",
		[2488] = "",
		[2487] = "",
	},
	[3642] = { [3663] = "", [3644] = "", [3637] = "", [3645] = "", [3639] = "", [3643] = "", [3647] = "", [3646] = "" },
	[3643] = { [3663] = "", [3644] = "", [3637] = "", [3645] = "", [3639] = "", [3647] = "", [3646] = "", [3642] = "" },
	[3644] = { [3646] = "", [3645] = "", [3647] = "", [3643] = "", [3642] = "" },
	[3645] = { [3644] = "", [3646] = "", [3647] = "", [3643] = "", [3642] = "" },
	[3646] = { [3644] = "", [3645] = "", [3647] = "", [3643] = "", [3649] = "Jump1", [3642] = "" },
	[3647] = { [3644] = "", [3646] = "", [3645] = "", [3648] = "Jump1", [3643] = "", [3642] = "" },
	[3648] = { [3647] = "", [3649] = "", [3651] = "", [3650] = "" },
	[3649] = { [3648] = "", [3651] = "", [3646] = "", [3650] = "" },
	[3650] = { [3648] = "", [3649] = "", [3652] = "Jump1", [3651] = "" },
	[3651] = { [3648] = "", [3649] = "", [3653] = "Jump1", [3650] = "" },
	[3652] = { [3654] = "", [3653] = "", [3655] = "", [3650] = "" },
	[3653] = { [3651] = "", [3652] = "", [3655] = "", [3654] = "" },
	[3654] = { [3652] = "", [3653] = "", [3655] = "", [3657] = "Jump1" },
	[3655] = { [3656] = "Jump1", [3653] = "", [3652] = "", [3654] = "" },
	[3656] = { [3659] = "", [3658] = "", [3655] = "", [3657] = "" },
	[3657] = { [3656] = "", [3658] = "", [3659] = "", [3654] = "" },
	[3658] = { [3656] = "", [3660] = "Jump1", [3659] = "", [3657] = "" },
	[3659] = { [3656] = "", [3658] = "", [3661] = "Jump1", [3657] = "" },
	[3660] = { [3658] = "", [3661] = "", [3662] = "" },
	[3661] = { [3659] = "", [3662] = "", [3660] = "" },
	[3662] = { [3663] = "", [3661] = "", [3660] = "" },
	[3663] = { [3637] = "", [3639] = "", [3643] = "", [2488] = "", [3642] = "" },
	[3664] = { [3665] = "" },
	[3665] = { [3664] = "", [3666] = "", [3671] = "" },
	[3666] = { [3668] = "", [3665] = "", [3671] = "", [3667] = "" },
	[3667] = { [3668] = "", [3666] = "", [3671] = "" },
	[3668] = { [3671] = "", [3666] = "", [3669] = "", [3667] = "" },
	[3669] = { [3668] = "", [3670] = "", [3671] = "" },
	[3670] = { [3669] = "" },
	[3671] = {
		[3668] = "",
		[3666] = "",
		[3673] = "",
		[3675] = "",
		[3672] = "Jump1",
		[3665] = "",
		[3669] = "",
		[3667] = "",
	},
	[3672] = { [3671] = "", [3674] = "", [3679] = "", [3676] = "" },
	[3673] = { [3671] = "", [3674] = "Jump1", [3678] = "" },
	[3674] = { [3673] = "", [3672] = "", [3679] = "" },
	[3675] = { [3671] = "", [3676] = "Jump1", [3677] = "" },
	[3676] = { [3679] = "", [3672] = "", [3675] = "" },
	[3677] = { [3679] = "", [3675] = "" },
	[3678] = { [3679] = "", [3673] = "" },
	[3679] = { [3678] = "", [3677] = "", [3676] = "", [3672] = "", [3674] = "" },
}
end a.ah=function()local c=a.cache.ah if not c then c={c=b()}a.cache.ah=c end return c.c end end do local function b()
return {
	Requires35Bees = {
		{ From = 2048, To = 2105 },
		{ From = 2054, To = 2050 },
		{ From = 2053, To = 2050 },
		{ From = 2049, To = 2106 },
		{ From = 2049, To = 2050 },
		{ From = 2049, To = 2105 },
		{ From = 2059, To = 3468 },
	},
}
end a.ai=function()local c=a.cache.ai if not c then c={c=b()}a.cache.ai=c end return c.c end end do local function b()
return {
	DecorationsDestroyed = { 3263, 3264, 3265 },
}
end a.aj=function()local c=a.cache.aj if not c then c={c=b()}a.cache.aj=c end return c.c end end do local function b()
return {
	[2799] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[2800] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[2726] = { [1916] = "RedPortal" },
	[2801] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[2798] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[3075] = { [2252] = "YellowCannon" },
	[2861] = { [1782] = "Slingshot" },
	[3288] = { [714] = "BlueCannon" },
	[2725] = { [382] = "BluePortal" },
}
end a.ak=function()local c=a.cache.ak if not c then c={c=b()}a.cache.ak=c end return c.c end end do local function b()a.a()

const d = a.f()
const e = a.h().State

const f = a.U()
const g = a.V()
const h = a.Y()
const i = a.ag()

const j = a.Z()
const k = j.HorizontalDistanceSquared
const l = j.Stopped
const m = j.InAir
const n = j.Jump
const o = j.WalkTo

const p = a.b()
const q = p.WaitWhile
const r = p.LocalPlayer











const s= a.X()
const t = (a.ah() )
const u = (a.ai() )
const v = (a.aj() )
const w = (a.ak() )

local x = false

const function y(z, A)
	for B, C in z do
		const D = t[B]

		for E, F in C do
			D[E] = if A then F else nil
		end
	end
end

const function z(
	A,
	B,
	C,
	D,
	E
)	
if not E then
		const F = C == true
		if x ~= F then
			x = F
			y(w, F)
		end
	end

	const F = D or s
	const G = E or t
	const H = if not E then g(u, v) else nil

	
	const I, J = h(A, B, F, H and H.Nodes)
	if not I or not J then return nil end
	

	const K = if C and not E then w else nil
	return f(F, G, I, J, A, B, K, H)
end

const function A(B, C, D)	
const E = d.Character
	const F = d.Humanoid
	const G = d.Root

	
	j.WaitUntilLanded(E, F)
	if l(F) then return false end
	

	const H = D or z(G.Position, B, e.cannon)
	if not H then
		const I = d.Notify		
I("No path found", C or "<no name>", { Type = "error" })

		if k(G.Position, r.SpawnPos.Value.Position) > 81 then
			F.Health = 0
			r.CharacterAdded:Wait()
		end

		task.wait(1)
		return false
	end

	const I = nil
	


const J = if I then I.Draw(G.Position, H) else nil
	local K = true

	for L, M in H do
		if l(F) then
			K = false
			break
		end

		const N = M.Label
		const O = N == "Jump" or N == "Jump1"

		if N ~= "" and not O then
			if i(N, M.Position) == false then
				K = false
				break
			end
		else
			const P = M.Position
			const Q = G.Position.Y

			if O then
				if N == "Jump1" and F.WalkSpeed > 55 then
					task.wait(0.1)
				end

				local R
				
q(function()
					R = k(G.Position, P)
					return R > 16 and not l(F) and m(E, F)
				end, 4)

				if l(F) then
					K = false
					break
				end

				if R > 16 or math.abs(Q - P.Y) > 2 then
					n()
				end
			end

			const R = H[L + 1]
			if not o(F, G, P, 4, false, R and R.Position, Q) then
				K = false
				break
			end
		end
	end

	if I then
		I.Clear(J)
	end
	return K
end

return {
	GetPath = z,
	Pathfind = A,
}
end a.al=function()local c=a.cache.al if not c then c={c=b()}a.cache.al=c end return c.c end end do local function b()a.a()

const d = a.v().Items

const e = a.f()
const f = e.Context

const g = a.b()
const h = g.RunService
const i = g.LocalPlayer
const j = g.WaitWhile

const k = a.d()
const l = a.T()

const m = a.al().Pathfind
const n = a.Z()
const o = n.Stopped

const p = a.y()
const q = p.DoDialog
const r = p.Dialog

const s = 500
const t = Vector3.new(-2, 0, 8)

const u = RaycastParams.new()
u.FilterDescendantsInstances = { workspace.Cave }
u.FilterType = Enum.RaycastFilterType.Include

local v
local w





const function x(y, z, A, B)	
if z == "Glue Dispenser" or z == "Gummy Mask" or z == "Gummyballer" then
		return w(y)
	end

	if not B and (e.Root.Position - y).Magnitude > 9 and not v() then
		return false
	end

	const C = e.Root
	if (C.Position - y).Magnitude > 9 then
		if not m(y, z, A) then
			return false
		end

		j(function()
			return C.AssemblyLinearVelocity.Magnitude > 0.1
		end, 2)

		if (C.Position - y).Magnitude > 9 then
			return false
		end
	end
	return true
end


w = function(y)	
const z = e.Character
	const A = e.Humanoid
	const B = e.Root

	if (B.Position - y).Magnitude > s then
		const C = workspace.Toys:FindFirstChild"Gummy Bee Claimer"		
const D = if C then C:FindFirstChild"Platform"else nil

		if
			not D
			or not D:IsA"BasePart"			
or not x(D.Position + t, "Gummy Bee Claimer", nil, true)
		then
			return false
		end

		const E = workspace:GetServerTimeNow()
		const F = k.Cache().PlayerActiveTimes.Gumdrops
		local G = if type(F) == "number" then math.clamp(2 - (E - F), 0, 2) else 0

		while G > 0 and not o(A) do
			G -= h.Heartbeat:Wait()
		end

		if not n.WaitUntilLanded(z, A) then
			return false
		end

		n.Jump()
		const H = os.clock() + 4

		while not d.GummyBee and os.clock() < H and h.Heartbeat:Wait() do
			if o(A) then
				return false
			end
		end

		k.Event.PlayerActivesCommand{
			Name = "Gumdrops",
		}
		
if
			not j(function()
				return not o(A) and (B.Position - y).Magnitude > s
			end, 4) or o(A)
		then
			return false
		end

		if not n.WaitUntilLanded(z, A) then
			return false
		end
	end

	return n.WalkTo(A, B, y, 8, true)
end

v = function()	
if (e.Root.Position - l.GummyBearShop).Magnitude >= s then
		return true
	end

	if table.find(k.Cache().Accessories, "Gummy Mask") then
		const y = workspace.NPCs["Gummy Bear"]
		if not x(y.Platform.Position, "Gummy Bear", nil, true) then
			return false
		end

		
		k.Button("NPCs", nil, i, y)
		const z = j(function() return not r.Visible end, 4)
		

		if not z then
			return false
		end

		const A = e.Root
		const B = q()

		if not B then
			return false
		end

		if
			not j(function()
				return (A.Position - y.Platform.Position).Magnitude < s
			end, 4)
		then
			return false
		end
	else
		e.Humanoid.Health = 0
		i.CharacterAdded:Wait()
		task.wait(1)
	end

	return not f.Cancelled
end

const y = {
	"Cloud Boost",
	"Cloud Boost+",
}

const function z(
	A,
	B,
	C,
	D,
	E,
	F,
	G,
	H
)	
const I = e.Root
	const J = e.Humanoid

	const K = B * B
	const L = os.clock()

	local M, N = I.Position	
local O = 0

	while true do
		if f.Cancelled or f.Cancelled2 or C and D and not C[D] then
			return false
		end

		const P = I.Position
		const Q = if G then A.Position else A

		const R = Q.X - P.X
		const S = Q.Z - P.Z
		const T = R * R + S * S

		if T < K then
			if H then
				const U = os.time()
				for V, W in y do
					const X = k.GetBuffInfo(W)
					if X and U - X < 1 then
						H = nil
						break
					end
				end

				if not (N and T > 9) then
					N = nil
					h.Heartbeat:Wait()
					continue
				end
			else
				if F and D then
					d.PreciseCollected[D] = true
				elseif E and C and D then
					C[D] = nil
				end

				return true
			end
		end

		N = true
		J:Move(Vector3.new(R, 0, S).Unit, false)
		const U = h.PreRender:Wait()

		if os.clock() - L > 0.2 and (I.Position - M).Magnitude < 0.1 then
			O += U
			if O > 0.1 then
				return false
			end
		else
			M = I.Position
			O = 0
		end
	end
end

return {
	Move = x,
	GummyLeave = v,
	FarmParticle = z,
}
end a.am=function()local c=a.cache.am if not c then c={c=b()}a.cache.am=c end return c.c end end do local function b()a.a()
local _=a.h()
.State

const e = a.f()
const f = e.Context

const g = a.d()
const h = a.T()
const i = a.am().Move

const j = {
	["Gummy Mask"] = h.GummyBearShop,
Gummyballer=h.GummyBearShop,
	["Bubble Mask"] = h.BlueHQ,
	["Tide Popper"] = h.BlueHQ,
	["Fire Mask"] = h.RedHQ,
	["Dark Scythe"] = h.RedHQ,
	["Diamond Mask"] = h.DiamondMaskShop,
	["Demon Mask"] = h.LavaShop,
	["Honey Mask"] = h.MasterRoomShop,
	["Petal Wand"] = h["Petal Shop"],
}

local k

const function l(m, n)	
if k then
		if os.clock() < k then
			return true
		end

		k = nil
	end

	const o = j[m]
	local p

	if not o then
		return true
	end

	const q = g.Cache()
	const r = string.find(m, "Mask") ~= nil
	const s = if r then q.Accessories else q.Collectors

	for t, u in s do
		if u == m then
			p = true
			break
		end
	end

	if not p then
		return true
	end

	if not n then
		const t = e.Console		
t.Status(nil, "Equiping", m)
	end

	for t = 1, 4 do
		if i(j[m], m) then
			task.wait(0.25)
			break
		end

		if f.Cancelled or f.Cancelled2 then
			return false
		end

		if t == 4 then
			k = os.clock() + 60
			return true
		end
	end

	const t= {
		Type = m,
		Category = if r then "Accessory" else "Collector",
	}

	if g.Event.ItemPackageEvent("Equip", t) then
		task.wait(0.25)
		return true
	else
		const u = e.Console		
u.Error("Failed to equip", m)

		k = os.clock() + 60
		return true
	end
end









return {
	Equip = l,
	
}
end a.an=function()local c=a.cache.an if not c then c={c=b()}a.cache.an=c end return c.c end end do local function b()




local c = a.b()
local d = a.d()
local e = a.f()
local f = a.h()
local g = a.an()

local h = c.RunService

local i = {
	"BeesBuzz123",
	"38217",
	"BopMaster",
	"Connoisseur",
	"Crawlers",
	"Nectar",
	"Roof",
	"Wax",
}



local j = {
	
	"Scissors",
	"Port-O-Hive",
	"Yellow Belt",
	"Yellow Boots",
	"Beekeeper's Mask",
	"Propeller Hat",
	"Bubble Wand",
	
	"Parachute",
	"Elite Guard",
	"Porcelain Dipper",
	"Bubble Mask",
	"Cobalt Guard",
	"Crimson Guard",
	
	"Diamond Mask",
	"Petal Belt",
	"Petal Wand",
	"Coconut Canister",
	"Coconut Clogs",
	"Gummy Mask",
	
	"Supreme Saturator",
	
	"Tide Popper",
	"Hydroponic Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"The Planter Of Plenty",
	"Coconut Belt",
}

local k = {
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

local l = {
	["Brown Bear"] = true,
	["Polar Bear"] = true,
	["Black Bear"] = true,
	["Bucko Bee"] = true,
	["Riley Bee"] = true,
	["Honey Bee"] = true,
}

local m = {
	"Star Egg",
	"Diamond Egg",
	"Star Jelly",
	"Gumdrop",
	"Stinger",
	"Glitter",
	"Moon Charm",
}

local n = { "Comforting", "Motivating" }


local o = {
	{ Bees = 35, Field = "Coconut Field" },
	{ Bees = 25, Field = "Mountain Top Field" },
	{ Bees = 15, Field = "Pine Tree Forest" },
	{ Bees = 5, Field = "Bamboo Field" },
	{ Bees = 0, Field = "Blue Flower Field" },
}

local p = {
	"Stage 1: Starter (0-25 bees)",
	"Stage 2: Mid Early (25-40 bees)",
	"Stage 3: Pre-SSA (40-45 bees)",
	"Stage 4: Early Blue (45-50 bees, lvl 15)",
	"Stage 5: Endgame Blue (lvl 15-20)",
}

local q = 0
local r = 0
local s = 0
local t= {}
local u= {}
local v = 1

local w
local x
local y

local function z(A, ...)	
local B, C = pcall(function(...)		
return (d.Event )[A](...)
	end, ...)

	if not B then
		return nil
	end
	return C
end

local function A()	
local B, C = pcall(function()
		local B = d.Cache()
		return d.StatTools.CountBees(B)
	end)

	if B and type(C) == "number" then
		return C
	end
	return e.Bees or 0
end

local function B(C)	
if C >= 45 then
		return if C >= 50 then 5 else 4
	elseif C >= 40 then
		return 3
	elseif C >= 25 then
		return 2
	end
	return 1
end

local function C(D, E)	
if type(D) ~= "table" then
		return false
	end
	for F, G in D do
		if G == E then
			return true
		end
	end
	return false
end

local function D(E, F)	
if C(E.Accessories, F) or C(E.Collectors, F) then
		return true
	end
	
	local G = e.Character
	if G and G:FindFirstChild(F) then
		return true
	end
	return false
end

local function E()	
local F = d.Cache()
	local G = A()
	local H = B(G)
	return {
		Bees = G,
		Stage = H,
		StageLabel = p[H],
		NextGear = w(F),
		Field = x(G),
		ActiveQuests = (F and F.Quests and F.Quests.Active) or {},
		CompletedQuests = (F and F.Quests and F.Quests.Completed) or {},
		Protected = m,
		PromoRedeemed = y(),
	}
end

w = function(F)	
if type(F) ~= "table" then
		return nil
	end
	for G, H in j do
		if not D(F, H) then
			return H
		end
	end
	return nil
end

x = function(F)	
local G = F or A()
	for H, I in o do
		if G >= I.Bees then
			return I.Field
		end
	end
	return "Blue Flower Field"
end

y = function()	
local F = 0
	for G, H in i do
		if t[H] then
			F += 1
		end
	end
	return F
end

local function F()
	local G = f.Values
	if G.az_promo ~= true then
		return
	end

	local H = os.clock()
	if H - r < 2 then
		return
	end

	for I, J in i do
		if not t[J] then
			r = H
			t[J] = true
			z("PromoCodeEvent", J)
			local K = e.Console
			if K then
				K.Log("Promo code submitted:", J)
			end
			return
		end
	end
end

local function G()
	local H = f.Values
	if H.az_gear ~= true then
		return
	end

	local I = os.clock()
	if I - q < 4 then
		return
	end

	local J = d.Cache()
	local K = w(J)
	if not K then
		return
	end

	local L = u[K]
	if L and I - L < 300 then
		return
	end

	q = I
	local M = z("PlayerPurchase", K)
	if M == false then
		u[K] = I
		return
	end

	
	
	task.delay(1.5, function()
		local N = d.Cache()
		if D(N, K) then
			u[K] = nil
			pcall(function()
				g.Equip(K, true)
			end)
			local O = e.Console
			if O then
				O.Log("Gear owned:", K)
			end
		else
			u[K] = os.clock()
		end
	end)
end




local function H()
	local I = f.Values
	if I.az_bee_level ~= true then
		return
	end

	local J = os.clock()
	if J - s < 3 then
		return
	end
	s = J

	local K = c.LocalPlayer:FindFirstChild"PlayerGui"	
if not K then
		return
	end

	local function L(M)		
if string.find(M, "Star", 1, true) or string.find(M, "Gumdrop", 1, true) then
			return false
		end
		if string.find(M, "Level Up", 1, true) then
			return true
		end
		return string.find(M, "Treat", 1, true) ~= nil
	end

	local function M(N)
		for O, P in N:GetDescendants() do
			if not P:IsA"TextButton"or not P.Visible then
				continue
			end
			local Q = P.Text
			if type(Q) == "string" and L(Q) then
				local R = getconnections(P.MouseButton1Click)
				for S, T in R do
					if T.Function then
						pcall(function()
							d.SecureCall(T.Function, N)
						end)
					end
				end
				return true
			end
		end
		return false
	end

	pcall(function()
		for N, O in { "BeeMenu", "HiveMenu" } do
			local P = K:FindFirstChild(O, true)
			if P and M(P) then
				return
			end
		end
	end)
end

local function I()
	local J = f.Values
	if J.az_enabled ~= true then
		return
	end

	local K = A()
	local L = B(K)
	if L ~= v then
		v = L
		local M = e.Console
		if M then
			M.Log(p[L])
		end
		local N = e.Notify
		if N then
			N("Kaitun A-Z", p[L], { Type = "success" })
		end
	end

	F()
	G()
	H()
end

task.spawn(function()
	local J = 1
	while true do
		h.Heartbeat:Wait()
		J += 1
		if J >= 30 then
			J = 0
			I()
		end
	end
end)

return {
	PromoCodes = i,
	GearOrder = j,
	QuestNpcPriority = k,
	RepeatableNpcs = l,
	ProtectedResources = m,
	NectarPriority = n,
	StageLabels = p,
	GetBeeCount = A,
	GetStage = B,
	GetRecommendedField = x,
	FindNextGear = w,
	GetStatus = E,
	RedeemPromos = F,
	PurchaseNextGear = G,
	Tick = I,
}
end a.ao=function()local c=a.cache.ao if not c then c={c=b()}a.cache.ao=c end return c.c end end do local function b()




local c = a.b()
local d = a.f()
local e = a.h()

local f = c.RunService

local g = 90
local h = 9
local i = 14

local j = false
local k = false
local l= {}
local m

local function n()
	for o, p in l do
		if o.Parent then
			o.CanCollide = p
		end
	end
	table.clear(l)
end

local function o(p)
	for q, r in p:GetDescendants() do
		if r:IsA"BasePart"and not l[r] then
			l[r] = r.CanCollide
			r.CanCollide = false
		end
	end
end

local function p()
	if m then
		m:Destroy()
		m = nil
	end
end

local function q(r)
	p()
	local s = Instance.new"BodyVelocity"	
s.Name = "KaitunFlightVelocity"
	s.Velocity = Vector3.zero
	s.MaxForce = Vector3.new(1e6, 1e6, 1e6)
	s.Parent = r
	m = s
end

local function r(s)
	if s == k then
		return
	end

	local t = d.Character
	if s then
		k = true
		o(t)
	else
		k = false
		n()
	end
end

local function s(t)
	if t == j then
		return
	end

	local u = d.Humanoid
	local v = d.Root
	if not u or not v or u.Health <= 0 then
		return
	end

	j = t
	if t then
		if e.Values.az_noclip ~= false then
			r(true)
		end
		u.PlatformStand = true
		pcall(q, v)
	else
		p()
		u.PlatformStand = false
		v.AssemblyLinearVelocity = Vector3.zero
		if e.Values.az_flight_always ~= true then
			r(false)
		end
	end
end

local function t(u, v, w)	
local x = e.Values
	local y = x.az_flight == true and x.az_enabled == true

	if not y then
		return false
	end

	local z = d.Root
	local A = d.Humanoid
	local B = w or h
	local C = os.clock() + (v or i)

	if (z.Position - u).Magnitude <= B then
		return true
	end

	s(true)
	local D = j

	while os.clock() < C and j do
		f.Heartbeat:Wait()

		if A.Health <= 0 or e.Values.az_enabled ~= true then
			break
		end

		local E = u - z.Position
		if E.Magnitude <= B then
			z.AssemblyLinearVelocity = Vector3.zero
			local F = m
			if F then
				F.Velocity = Vector3.zero
			end
			break
		end

		local F = Vector3.new(E.X, 0, E.Z)
		local G = if F.Magnitude > 1 then F.Unit * g else Vector3.new(0, 0, 0)
		G = Vector3.new(G.X, math.clamp(E.Y * 2.5, -g, g), G.Z)

		z.AssemblyLinearVelocity = G
		local H = m
		if H then
			H.Velocity = G
		end

		if F.Magnitude > 1 then
			z.CFrame = CFrame.lookAt(z.Position, z.Position + F)
		end
	end

	local E = (z.Position - u).Magnitude <= B
	if e.Values.az_flight_always ~= true and D then
		s(false)
	end

	return E
end

local function u()
	s(false)
	r(false)
end

c.LocalPlayer.CharacterAdded:Connect(function()
	l = {}
	m = nil
	j = false
	k = false
end)

return {
	FlyTo = t,
	SetFlight = s,
	SetNoclip = r,
	Stop = u,
	IsFlying = function()		
return j
	end,
	IsNoclipping = function()		
return k
	end,
}
end a.ap=function()local c=a.cache.ap if not c then c={c=b()}a.cache.ap=c end return c.c end end do local function b()



local c = a.b()
local d = a.f()
local e = a.h()
local f = a.d()
local g = a.w()
local h = a.i()
local i = a.y()
local j = a.ao()
local k = a.ap()

local l = c.LocalPlayer
local m = c.RunService
local n = i.Dialog
local o = i.DoDialog

local p = false
local q = 0
local r
local s= {}

local function t(u)
	table.insert(s, 1, u)
	while #s > 8 do
		table.remove(s)
	end
	local v = d.Console
	if v then
		v.Log(u)
	end
end

local function u(v)	
local w = f.Cache()
	if not w or not w.Quests then
		return false
	end
	for x, y in w.Quests.Active do
		if y.Name == v then
			local z = f.QuestData[v]
			if not z then
				return false
			end
			local A, B = pcall(function()
				return f.QuestProgress(z.Tasks, w, y.StartValues, v)
			end)
			if not A or type(B) ~= "table" then
				return false
			end
			for C, D in B do
				if type(D) == "table" and (D[1] or 0) < 1 then
					return false
				end
			end
			return true
		end
	end
	return false
end

local function v(w)	
local x = f.Cache()
	if not x or not x.Quests then
		return false
	end
	for y, z in x.Quests.Active do
		if z.Name == w then
			return true
		end
	end
	return false
end

local function w(x)	
local y = f.Cache()
	if not y or not y.Quests or type(y.Quests.Completed) ~= "table" then
		return false
	end
	return table.find(y.Quests.Completed, x) ~= nil
end

local function x(y)	
local z = f.Cache()
	if type(z) ~= "table" then
		return nil, nil
	end

	
	for A, B in z.Quests.Active do
		local C = f.QuestData[B.Name]
		if C and C.NPC == y and u(B.Name) then
			return "turnin", B.Name
		end
	end

	
	local A = e.Values
	for B, C in f.QuestData do
		if
			C.NPC == y
			and not C.Hidden
			and (A.az_xmas == true or C.Theme ~= "Xmas")
			and not v(B)
			and (C.Repeatable or not w(B))
		then
			local D, E = pcall(function()
				if type(C.Requirements) == "table" and #C.Requirements > 0 then
					return f.StatTools.CheckReqs(z, C.Requirements )
				end
				return true
			end)
			if D and E then
				return "accept", B
			end
		end
	end

	return nil, nil
end

local function y()	
local z = e.Values
	local A= if type(z.az_npc_priority) == "table"
		then (z.az_npc_priority )
		else j.QuestNpcPriority

	for B, C in A do
		local D, E = x(C)
		if D then
			return C, E, D
		end
	end

	
	if z.az_polar == true then
		for B, C in f.Cache().Quests.Active do
			local D = f.QuestData[C.Name]
			if D and D.NPC == "Polar Bear" and u(C.Name) then
				return "Polar Bear", C.Name, "turnin"
			end
		end
	end

	return nil, nil, nil
end

local function z(A)	
local B = workspace:FindFirstChild"NPCs"	
local C = if B then B:FindFirstChild(A) else nil
	if not C then
		local D = (f.NPCData )[A]
		if D then
			C = D.Model
		end
	end
	return C
end

local function A(B)	
if B:IsA"Model"then
		local C, D = pcall(function()
			return B:GetPivot().Position
		end)
		if C and typeof(D) == "Vector3" then
			return D + Vector3.new(0, 4, 0)
		end
		if B.PrimaryPart then
			return B.PrimaryPart.Position + Vector3.new(0, 4, 0)
		end
	elseif B:IsA"BasePart"then
		return B.Position + Vector3.new(0, 4, 0)
	end
	return nil
end

local function B(C)	
local D = z(C)
	if not D then
		return false
	end

	local E = A(D)
	if not E then
		return false
	end

	local F = k.FlyTo(E)
	if not F then
		local G, H = pcall(function()
			return a.am().Move(E, C)
		end)
		if not G or H ~= true then
			return false
		end
	end

	if n.Visible then
		return false
	end

	local G = pcall(function()
		f.Button("NPCs", nil, l, D)
	end)
	if not G then
		return false
	end

	local H = os.clock() + 3
	while not n.Visible and os.clock() < H do
		m.Heartbeat:Wait()
	end

	if not n.Visible then
		return false
	end

	local I = o()
	if not I then
		return false
	end

	
	task.wait(0.4)
	return true
end

local function C(D, E, F)
	if p then
		return
	end
	p = true
	local G = e.State.autofarm
	e.State.autofarm = false

	local H = d.Console
	if H then
		H.Status(nil, if F == "turnin" then `Turning in {E}` else `Getting quest from {D}`)
	end

	local I, J = pcall(function()
		return B(D)
	end)
	local K = I and J == true

	if K then
		t(`{if F == "turnin" then "Turned in" else "Accepted"} {E or D} ({D})`)
	else
		t(`Could not reach {D}: {tostring(if I then "dialog failed" else J)}`)
	end

	k.Stop()
	e.State.autofarm = G
	p = false
end

local function D()	
local E = e.Values
	if E.az_quest_field ~= true then
		return nil
	end

	g.Refresh()
	local F = g.State.List
	local G	
for H, I in F do
		if I.Field and h.FieldNames[I.Field] then
			G = I.Field
			break
		end
	end

	if G and G ~= r then
		r = G
		t(`Quest field -> {G}`)
	end

	return G
end

local function E()
	local F = e.Values
	if F.az_enabled ~= true then
		return
	end

	
	if F.az_field_auto == true then
		local G = D()
		e.State.field = if G then G else j.GetRecommendedField()
	end

	if F.az_quests ~= true or F.az_quest_claim ~= true then
		return
	end

	local G = os.clock()
	if G - q < 6 then
		return
	end
	if p or n.Visible or d.Humanoid.Health <= 0 then
		return
	end

	local H, I, J = y()
	if not H then
		return
	end

	q = G
	task.spawn(C, H, I, J)
end

task.spawn(function()
	local F = 0
	while true do
		m.Heartbeat:Wait()
		F += 1
		if F >= 45 then
			F = 0
			local G, H = pcall(E)
			if not G then
				local I = d.Console
				if I then
					I.Warn("Quest tick:", tostring(H))
				end
			end
		end
	end
end)

return {
	Tick = E,
	NextAction = y,
	ChooseQuestField = D,
	RunAction = C,
	IsBusy = function()		
return p
	end,
	Log = s,
}
end a.aq=function()local c=a.cache.aq if not c then c={c=b()}a.cache.aq=c end return c.c end end do local function b()



local c = a.h()

local d= {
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

local function e(f)
	local g = d[f or "Off"]
	if not g then
		return false
	end

	local h = c.Values
	for i, j in g do
		h[i] = j
	end
	h.az_performance = f
	return true
end

return {
	Profiles = d,
	Apply = e,
}
end a.ar=function()local c=a.cache.ar if not c then c={c=b()}a.cache.ar=c end return c.c end end do local function b()



local c = a.b()
local d = a.f()
local e = a.h()
local f = a.ao()
local g = a.aq()
local h = a.ap()
local i = a.ar()

local j = print
local k = warn

local l = {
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

local function m(...)	
local n = {}
	for o = 1, select("#", ...) do
		n[o] = tostring(select(o, ...))
	end
	return table.concat(n, " ")
end

local function n(o)	
if o == "error" then
		return l.Error
	elseif o == "warning" then
		return l.Warning
	elseif o == "success" then
		return l.Success
	end
	return l.Accent
end

local function o(p, q)	
local r= Instance.new(p)
	if q then
		for s, t in q do
			r[s] = t
		end
	end
	return r
end

local function p(q, r)
	o("UICorner", { CornerRadius = UDim.new(0, r), Parent = q })
end

local function q(r, s, t, u)
	o("UIStroke", {
		Color = s,
		Thickness = t or 1,
		Transparency = u or 0,
		Parent = r,
	})
end

local function r(s, t, u, v, w)	
local x= {
		Name = "Label",
		BackgroundTransparency = 1,
		Position = v,
		Size = u,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextColor3 = l.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = t,
		Parent = s,
	}
	if w then
		for y, z in w do
			x[y] = z
		end
	end
	return o("TextLabel", x)
end

local function s(t, u)
	t.BackgroundColor3 = u
	t:SetAttribute("BaseColor", u)
end

local function t(
	u,
	v,
	w,
	x,
	y,
	z,
	A
)	
local B = o("TextButton", {
		Name = v,
		BackgroundTransparency = 0,
		BackgroundColor3 = z or l.Card,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Position = x,
		Size = w,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = A or l.Text,
		Text = v,
		Parent = u,
	})
	s(B, z or l.Card)
	p(B, 8)
	q(B, l.Stroke, 1, 0.35)
	B.MouseEnter:Connect(function()
		B.BackgroundColor3 = l.Hover
	end)
	B.MouseLeave:Connect(function()
		B.BackgroundColor3 = ((B:GetAttribute"BaseColor")) or l.Card
	end)
	B.Activated:Connect(y)
	return B
end

return function()
	local u = c.LocalPlayer

	local v	
if type(gethui) == "function" then
		local w, x = pcall(gethui)
		if w and typeof(x) == "Instance" then
			v = x
		end
	end
	if not v then
		local w, x = pcall(function()
			return c.CoreGui
		end)
		if w and typeof(x) == "Instance" then
			v = x
		end
	end
	local w = v or u:WaitForChild"PlayerGui"
	
local x = w:FindFirstChild"KaitunFarmHud"	
if x then
		x:Destroy()
	end

	local y = o("ScreenGui", {
		Name = "KaitunFarmHud",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 1000,
		Parent = w,
	})

	
	local z = o("Frame", {
		Name = "Window",
		Position = UDim2.fromOffset(18, 18),
		Size = UDim2.fromOffset(390, 468),
		BackgroundColor3 = l.Background,
		BackgroundTransparency = 0.04,
		BorderSizePixel = 0,
		Active = true,
		Draggable = false,
		Parent = y,
	})
	p(z, 14)
	q(z, l.Stroke, 1.4, 0.15)

	local A = o("Frame", {
		Name = "TopGlow",
		BackgroundColor3 = l.Accent,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 3),
		Parent = z,
	})
	p(A, 2)

	
	local B = o("Frame", {
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 56),
		Parent = z,
	})

	local C = o("Frame", {
		Name = "Badge",
		Position = UDim2.fromOffset(14, 12),
		Size = UDim2.fromOffset(34, 34),
		BackgroundColor3 = l.Accent,
		BorderSizePixel = 0,
		Parent = B,
	})
	p(C, 10)
	r(C, "K", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0), {
		Font = Enum.Font.GothamBlack,
		TextSize = 20,
		TextColor3 = l.Background,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
	})

	r(B, "KAITUN A-Z", UDim2.fromOffset(160, 20), UDim2.fromOffset(58, 11), {
		Font = Enum.Font.GothamBold,
		TextSize = 15,
	})
	r(B, "Blue Team Full Autopilot", UDim2.fromOffset(210, 16), UDim2.fromOffset(58, 31), {
		TextSize = 10,
		TextColor3 = l.Muted,
	})

	local D = o("Frame", {
		Name = "StatusPill",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -76, 0, 16),
		Size = UDim2.fromOffset(60, 24),
		BackgroundColor3 = l.Card,
		BorderSizePixel = 0,
		Parent = B,
	})
	p(D, 12)
	local E = o("Frame", {
		Name = "Dot",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromOffset(8, 0),
		Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = l.Success,
		BorderSizePixel = 0,
		Parent = D,
	})
	p(E, 4)
	local F = r(D, "LIVE", UDim2.new(1, -22, 1, 0), UDim2.fromOffset(18, 0), {
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = l.Success,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
	})

	local G
t(B, "-", UDim2.fromOffset(28, 28), UDim2.new(1, -36, 0, 14), function()
		z.Size = if z.Size.Y.Offset > 100 then UDim2.fromOffset(390, 56) else UDim2.fromOffset(390, 468)
		G.Visible = z.Size.Y.Offset > 100
	end, l.Card, l.Muted)

	
	do
		local I = false
		local J		
local K		
local L = c.UserInputService

		B.InputBegan:Connect(function(M)
			if
				M.UserInputType == Enum.UserInputType.MouseButton1
				or M.UserInputType == Enum.UserInputType.Touch
			then
				I = true
				J = M.Position
				K = z.Position
				M.Changed:Connect(function()
					if M.UserInputState == Enum.UserInputState.End then
						I = false
					end
				end)
			end
		end)

		L.InputChanged:Connect(function(M)
			if
				I
				and K
				and J
				and (
					M.UserInputType == Enum.UserInputType.MouseMovement
					or M.UserInputType == Enum.UserInputType.Touch
				)
			then
				local N = M.Position - J
				z.Position = UDim2.new(
					K.X.Scale,
					K.X.Offset + N.X,
					K.Y.Scale,
					K.Y.Offset + N.Y
				)
			end
		end)
	end

	G = o("Frame", {
		Name = "Body",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 56),
		Size = UDim2.new(1, 0, 1, -56),
		Parent = z,
	})

	
	local I = { "Home", "Quests", "Blue A-Z", "Move", "Perf", "Logs" }
	local J= {}
	local K= {}
	local L = o("Frame", {
		Name = "TabBar",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(12, 8),
		Size = UDim2.new(1, -24, 0, 30),
		Parent = G,
	})
o("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 5),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = L,
	})

	local N = "Home"
	local function O(P)
		N = P
		for Q, R in J do
			local S = Q == P
			s(R, if S then l.Accent else l.Panel)
			R.TextColor3 = if S then l.Background else l.Muted
		end
		for Q, R in K do
			R.Visible = Q == P
		end
	end

	for P, Q in I do
		local R = o("TextButton", {
			Name = Q,
			BackgroundColor3 = l.Panel,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextColor3 = l.Muted,
			Text = Q,
			LayoutOrder = P,
			Size = UDim2.new(0, 56, 0, 28),
			Parent = L,
		})
		p(R, 8)
		R.Activated:Connect(function()
			O(Q)
		end)
		J[Q] = R

		local S = o("ScrollingFrame", {
			Name = Q .. "Page",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Position = UDim2.fromOffset(12, 46),
			Size = UDim2.new(1, -24, 1, -58),
			ScrollBarThickness = 4,
			ScrollBarImageColor3 = l.Stroke,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(),
			Visible = Q == N,
			Parent = G,
		})
		o("UIListLayout", {
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = S,
		})
		K[Q] = S
	end
	O(N)

	local function P(Q, R, S)		
local T = o("Frame", {
			Name = R,
			BackgroundColor3 = l.Panel,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, S),
			Parent = Q,
		})
		p(T, 10)
		q(T, l.Stroke, 1, 0.45)
		r(T, R, UDim2.new(1, -20, 0, 18), UDim2.fromOffset(12, 9), {
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextColor3 = l.Accent2,
		})
		return T
	end

	local function Q(
		R,
		S,
		T,
		U,
		V	
)		
local W = o("Frame", {
			Name = T,
			BackgroundColor3 = l.Card,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 36),
			LayoutOrder = V or 0,
			Parent = R,
		})
		p(W, 8)
		r(W, S, UDim2.new(1, -72, 1, 0), UDim2.fromOffset(12, 0), {
			TextSize = 12,
			TextYAlignment = Enum.TextYAlignment.Center,
		})

		local X = o("TextButton", {
			Name = "Switch",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(48, 22),
			BackgroundColor3 = l.Stroke,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = l.Text,
			Parent = W,
		})
		p(X, 11)

		local function Y()
			local Z = e.Values[T] == true
			X.BackgroundColor3 = if Z then l.Accent else l.Stroke
			X.Text = if Z then "ON" else "OFF"
		end

		X.Activated:Connect(function()
			local Z = e.Values
			local _ = Z[T] == true
			local aa = not _
			Z[T] = aa
			e.RunAction(T, aa, _)
			Y()
			if U then
				U(aa)
			end
		end)
		Y()

		e.Subscribe(T, function()
			Y()
		end)
		return W
	end

	
	local aa = K.Home
	local R = P(aa, "LIVE OVERVIEW", 126)
	local S = r(R, "Stage 1: Starter", UDim2.new(1, -24, 0, 20), UDim2.fromOffset(12, 34), {
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextColor3 = l.Text,
	})
	local T = r(R, "", UDim2.new(1, -24, 0, 64), UDim2.fromOffset(12, 58), {
		TextSize = 11,
		TextColor3 = l.Muted,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
	})

	local U = P(aa, "CONTROLS", 92)
	local V = t(U, "PAUSE", UDim2.fromOffset(110, 32), UDim2.fromOffset(12, 36), function()
		local V = e.State.autofarm == true
		local W = not V
		e.State.autofarm = W
		e.RunAction("autofarm", W, V)
		j(`[KaitunFarm] autofarm = {W}`)
	end, l.Success, l.Background)

	t(U, "RUN A-Z NOW", UDim2.fromOffset(110, 32), UDim2.fromOffset(132, 36), function()
		g.Tick()
		f.Tick()
	end, l.Accent, l.Background)

	t(U, "STOP FLIGHT", UDim2.fromOffset(110, 32), UDim2.fromOffset(252, 36), function()
		h.Stop()
	end, l.Card, l.Text)

	Q(aa, "A-Z Autopilot Master", "az_enabled", nil, 3)

	
	local W = K.Quests
	Q(W, "Auto Quest Driver", "az_quests", nil, 1)
	Q(W, "Auto Accept / Turn In", "az_quest_claim", nil, 2)
	Q(W, "Auto Select Quest Field", "az_quest_field", nil, 3)
	Q(W, "Auto Field By Bee Count", "az_field_auto", nil, 4)
	Q(W, "Keep Polar Bear Quest", "az_polar", nil, 5)
	local X = P(W, "ACTIVE QUESTS", 150)
	local Y = r(X, "", UDim2.new(1, -24, 1, -34), UDim2.fromOffset(12, 30), {
		TextSize = 11,
		TextColor3 = l.Muted,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
	})

	
	local Z = K["Blue A-Z"]
	Q(Z, "Auto Buy & Equip Gear", "az_gear", nil, 1)
	Q(Z, "Redeem Starter Codes", "az_promo", nil, 2)
	Q(Z, "Auto Feed Basic Treats", "az_bee_level", nil, 3)
	local _ = P(Z, "RESOURCE PROTECTION", 160)
	local ab = r(_, "", UDim2.new(1, -24, 1, -34), UDim2.fromOffset(12, 30), {
		TextSize = 11,
		TextColor3 = l.Muted,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
	})

	
	local ac = K.Move
	Q(ac, "Fly Through Objects", "az_flight", function(ad)
		if not ad then
			h.Stop()
		end
	end, 1)
	Q(ac, "Noclip While Traveling", "az_noclip", nil, 2)
	Q(ac, "Always Fly (WASD)", "az_flight_always", function(ad)
		h.SetFlight(ad)
	end, 3)
	local ad = P(ac, "FLIGHT CONTROL", 96)
	t(ad, "TOGGLE FLY", UDim2.fromOffset(108, 30), UDim2.fromOffset(12, 38), function()
		h.SetFlight(not h.IsFlying())
	end, l.Accent, l.Background)
	t(ad, "TOGGLE NOCLIP", UDim2.fromOffset(120, 30), UDim2.fromOffset(130, 38), function()
		h.SetNoclip(not h.IsNoclipping())
	end, l.Card, l.Text)
	local ae = r(ad, "", UDim2.new(1, -24, 0, 16), UDim2.fromOffset(12, 74), {
		TextSize = 10,
		TextColor3 = l.Muted,
	})

	
	local af = K.Perf
	local ag = P(af, "PERFORMANCE PROFILE", 130)
	local ah= {}
	for ai, aj in { "Off", "Balanced", "Max FPS" } do
		local ak = t(ag, aj, UDim2.fromOffset(108, 32), UDim2.fromOffset(12 + (ai - 1) * 116, 40), function()
			i.Apply(aj)
			local ak = d.Notify
			if ak then
				ak("Kaitun A-Z", `Performance: {aj}`, { Type = "success" })
			end
		end, l.Card, l.Text)
		ah[aj] = ak
	end
	local ai = r(ag, "Balanced hides decorations/balloons. Max FPS hides particles, tokens, bees & UI effects.", UDim2.new(1, -24, 0, 38), UDim2.fromOffset(12, 82), {
		TextSize = 10,
		TextColor3 = l.Muted,
		TextWrapped = true,
	})

	
	local aj = K.Logs
	local ak = P(aj, "ACTIVITY LOG", 320)
	local al = r(ak, "", UDim2.new(1, -24, 1, -36), UDim2.fromOffset(12, 30), {
		TextSize = 10,
		TextColor3 = l.Muted,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		Font = Enum.Font.Code,
	})

	local am= {}
	local function an(ao)
		table.insert(am, 1, ao)
		while #am > 28 do
			table.remove(am)
		end
	end

	
	local ao = o("Frame", {
		Name = "Notifications",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -16, 0, 16),
		Size = UDim2.fromOffset(320, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = y,
	})
o("UIListLayout", {
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = ao,
	})

	local aq = 0
	local ar= {}
	local function as(at)
		local au = table.find(ar, at)
		if au then
			table.remove(ar, au)
		end
	end

	local function at(
		au,
		av,
		aw	
)		
if not y.Parent then
			return nil
		end
		local ax = if aw and aw.Type then aw.Type else "info"
		local ay = n(ax)
		aq += 1

		local az = o("Frame", {
			Name = `Toast{aq}`,
			LayoutOrder = aq,
			Size = UDim2.fromOffset(320, 64),
			BackgroundColor3 = l.Panel,
			BorderSizePixel = 0,
			Parent = ao,
		})
		p(az, 10)
		q(az, l.Stroke, 1, 0.4)

o("Frame", {
			Name = "Accent",
			Size = UDim2.new(0, 4, 1, 0),
			BackgroundColor3 = ay,
			BorderSizePixel = 0,
			Parent = az,
		})

		r(az, tostring(au), UDim2.new(1, -46, 0, 18), UDim2.fromOffset(14, 8), {
			Font = Enum.Font.GothamBold,
			TextSize = 12,
		})
		r(az, tostring(av), UDim2.new(1, -26, 0, 30), UDim2.fromOffset(14, 28), {
			TextSize = 11,
			TextColor3 = l.Muted,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
		})
		local aB = o("TextButton", {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -6, 0, 4),
			Size = UDim2.fromOffset(24, 20),
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = l.Muted,
			Text = "x",
			Parent = az,
		})

		local aC = false
		local function aD()
			if aC then
				return
			end
			aC = true
			as(az)
			az:Destroy()
		end
		aB.Activated:Connect(aD)
		table.insert(ar, az)
		while #ar > 4 do
			local aE = table.remove(ar, 1)
			if aE then
				aE:Destroy()
			end
		end
		if not (aw and aw.Persistent) then
			task.delay(4, aD)
		end
		return aD
	end

	local au = {
		Status = function(au, ...)
			local av = m(...)
			if av ~= "" then
				an(`[STATUS] {av}`)
			end
		end,
		Log = function(...)
			local au = m(...)
			an(au)
			j("[KaitunFarm]", au)
		end,
		Warn = function(...)
			local au = m(...)
			an(`[WARN] {au}`)
			k("[KaitunFarm]", au)
		end,
		Error = function(...)
			local au = m(...)
			an(`[ERROR] {au}`)
			k("[KaitunFarm][ERROR]", au)
		end,
		Table = function(...)
			local au = m(...)
			an(au)
			j("[KaitunFarm]", au)
		end,
		Toggle = function() end,
	}

	d.Console = au 	
d.Notify = at 
	
task.spawn(function()
		while y.Parent do
			local av = f.GetStatus()
			local aw = tostring(e.State.field or "?")
			local ax = av.NextGear or "All guide gear owned"
			local ay = d.Active ~= false and e.State.autofarm == true

			S.Text = tostring(av.StageLabel)
			T.Text = `Bees: {av.Bees}  |  Active Quests: {#av.ActiveQuests}\nField: {aw}\nNext Gear: {ax}\nCodes: {av.PromoRedeemed}/{#f.PromoCodes}`

			D.BackgroundColor3 = if ay then l.Card else l.Panel
			E.BackgroundColor3 = if ay then l.Success else l.AccentOff
			F.TextColor3 = if ay then l.Success else l.AccentOff
			F.Text = if ay then "LIVE" else "PAUSED"
			V.Text = if ay then "PAUSE" else "RESUME"
			s(V, if ay then l.Success else l.AccentOff)

			local az, aA, aB = g.NextAction()
			Y.Text = if az
				then `Next: {aB} "{aA or "?"}"\nNPC: {az}\n\nActive:\n` .. table.concat(
					(function()
						local aC = {}
						for aD, aE in av.ActiveQuests do
							table.insert(aC, "* " .. tostring(aE.Name))
						end
						return aC
					end)(),
					"\n"
				)
				else "No pending quest actions. Farming automatically."

			ab.Text = "Never spent on gear/tickets:\n" .. table.concat(f.ProtectedResources, ", ")
				.. "\n\nGear: Diamond Mask -> Petal Belt/Wand -> Tide Popper.\nNectar: Comforting + Motivating. Never buy tickets/gumdrops/stingers with tickets."

			ae.Text = if h.IsFlying()
				then "Flying (noclip active while traveling)"
				else "Flight engages automatically for NPC/shop travel."

			for aC, aD in ah do
				local aE = e.Values.az_performance == aC
				s(aD, if aE then l.Accent else l.Card)
				aD.TextColor3 = if aE then l.Background else l.Text
			end
			ai.Text = "Current: " .. tostring(e.Values.az_performance or "Off") .. [[

Balanced hides decorations/balloons. Max FPS hides particles, tokens, bees & UI effects.]]
			al.Text = table.concat(am, "\n")

			task.wait((e.Values.az_ui_refresh ) or 0.25)
		end
	end)

	return {
		Gui = y,
		Notify = at,
		Console = au,
	}
end
end a.as=function()local aa=a.cache.as if not aa then aa={c=b()}a.cache.as=aa end return aa.c end end do local function aa()
const ab = a.f()
const ac = a.b()

const ad = ac.RunService
const ae = ac.LocalPlayer

const af = ac.WaitWhile
const ag = a.d()
.Button
const ah = a.am().Move


const function ai(aj)	
const ak = (workspace.Honeycombs:FindFirstChild(`Hive{aj}`) )
	
if ak and not ak.Owner.Value then
		for al = 1, 4 do
			if ae:FindFirstChild"Honeycomb"then
				return true
			end
			if ak.Owner.Value then
				break
			end

			if ab.Humanoid.Health == 0 then
				ae.CharacterAdded:Wait()
				task.wait(1)
			end

			table.clear(ab.Context)
			const am = ak.Platform.Value

			if am and ah(ak.patharrow.Base.Position, `Hive{aj}`) then
				const an, ao = ag("Hives", true, ae, am)

				if an == "Claim Hive" and ao ~= "Red" then
					ag("Hives", nil, ae, am)

					af(function()
						return not ae:FindFirstChild"Honeycomb"					
end, 4)

					if ae:FindFirstChild"Honeycomb"then
						return true
					end
				end
			end
		end
	end
	return false
end

return function()
	if _G.disable_hive then
		return
	end

	const aj = _G.hive
	local ak, al, am = 6, 1, -1
	
if aj then
		ak, al, am = 1, 6, 1
	end

	while not ae:FindFirstChild"Honeycomb"and ad.Heartbeat:Wait() do
		if aj and ai(aj) then
			break
		end

		for an = ak, al, am do
			if ae:FindFirstChild"Honeycomb"or ai(an) then
				break
			end
		end

		if ae:FindFirstChild"Honeycomb"then
			break
		end
	end

	af(function()
		return ae.SpawnPos.Value.Position.Y < 0
	end, 4)
end
end a.at=function()local ab=a.cache.at if not ab then ab={c=aa()}a.cache.at=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac= {}

const function ad(ae)
	const af = ac[ae]
	if af then
		pcall(task.cancel, af)
		ac[ae] = nil
	end
end

const function ae(af, ag)
	ad(af)

	const ah = coroutine.create(function()
		const ah, ai = xpcall(function()
			ag()
			return nil
		end, function(ah)
			return debug.traceback(tostring(ah), 2)
		end)

		if ac[af] == coroutine.running() then
			ac[af] = nil
		end

		if not ah then
			const aj = ab.Notify			
aj(`Task Failed`, `{af}: {ai}`, { Type = "error", Persistent = true })
		end
	end)

	ac[af] = ah
	task.spawn(ah)
end

const function af(ag)	
return ac[ag]
end

const function ag()
	for ah in ac do
		ad(ah)
	end
end

return {
	Add = ae,
	Get = af,
	Cancel = ad,
	CancelAll = ag,
}
end a.au=function()local ab=a.cache.au if not ab then ab={c=aa()}a.cache.au=ab end return ab.c end end do local function aa()a.a()

const ac = a.h().State
const ad = a.v().Items

const ae = a.f()
const af = ae.Context

const ag = a.g()
const ah = ag.EnabledTasks

const ai = a.b()
.LocalPlayer
const aj = a.e()
const ak = a.i().Find

const al = ad.Mob
const am= {}

const an= {
	["Coconut Crab (Lvl 12)"] = "CocoCrab",
	["King Beetle (Lvl 7)"] = "KingBeetle",
	["Stump Snail (Lvl 6)"] = "StumpSnail",
	["Tunnel Bear (Lvl 9)"] = "TunnelBear",
}
const ao= {
	Stick = ad.StickBug,
	Snowbear = ad.Snowbear,
	["Windy Bee"] = ad.WindyMob,
	["Commando Chick"] = ad.Commando,
}

const function ap(aq)	
for ar, as in ao do
		if string.find(aq, ar, 1, true) then
			return as
		end
	end

	return nil
end

const function aq(ar, as)
	ad[ar] = as

	if ar == "StumpSnail" then
		ah.avoidsnail = if as then true else nil
	end
end

const function ar(as)
	if not as:IsA"Model"then
		warn(as.ClassName, as:GetFullName())
		return
	end

	const at = as.Name
	if at == "Mondo Chick (Lvl 8)" then
		ad.Mondo = as
		ah.avoidmondo = true

		if ae.Task1 and ah.mondo then
			af.Cancelled = true
		elseif ae.Task2 then
			af.Cancelled2 = true
		end

		return
	end

	const au = an[at]
	if au then
		const av = as:WaitForChild("Target", 2)
		if not av or not av:IsA"ObjectValue"or not as.Parent or not ae.Active then
			return
		end

		if av.Value == ai then
			am[as] = au
			aq(au, as)
		end

		return
	end

	const av = ap(at)
	if av then
		av[as] = true
		return
	end

	const aw = string.find(at, "Vicious", 1, true) ~= nil
	const ax = not aw and string.find(at, "Aphid", 1, true) ~= nil

	if aw or ax then
		if ax and not ac.aphid then
			return
		end

		const ay = as:WaitForChild("HumanoidRootPart", 2)
		if not ay or not ay:IsA"BasePart"or not as.Parent or not ae.Active then
			return
		end

		const az = ak(ay.Position)
		if not az then
			return
		end

		if aw then
			ad.Vicious = {
				Instance = as,
				Gifted = string.find(at, "Gifted Vicious", 1, true) ~= nil,
				Lvl = tonumber(string.match(at, "%d+")) or 1,
				Field = az,
				Root = ay,
			}

			ah.vicious = ac.vicious
			ah.avoidvicious = true
		else
			ad.Aphid[as] = { Field = az, Root = ay }
			ah.avoidaphid = true
		end
	else
		al[as] = true
		const ay = ae.Task1

		if ay and ay.Name == "antchallenge" then
			af.Cancelled = true
		end

		if
			ac.avoid_mobs
			and (
				string.find(at, "Ladybug", 1, true)
				or string.find(at, "Rhino", 1, true)
				or at == "Spider (Lvl 4)"
				or string.find(at, "Mantis", 1, true)
				or string.find(at, "Scorpion", 1, true)
				or at == "Werewolf (Lvl 7)"
			)
		then
			const az = as:WaitForChild("Target", 2)
			if az and az:IsA"ObjectValue"and as.Parent and ae.Active then
				const aA = az.Value

				if aA and aA.Name == ai.Name then
					ag.Cancel("avoidmobs", true, ae.Task2, "Cancelled2", true)
				end
			end
		end
	end
end

const function as(at)
	const au = am[at]
	const av = ad.Vicious

	if au then
		am[at] = nil
		aq(au, nil)
	elseif ad.Mondo == at then
		ad.Mondo = nil
		ah.avoidmondo = nil
	elseif av and av.Instance == at then
		ad.Vicious = nil
		ah.avoidvicious = nil
		ah.vicious = nil
	elseif ad.Aphid[at] then
		ad.Aphid[at] = nil
		if not next(ad.Aphid) then
			ah.avoidaphid = nil
		end
	elseif al[at] then
		al[at] = nil
	elseif at:IsA"Model"then
		const aw = ap(at.Name)

		if aw then
			aw[at] = nil
		end
	end
end

const at = workspace.Monsters
aj.Add("monsters1", at.ChildAdded:Connect(ar))
aj.Add("monsters2", at.ChildRemoved:Connect(as))

for au, av in at:GetChildren() do
	task.spawn(ar, av)
end

return true
end a.av=function()local ab=a.cache.av if not ab then ab={c=aa()}a.cache.av=ab end return ab.c end end do local function aa()
const ab = a.h().State
const ac = a.v().Items
const ad = a.e()

const ae = a.f()
const af = ae.Context

const ag = a.g()
const ah = ag.EnabledTasks
const ai = ag.Cancel
const aj = ag.CancelTask2

const ak = ac.Avoid
const al = ac.Guiding
const am = ac.Fuzzbomb

const an = os.clock
const ao = task.delay
local ap = an() - 10

const function aq(ar)
	if not ar:IsA"BasePart"and not ar:IsA"Folder"then
		warn(ar.ClassName, ar:GetFullName())
		return
	end

	const as = ar.Name
	if as == "WarningDisk" then
		if ar.Size.X == 10 then
			ak[ar.Position] = 8

			if ae.Status == "farm" then
				const at = an()
				if at - ap > 1 then
					ap = at
					af.Cancelled2 = true
				end
			end
		end
	elseif as == "Guiding Star" then
		al[ar] = {}
		ai("guiding", ab.guiding, ae.Task1, "Cancelled", true)
	elseif as == "DustBunnyInstance" and ab.fuzzbombs then
		const at = ar:WaitForChild("Plane", 2)

		if at and at:IsA"BasePart"and ar.Parent and ae.Active then
			am[ar] = {
				Plane = at,
			}

			ah.fuzzbombs = true
			aj"fuzzbombs"		
end
	end
end

const function ar(as)
	if not as:IsA"BasePart"and not as:IsA"Folder"then
		warn(as.ClassName, as:GetFullName())
		return
	end

	const at = as.Name
	if at == "WarningDisk" then
		if as.Size.X == 10 then
			const au = as.Position
			ao(2, function()
				ak[au] = nil
			end)
		end
	elseif at == "Guiding Star" then
		al[as] = nil
	elseif at == "DustBunnyInstance" then
		am[as] = nil
	end
end

const as = workspace.Particles
ad.Add("particles1", as.ChildAdded:Connect(aq))
ad.Add("particles2", as.ChildRemoved:Connect(ar))
return true
end a.aw=function()local ab=a.cache.aw if not ab then ab={c=aa()}a.cache.aw=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.d()
.Events

const ad = a.v()const ae = ad.List
const af = ad.Items

const ag = getconnections(ac.ReceiveAlert.OnClientEvent)[1].Function
local ah

const function ai(aj, ...)	
if aj == "The Gummy Bee wants Gumdrops" then
		af.GummyBee = os.clock()

		task.spawn(function()
			const ak = ab.Root
			const al = workspace.Toys:FindFirstChild"Gummy Bee Claimer"			
const am = if al then al:FindFirstChild"Platform"else nil

			if am and am:IsA"BasePart"then
				while (ak.Position - am.Position).Magnitude < 50 do
					task.wait(1)
				end
			end

			af.GummyBee = nil
		end)
	end

	return ah(aj, ...)
end

if ag then
	ah = hookfunction(ag, newcclosure(ai))
	ae[ag] = true
end
return true
end a.ax=function()local ab=a.cache.ax if not ab then ab={c=aa()}a.cache.ax=ab end return ab.c end end do local function aa()a.a()

const ac = a.h().State

const ad = a.v()
const ae = ad.List
const af = ad.Items.KillTime

const ag = a.d()
.Events
const ah = getconnections(ag.ServerMonsterEvent.OnClientEvent)[1].Function
local ai
const function aj(ak, ...)	
const al = ak.Action

	if al == "Kill" then
		

		












const am = ak.Spawner
		const an = ak.KillTime

		if am and an then
			af[am] = an
		end
	elseif al == "Damage" and ac.hide_main then
		return
	end

	return ai(ak, ...)
end

if ah then
	ai = hookfunction(ah, newcclosure(aj))
	ae[ah] = true
end

return true
end a.ay=function()local ab=a.cache.ay if not ab then ab={c=aa()}a.cache.ay=ab end return ab.c end end do local function aa()
const ab = a.f()
.Context
const ac = a.v().List

const ad = a.d()
.CameraTools.DisablePlayerMovement
local ae
const function af()
	ab.Cancelled = true
	return ae()
end

if ad then
	ae = hookfunction(ad, newcclosure(af))
	ac[ad] = true
end
return true
end a.az=function()local ab=a.cache.az if not ab then ab={c=aa()}a.cache.az=ab end return ab.c end end do local function aa()a.a()
const ac = a.g()
const ad = a.h().State
const ae = a.b()
.LocalPlayer

const af = a.f()
const ag = af.Context

const ah = a.i()const ai = ah.FieldNames
const aj = ah.Find

const ak = a.v()
const al = ak.List
const am = ak.Items

const an = ac.EnabledTasks
const ao = ac.CancelTask1
const ap = ac.CancelTask2

const aq = am.Shower
const ar = am.Bubble
const as = am.CogSaw
const at = am.Flame

const au = am.CrabCoconut
const av = am.ComboCoconut
const aw = am.Coconut

const ax = am.Precise
const ay = am.PreciseGroup

const az = am.Field
const aA = workspace.ServerTime
const aB = os.clock

const aC = a.d()
.Events
const aD = getconnections(aC.LocalFX.OnClientEvent)[1].Function
local aE
const b = {
	AquaWave = true,
	BeamShot = true,
	BubbleBloatCollect = true,
	CCRocket = true,
	CCRocketCrosshairs = true,
	CCRocketCrosshairsOld = true,
	DiamondDrain = true,
	EggShield = true,
	FallingCoal = true,
	FallingSnowflake = true,
	FieldRectPulses = true,
	GoldenRake = true,
	GummyStar = true,
	Gummyball = true,
	HoneyHammer = true,
	InspireStar = true,
	JellyBeanToss = true,
	KickableCoconut = true,
	KickedComboCoconut = true,
	LocalFlames = true,
	MechsquitoShot = true,
	OrbExplode = true,
	PartyPopper = true,
	PetalShuriken = true,
	PluckedPetal = true,
	PopStar = true,
	PorcelainDipperAbility = true,
	PuffshroomSporeThrow = true,
	RectPulse = true,
	RingPulse = true,
	ScorchingStar = true,
	SnowballThrow = true,
	SnowflakeBreeze = true,
	SpotlightBeam = true,
	StarSaw = true,
	StarShowerGuide = true,
	StickerTokenBeam = true,
	SweepArch = true,
	WaterRipple = true,
}



const function c(d)	
return ad.hide_particles and not ad.hide_particles_bl[d]
end

const function d(e, f)	
if e == "FallingStar" or e == "BeesmasLightsFallingStar" then
		const g = f 
		
if g.Target == ae and ad.showers then
			const h = aB()
			aq[g.Pos] = {
				Start = h,
				End = h + 2,
			}

			an.showers = true
			ap"showers"		
end

		if c"Showers"then
			return
		end
	elseif e == "PluckedPetal" then
		const g = f 
		
if (ad.petals or ad.blooms or ad.quest_petals) and ai[g.ZoneName] then
			local h = az[g.ZoneName] 			
h.Petal[g.GoalPos] = aB() + g.Duration

			an.petals = true
			ap"petals"		
end

		if c"Petals"then
			return
		end
	elseif e == "Bubble" then
		const g = f 		
const h = g.Action

		if h == "Pop" then
			ar[g.ID] = nil
		elseif
			h == "Spawn"
			and (ad.bubbles or ad.pop_star or ad.face_bubbles or ad.face_gbubbles)
		then
			ar[g.ID] = {
				Position = g.Pos,
				Gold = g.Gold,
			}

			an.bubbles = true
			ap"bubbles"		
end

		if c"Bubbles"then
			return
		end
	elseif e == "CogSawProjectile" then
		const g = f 
		
const h = {
			Start = g.Pos1,
			EndPos = g.Pos2,
			End = aB() + (g.EndTime - aA.Value),
		}

		as[h] = true
		const i = af.Task1

		if af.Status == "farm" and i and i.Name == "rbc" then
			ag.Cancelled2 = true
		end
	elseif e == "FallingCoconut" then
		const g = f 		
const h = g.Radius

		if g.Target == ae or g.Combo then
			if h == 20 then
				au[g.Pos] = {
					Start = aB(),
					End = aB() + g.FallDuration,
				}

				if af.Status == "farm" then
					ag.Cancelled2 = true
				end
			elseif h == 13 and g.Friendly then
				if g.Points and ad.combo then
					av[g.Pos] = {
						End = aB() + g.Dur,
						Points = g.Points,
					}

					an.combo = true
					if ad.combo_field then
						an.combococonutfield = true
						ao"combococonutfield"					
else
						ap"combo"					
end
				elseif ad.coconuts or ad.convert_coconut_stand then
					aw[g.Pos] = {
						Start = aB(),
						End = aB() + g.Dur,
					}

					an.coconuts = true
					ap"coconuts"				
end
			end
		end

		if h ~= 20 and c(g.Combo and "Combo Coconuts" or "Coconuts") then
			return
		end
	elseif e == "PrecisionPopUp" then
		const g = f 
		
if g.Player ~= ae or c"Precise Targets"then
			return
		end
	elseif e == "LocalTargetPracticeBeam" then
		const g = f 		
const h = g.Action

		if h == "Make" then
			if
				g.Player == ae
				and (
					ad.precise
					or ad.precise_mark
					or ad.convert_precise_stand
					or ad.xflame
				)
			then
				local i = g.Pos
				local j = aj(i)

				if j then
					local k = g.ID
					ay[k] = g.FEID

					ax[k] = {
						Field = j,
						Position = i,
						End = aB() + 2.5,
						Mark = g.Mark,
					}

					an.precise = true
					an.preciseavoid = true
					ap"preciseavoid"				
end
			end

			if g.Player ~= ae or c"Precise Targets"then
				return
			end
		elseif h == "Touch" then
			const i = ax[g.ID]
			if i then
				i.Touched = true
			end

			if c"Precise Targets"then
				return
			end
		elseif h == "TurnPurple" and c"Precise Targets"then
			return
		end
	elseif e == "LocalFlames" then
		const g = f 
		
if g.PID == ae.UserId and (ad.flames or ad.scorching or ad.face_fires) then
			const h = g.P
			const i = at[h]
			const j = aB() + math.min(g.T, 12)

			if not i then
				at[h] = {
					Active = true,
					Position = h,

					Dark = g.D,
					End = j,
				}

				an.flames = true
				if ad.scorching then
					ap"xflame"				
end
				ap"flames"			
else
				i.Active = true
				i.Dark = g.D
				i.End = j
			end
		end

		if c"Flames"then
			return
		end
	elseif e == "PuffshroomSporeThrow" and ad.puffs_enabled then
		
		
	

























































elseif e == "MythicMeteor" then
		
		
	









elseif e == "Triangulate" then
		
	elseif b[e] then
		return
	end

	return aE(e, f)
end

if aD then
	aE = hookfunction(aD, newcclosure(d))
	al[aD] = true
end
return true
end a.aA=function()local ab=a.cache.aA if not ab then ab={c=aa()}a.cache.aA=ab end return ab.c end end do local function aa()a.a()

const ac = a.h().State

const ad = a.i().Find

const ae = a.v()
const af = ae.List
const ag = ae.Items

const ah = ag.Field
const ai = ag.TokensIdMap

const aj = os.clock
const ak = string.match




const al

= {}

const am= {
	["rbxassetid://1629649299"] = "Focus",
	["rbxassetid://1472256444"] = "Baby Love",
	["rbxassetid://4097473201"] = "Dark Heat",
	["http://www.roblox.com/asset/?id=253828517"] = "Melody",
	["http://www.roblox.com/asset/?id=4528208186"] = "Flame Fuel",
	["rbxassetid://8173559749"] = "Precision",
	["rbxassetid://1442859163"] = "Red Boost",
	["rbxassetid://1442863423"] = "Blue Boost",
}

const an = a.d()
.Events
const ao = getconnections(an.CollectibleEvent.OnClientEvent)[1].Function
local ap
const function aq(ar, as)	
if ar == "Spawn" then
		const at = as 		
const au, av, aw, ax = at.Dur, at.Pos, at.ID, at.Icon
		const ay = at.Rainbow

		if not au or not av or not aw or not ax then
			return ap(ar, at)
		end

		const az = ad(av) or "None"
		const aA = ah[az]

		if aA then
			local aB			
local aC
			
if ax == "rbxassetid://1472135114" or ax == "rbxassetid://2028574353" then
				const aD = aA.TreatToken
				aD[aw] = av
				aB = aD
			elseif ax == "rbxassetid://1629547638" then
				const aD = aA.TokenLink
				aD[aw] = av
				aB = aD
			else
				const aD = am[ax]
				if aD then
					const aE = aA.BuffToken
					aE[aw] = { Pos = av, Name = aD }
					aB = aE
				else
					local aE = al[ax]
					if aE == nil then
						const b = ak(ax, "%d+")
						aE = if b then tonumber(b) else nil
						al[ax] = aE
					end

					if ay then
						const b = aA.PriorityToken
						const c = aA.PriorityTokenLoot
						b[aw] = av
						c[aw] = av
						aB = b
						aC = c
					
					






else
						const b = aA.Token
						b[aw] = av
						aB = b
					end
				end
			end

			ai[aw] = {
				End = aj() + au,
				Bucket1 = aB,
				Bucket2 = aC,
			}
		end

		if not ac.hide_tokens or ac.hide_honey_tokens and ax ~= "rbxassetid://1472135114" then
			return ap(ar, at)
		end
	elseif ar == "Collect" then
		const at = as 		
const au = at.ID
		const av = ai[au]

		if av then
			ai[au] = nil
			av.Bucket1[au] = nil

			const aw = av.Bucket2
			if aw then
				aw[au] = nil
			end
		end
	end

	if ar ~= "Spawn" then
		return ap(ar, as)
	end
end

if ao then
	ap = hookfunction(ao, newcclosure(aq))
	af[ao] = true
end
return true
end a.aB=function()local ab=a.cache.aB if not ab then ab={c=aa()}a.cache.aB=ab end return ab.c end end do local function aa()
const ab = a.v().Items
const ac = a.e()
const ad = a.au()

const ae = a.b()
const af = ae.LocalPlayer

const ag = {
	ab.Shower,
	ab.CrabCoconut,
	ab.ComboCoconut,
	ab.Coconut,
	
}


ac.Add("antiafk", af.Idled:Connect(function()
	ae.VirtualUser:ClickButton2(Vector2.new())
end))

ad.Add("items", function()
	const ah = os.clock
	const ai = task.wait
	const aj = math.min
	const ak = math.clamp

	const al = ab.DupedIdMap
	const am = ab.TokensIdMap
	const an = ab.Field

	const ao = ab.Precise
	const ap = ab.PreciseGroup
	const aq = ab.PreciseCollected

	const ar = ab.Flame
	const as = ab.CogSaw

	while true do
		const at = ah()
		local au = 1

		for av, aw in ar do
			const ax = aw.End - at

			if ax <= 0 then
				ar[av] = nil
			elseif ax <= 1 then
				aw.Active = false
				au = aj(au, ax)
			else
				au = aj(au, ax - 1)
			end
		end

		for av, aw in am do
			const ax = aw.End - at

			if ax <= 0 then
				am[av] = nil
				aw.Bucket1[av] = nil

				const ay = aw.Bucket2
				if ay then
					ay[av] = nil
				end
			else
				au = aj(au, ax)
			end
		end

		for av, aw in ao do
			const ax = aw.End - at

			if ax <= 0 then
				ao[av] = nil
				ap[av] = nil
				aq[av] = nil
			else
				au = aj(au, ax)
			end
		end

		for av, aw in al do
			const ax = aw.End - at

			if ax <= 0 then
				al[av] = nil
				aw.Bucket[av] = nil
			else
				au = aj(au, ax)
			end
		end

		for av, aw in ag do
			for ax, ay in aw do
				const az = ay.End - at

				if az <= 0 then
					aw[ax] = nil
				else
					au = aj(au, az)
				end
			end
		end

		for av in as do
			const aw = av.End - at

			if aw <= 0 then
				as[av] = nil
			else
				au = aj(au, aw)
			end
		end

		for av, aw in an do
			const ax = aw.Petal
			for ay, az in ax do
				const aA = az - at

				if aA <= 0 then
					ax[ay] = nil
				else
					au = aj(au, aA)
				end
			end
		end

		ai(ak(au, 0.05, 1))
	end
end)
a.av()
a.aw()
a.ax()
a.ay()
a.az()
a.aA()
a.aB()


return true
end a.aC=function()local ab=a.cache.aC if not ab then ab={c=aa()}a.cache.aC=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.g()
const ad = a.e()

const ae = a.v().Items
const af = ae.Cloud

const function ag(ah)
	
	local ai = ah:WaitForChild("Plane", 2)
	if not ai or not ai:IsA"Part"or not ab.Active then return end
	

	af[ah] = {
		Plane = ai,
	}

	ac.EnabledTasks.clouds = true
	ac.CancelTask2"clouds"
end

const function ah(ai)
	af[ai] = nil
end

return function(ai)
	if ai and not ad.Get"clouds1"then
		const aj = workspace:FindFirstChild"Clouds"
		
if aj then
			ad.Add("clouds1", aj.ChildAdded:Connect(ag))
			ad.Add("clouds2", aj.ChildRemoved:Connect(ah))

			for ak, al in aj:GetChildren() do
				task.spawn(ag, al)
			end
		end
	elseif not ai then
		ad.Disconnect"clouds1"		
ad.Disconnect"clouds2"
		
table.clear(af)
		ac.EnabledTasks.clouds = nil
	end
end
end a.aD=function()local ab=a.cache.aD if not ab then ab={c=aa()}a.cache.aD=ab end return ab.c end end do local function aa()
const ab = a.h().State
const ac = a.v().Items
const ad = a.e()
const ae = a.g()

const af = ac.Leaves
const ag = ac.Sparkles
const ah = ac.AntFire

const function ai(aj)
	const ak = aj.Name
	const al = aj.Parent

	if not al then
		return
	end

	if ak == "FireParticles" then
		ah[al] = true
	elseif al:IsA"BasePart"then
		if ak == "LeafBurst" then
			af[al] = {}
		elseif ak == "Sparkles" then
			ag[al] = {}
		end

		ae.EnabledTasks.leaves = true
		ae.CancelTask2"leaves"	
end
end

const function aj(ak)
	const al = ak.Name
	const am = ak.Parent

	if not am then
		return
	end

	if al == "FireParticles" then
		ah[am] = nil
	elseif am:IsA"BasePart"then
		if al == "LeafBurst" then
			af[am] = nil
		elseif al == "Sparkles" then
			ag[am] = nil
		end
	end
end

return function(ak)
	if ak and not ad.Get"flowers1"then
		const al = workspace:FindFirstChild"Flowers"
		
if al then
			ad.Add("flowers1", al.DescendantAdded:Connect(ai))
			ad.Add("flowers2", al.DescendantRemoving:Connect(aj))
		end
	else
		if not ab.leaves then
			table.clear(af)
			table.clear(ag)
			ae.EnabledTasks.leaves = nil
		end

		
		if not ab.leaves and not ab.ant and not ab.quest_ants then
			ad.Disconnect"flowers1"			
ad.Disconnect"flowers2"		
end
	end
end
end a.aE=function()local ab=a.cache.aE if not ab then ab={c=aa()}a.cache.aE=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = ab.Context

const ad = a.h().State
const ae = a.e()
const af = a.i().Find

const ag = a.g()
const ah = ag.EnabledTasks

const ai = a.v().Items
const aj = ai.Sprout

const ak = {
	["Sage green"] = 1, 
	["Light grey metallic"] = 2, 
	["Medium blue"] = 3, 
	Alder = 4, 

	
	
	
}


const al= {
	"Basic",
	"Rare",
	"Moon",
	"Gummy",
	"Epic+",
}

const function am(an)
	if an.Name ~= "Sprout" or not an:IsA"MeshPart"then
		return
	end

	const ao = an.Position
	const ap = af(ao)

	if not ap then
		return
	end

	ah.sprouts = true
	const aq = ak[an.BrickColor.Name] or 5

	aj[an] = {
		Rarity = aq,
		RarityName = al[aq],

		Pos = ao,
		Field = ap,
	}

	
	const ar = ab.Task1
	if ai.SproutLooting or not ar then
		return
	end

	const as = ai.SproutCurrentRarity
	const at = ag.Priorities.sprouts

	if
		(ar.Name ~= "sprouts" or not as) and at and at < ar.Priority
		or ar.Name == "sprouts" and as and aq > as
	then
		ac.Cancelled = true
	end
end

const function an(ao)
	if ao.Name == "Sprout" then
		aj[ao] = nil
	end
end

return function()
	const ao = ad.sprouts_enabled and ad.sprouts_plant

	if ao and not ae.Get"sprouts1"then
		const ap = workspace:FindFirstChild"Sprouts"
		
if ap then
			ae.Add("sprouts1", ap.ChildAdded:Connect(am))
			ae.Add("sprouts2", ap.ChildRemoved:Connect(an))
		end
	elseif not ao then
		table.clear(aj)
		ah.sprouts = false

		ae.Disconnect"sprouts1"		
ae.Disconnect"sprouts2"	
end

	ai.SproutCurrentRarity = nil
	ai.SproutLooting = nil

	if ad.sprouts_plant then
		ah.sprouts = true
	end

	const ap = ab.Task1
	ag.Cancel("sprouts", ah.sprouts, ap, "Cancelled")

	if not ao and ap and ap.Name == "sprouts" then
		ac.Cancelled = true
	end
end
end a.aF=function()local ab=a.cache.aF if not ab then ab={c=aa()}a.cache.aF=ab end return ab.c end end do local function aa()a.a()

const ac = a.d()
.Events

const ad = a.v().Items
const ae = a.e()

const af = a.g()
const ag = af.CancelTask2

const function ah(ai)
	for aj, ak in ai do
		if aj == "X-Flame" then
			const al = ak.Action

			if al == "Use" then
				ad.XFlame = nil
				ad.XFlameActive = os.clock() + 12
				ag"xflame"			elseif al == "Update" then
				ad.XFlame = ak.Values[1]
				ag"xflamelineup"			
elseif al == "Remove" then
				ad.XFlame = nil
			end
		elseif aj == "Scorching Star" then
			const al = ak.Action

			if al == "Update" then
				ad.Scorching = ak.Values[1]
				ag"xflamelineup"			
elseif al == "Remove" or al == "Use" then
				ad.Scorching = nil
			end
		end
	end
end

return function(ai)
	if ai and not ae.Get"passives"then
		const aj = ac.PlayerAbilityEvent.OnClientEvent
		ae.Add("passives", aj:Connect(ah))
	else
		ad.XFlame = nil
		ad.XFlameActive = nil

		ad.Scorching = nil
		ad.ScorchingActive = nil

		af.EnabledTasks.xflame = nil
		af.EnabledTasks.xflamelineup = nil
		ae.Disconnect"passives"	
end
end
end a.aG=function()local ab=a.cache.aG if not ab then ab={c=aa()}a.cache.aG=ab end return ab.c end end do local function aa()a.a()

const ac = a.f()
const ad = a.h().State

const ae = a.e()
const af = a.b()
.LocalPlayer.Name

const ag = a.v().Items
const ah = ag.Balloon

const function ai(aj)
	
	const ak = aj:WaitForChild("PlayerName", 2)
	if not ak or not ak:IsA"StringValue"or ak.Value ~= af or not ac.Active then return end

	const al = aj:WaitForChild("BalloonBody", 2)
	if not al or not al:IsA"Part"or not ac.Active then return end
	

	ah[aj] = {
		Body = al,
	}
end

const function aj(ak)
	ah[ak] = nil
end

return function(ak)
	if ak and not ae.Get"balloons1"then
		const al = workspace.Balloons:FindFirstChild"FieldBalloons"
		if al then
			ae.Add("balloons1", al.ChildAdded:Connect(ai))
			ae.Add("balloons2", al.ChildRemoved:Connect(aj))
		end
	elseif
		not ak
		and not ad.balloons
		and not ad.face_balloons
		and not ad.face_gballoons
		and not ad.hide_balloons
	then
		ae.Disconnect"balloons1"		
ae.Disconnect"balloons2"	
end
end
end a.aH=function()local ab=a.cache.aH if not ab then ab={c=aa()}a.cache.aH=ab end return ab.c end end do local function aa()
const ab = a.i().Find

return function(ac, ad, ae, af)	
if ad.Field then
		return ad.Field
	end

	const ag = ab(ac)

	if not ag then

		


ae[af] = nil
	end

	ad.Field = ag
	return ag
end
end a.aI=function()local ab=a.cache.aI if not ab then ab={c=aa()}a.cache.aI=ab end return ab.c end end do local function aa()a.a()

const ac = a.f()
const ad = a.h().State
const ae = a.au()

const af = a.b()
const ag = af.RunService
const ah = af.UserInputService

const ai = a.ac()
.ShiftLock
const aj = a.d()
.GetBuffInfo
const ak = a.aI()

const al = a.v().Items
const am = al.Bubble
const an = al.Balloon
const ao = al.Bloom
const ap = al.Flame

const aq= {
	North = Vector3.new(0, 0, -1),
	West = Vector3.new(-1, 0, 0),
	South = Vector3.new(0, 0, 1),
	East = Vector3.new(1, 0, 0),
}

const function ar()
	local as = false
	local at = 0

	while ag.Heartbeat:Wait() do
		if ac.Status == "farm" then
			const au = ah.MouseBehavior == Enum.MouseBehavior.LockCenter
			if as and not au then
				at = os.clock() + 2
			end
			as = au

			const av = ac.FieldName
			const aw = ac.FieldPosition

			if not av or not aw then
				continue
			end

			const ax = ac.Root
			const ay = ax.Position
			local az, aA

			const aB = ad.face_bubbles
			const aC = ad.face_gbubbles

			if aB or aC then
				for aD, aE in am do
					if not aB and not aE.Gold then
						continue
					end

					const b = aE.Position

					if ak(b, aE, am, aD) ~= av then
						continue
					end

					const c = b.X - ay.X
					const d = b.Z - ay.Z
					const e = c * c + d * d

					if e > 36 and (not aA or e > aA) then
						az = b
						aA = e
					end
				end
			end

			const aD = ad.face_balloons
			const aE = ad.face_gballoons

			if (aD or aE) and aj"Tidal Surge"then
				for b, c in an do
					if not aD and c.Body.BrickColor.Name ~= "Gold" then
						continue
					end

					const d = c.Body.Position

					if ak(d, c, an, b) ~= av then
						continue
					end

					const e = d.X - ay.X
					const f = d.Z - ay.Z
					const g = e * e + f * f

					if g > 25 and (not aA or g > aA) then
						az = d
						aA = g
					end
				end
			end

			if ad.face_blooms then
				for b, c in ao do
					const d = c.Position

					if ak(d, c, ao, b) ~= av then
						continue
					end

					const e = d.X - ay.X
					const f = d.Z - ay.Z
					const g = e * e + f * f

					if g > 36 and (not aA or g > aA) then
						az = d
						aA = g
					end
				end
			end

			if ad.face_fires then
				if ad.face_refresh then
					local b = false
					local c

					for d, e in ap do
						if not e.Active or e.Dark or ak(d, e, ap, d) ~= av then
							continue
						end

						const f = e.End - os.clock()
						const g = d.X - ay.X
						const h = d.Z - ay.Z
						const i = g * g + h * h

						if f > 3 and i < 900 then
							b = true
						end

						if i > 25 then
							if
								f < 3
								and i < 900								and (not aA or not c or i < aA)
							then
								c = true
								az = d
								aA = i
							elseif not aA or not c and i < aA then
								c = nil
								az = d
								aA = i
							end
						end
					end

					if az and c then
						ac.StopDig = nil
					else
						ac.StopDig = b
					end
				else
					for b, c in ap do
						if not c.Active or c.Dark or ak(b, c, ap, b) ~= av then
							continue
						end

						const d = b.X - ay.X
						const e = b.Z - ay.Z
						const f = d * d + e * e

						if f > 25 and (not aA or f > aA) then
							az = b
							aA = f
						end
					end
				end
			end

			if not az and ad.face_center then
				const b = aw.X - ay.X
				const c = aw.Z - ay.Z
				const d = b * b + c * c

				if d > 36 then
					az = aw
				end
			end

			if ad.face_method == "BodyGyro" then
				local b = ac.Gyro
				if not b or not b.Parent then
					b = Instance.new"BodyGyro"					ac.Gyro = b

					b.D = 0
					b.P = 5000
					b.Parent = ax
				end

				
if az or ad.face_direction then
					const c = if az
						then az
						else ay + (aq[ad.face_direction_dir] or aq.North)

					ac.Humanoid.AutoRotate = false
					b.MaxTorque = Vector3.new(0, math.huge, 0)
					b.CFrame = CFrame.new(ay, c)
				else
					ac.Humanoid.AutoRotate = true
					b.MaxTorque = Vector3.new(0, 0, 0)
				end
			elseif (az or ad.face_direction) and os.clock() >= at then
				const b = if az
					then Vector3.new(az.X - ay.X, 0, az.Z - ay.Z).Unit
					else aq[ad.face_direction_dir] or aq.North
				
const c = ax.Position
				const d = c - b * 12 + Vector3.new(0, 8, 0)
				

				ai(true)
				const e = workspace.CurrentCamera
				e.CFrame = CFrame.lookAt(d, c)
			end
		else
			as = false
			ac.StopDig = nil
			const au = ac.Gyro

			if au then
				ac.Humanoid.AutoRotate = true
				au:Destroy()
				ac.Gyro = nil
			else
				ai(false)
			end
		end
	end
end

return function(as)
	if as and not ae.Get"face"then
		ae.Add("face", ar)
	elseif
		not as
		and not ad.face_balloons
		and not ad.face_gballoons
		and not ad.face_bubbles
		and not ad.face_gbubbles
		and not ad.face_blooms
		and not ad.face_center
		and not ad.face_direction
		and not ad.face_fires
	then
		ae.Cancel"face"		
ai(false)

		ac.StopDig = false
		const at = ac.Gyro

		if at then
			ac.Humanoid.AutoRotate = true
			at:Destroy()
			ac.Gyro = nil
		end
	end
end
end a.aJ=function()local ab=a.cache.aJ if not ab then ab={c=aa()}a.cache.aJ=ab end return ab.c end end do local function aa()a.a()

const ac = a.f()
const ad = a.h().State
const ae = a.b()
.LocalPlayer

const af = a.v()const ag = af.List

const ah = af.Items.Mark
const ai = af.Items.PreciseMark

const aj = "http://www.roblox.com/asset/?id=8173559749"
const ak = a.d()
.Events

const al = getconnections(ak.StationEvent.OnClientEvent)[1].Function
local am
const function an(ao, ap, ...)	
if ap == "Spawn" then
		if not ad.hide_marks then
			am(ao, ap, ...)
		end

		const aq = ao 		
const ar = aq.Model
		const as = aq.Id

		if aq.Targets then
			local at = false
			for au, av in aq.Targets do
				if av == ae then
					at = true
					break
				end
			end

			if not at then
				return
			end
		end

		const at = ar:WaitForChild("Base", 1)
		if not at or not at:IsA"Part"or not ac.Active then
			return
		end

		ah[as] = {
			Position = at.Position,
			Radius = aq.Radius,
		}

		const au = ar:WaitForChild("Sign", 1)
		const av = if au then au:WaitForChild("FrontDecal", 1) else nil

		if not av or not av:IsA"Decal"or not ac.Active then
			return
		end

		if av.Texture == aj then
			ai[as] = true
		end
	else
		if ap == "AnimDestroy" then
			const aq = ao 			
const ar = aq.Id

			ah[ar] = nil
			ai[ar] = nil
		end

		if ap == "AnimDestroy" or not ad.hide_marks then
			return am(ao, ap, ...)
		end
	end
end

return function(ao)
	if al then
		const ap = isfunctionhooked(al)

		if not ao then
			if ap then
				restorefunction(al)
				ag[al] = nil
			end

			table.clear(ah)
			table.clear(ai)
		elseif not ap then
			am = hookfunction(al, newcclosure(an))
			ag[al] = true
		end
	end
end
end a.aK=function()local ab=a.cache.aK if not ab then ab={c=aa()}a.cache.aK=ab end return ab.c end end do local function aa()a.a()

const ac = a.g()
const ad = a.h().State

const ae = a.v()
const af = ae.List
const ag = ae.Items.Bloom

const ah = a.d()
.Events
const ai = getconnections(ah.PoppablePlant_Spawn.OnClientEvent)[1].Function
const aj = getconnections(ah.PoppablePlant_Update.OnClientEvent)[1].Function
const ak = getconnections(ah.PoppablePlant_Remove.OnClientEvent)[1].Function

local al local am
local an

const function ao(ap, ...)	
const aq = ad.blooms or ad.quest_near_blooms

	if aq or ad.face_blooms then
		ag[ap.ID] = {
			Position = ap.Pos,
		}

		if aq then
			ac.EnabledTasks.blooms = true
			ac.CancelTask2"blooms"		
end
	end

	if not ad.hide_blooms then
		return al(ap, ...)
	end
end

const function ap(...)	
if not ad.hide_blooms then
		return am(...)
	end
end

const function aq(ar, ...)	
ag[ar] = nil
	return an(ar, ...)
end

return function(ar)
	if ai and aj and ak then
		const as = isfunctionhooked(ai)

		if not ar and not ad.face_blooms then
			if as then
				for at, au in { ai, aj, ak } do
					restorefunction(au)
					af[au] = nil
				end
			end

			table.clear(ag)
		elseif not as then
			al = hookfunction(ai, newcclosure(ao))
			af[ai] = true

			am = hookfunction(aj, newcclosure(ap))
			af[aj] = true

			an = hookfunction(ak, newcclosure(aq))
			af[ak] = true
		end
	end
end
end a.aL=function()local ab=a.cache.aL if not ab then ab={c=aa()}a.cache.aL=ab end return ab.c end end do local function aa()
const ab= {
	["Brown Bear Morph"] = "rbxassetid://1472425802",
	["Panda Bear Morph"] = "rbxassetid://1472580249",
	["Polar Bear Morph"] = "rbxassetid://1472532912",
	["Mother Bear Morph"] = "rbxassetid://2032949183",
	["Black Bear Morph"] = "rbxassetid://1472491940",
	["Science Bear Morph"] = "rbxassetid://1489734171",
	["Gummy Bear Morph"] = "rbxassetid://1837410537",
}

return ab
end a.aM=function()local ab=a.cache.aM if not ab then ab={c=aa()}a.cache.aM=ab end return ab.c end end do local function aa()a.a()

const ac = a.g()
const ad = a.h().State
const ae = a.aM()

const af = a.v()
const ag = af.List
const ah = af.Items

const ai = a.d()
.Events
const aj = getconnections(ai.DupedTokenCreate.OnClientEvent)[1].Function
const ak = getconnections(ai.DupedTokenDestroy.OnClientEvent)[1].Function
const al = getconnections(ai.DupedTokenCharge.OnClientEvent)[1].Function
const am = getconnections(ai.DupedTokenUncharge.OnClientEvent)[1].Function

local an local ao
local ap
local aq

const ar = ah.DupedIdMap
const as = ah.DupedTokens
const at = ah.DupedBear
const au = ah.DupedSmiley

const av = {
	Bucket = at,
	Task = "dupedbear",
}

const aw = {
	Bucket = au,
	Task = "dupedsmiley",
}

const ax = {
	Bucket = as,
	Task = "dupedtokens",
}

const ay= {
	["rbxassetid://5877939956"] = aw,
}

for az, aA in ae do
	ay[aA] = av
end

const function az(aA)	
if ad.duped_tokens or ad.quest_duped_tokens then
		const aB = ay[aA.Icon] or ax
		const aC = aB.Bucket

		const aD = aB.Task
		const aE = aA.ID

		const b = os.clock()
		const c = b + (aA.EndTime - workspace.ServerTime.Value)
		const d = if aB == ax then string.match(aA.Icon, "%d+") else nil

		const e= {
			Position = aA.Pos,
			Icon = aA.Icon,
			IconId = d,
			Start = b,
			End = c,
			Bucket = aC,
		}

		aC[aE] = e
		ar[aE] = e
		ac.EnabledTasks[aD] = true

		if aB ~= ax then
			task.delay(c - b - 4, function()
				ac.CancelTask2(aD)
			end)
		else
			ac.CancelTask2(aD)
		end
	end

	if not ad.hide_duped_tokens then
		return an(aA)
	end
end

const function aA(aB, aC)	
const aD = ar[aB]

	if aD then
		ar[aB] = nil
		const aE = aD.Bucket
		aE[aB] = nil
	end

	return ao(aB, aC)
end

const function aB(aC)	
const aD = ar[aC]

	if aD and not aD.ChargeStart then
		aD.ChargeStart = os.clock()
	end

	if not ad.hide_duped_tokens then
		return ap(aC)
	end
end

const function aC(aD)	
const aE = ar[aD]

	if aE then
		aE.ChargeStart = nil
	end

	if not ad.hide_duped_tokens then
		return aq(aD)
	end
end

return function(aD)
	if aj and ak and al and am then
		const aE = isfunctionhooked(aj)

		if not ad.duped_tokens and not ad.quest_duped_tokens then
			ac.EnabledTasks.dupedsmiley = nil
			ac.EnabledTasks.dupedbear = nil
			ac.EnabledTasks.dupedtokens = nil
		end

		if not aD then
			if aE then
				for b, c in { aj, ak, al, am } do
					restorefunction(c)
					ag[c] = nil
				end
			end

			table.clear(ar)
			table.clear(as)
			table.clear(at)
			table.clear(au)
		elseif not aE then
			an = hookfunction(aj, newcclosure(az))
			ag[aj] = true

			ao = hookfunction(ak, newcclosure(aA))
			ag[ak] = true

			ap = hookfunction(al, newcclosure(aB))
			ag[al] = true

			aq = hookfunction(am, newcclosure(aC))
			ag[am] = true
		end
	end
end
end a.aN=function()local ab=a.cache.aN if not ab then ab={c=aa()}a.cache.aN=ab end return ab.c end end do local function aa()a.a()

const ac = a.au()
const ad = a.g()

const ae = a.h()
const af = ae.State

const ag = a.f()
const ah = ag.Context

const ai = a.d()
const aj = ai.SecureCall

const ak = ai.LocalCollect
const al = ai.ClickManager

const function am(an)
	ah.Cancelled = true

	if type(an) == "boolean" then
		ad.Cancel("sprinklers", an, ag.Task2, "Cancelled2", true)
	end

	if an and not ac.Get"autodig"then
		ac.Add("autodig", function()
			while true do
				if ag.StopDig then
					task.wait(0.1)
					continue
				end

				aj(ak.Run, al)
				const ao = aj(ak.GetCollectorCooldown, al)
				task.wait(ao)
			end
		end)
	elseif not an then
		ac.Cancel"autodig"	
end
end

ae.OnChange("autofarm", am)
am(af.autofarm)

return true
end a.aO=function()local ab=a.cache.aO if not ab then ab={c=aa()}a.cache.aO=ab end return ab.c end end do local function aa()a.a()

const ac = a.h().State

const ad = a.f()
const ae = ad.Context

const af = a.g()
const ag = af.EnabledTasks
const ah = af.Queue
const ai = af.Fallback

const aj = a.d()
.IsPlayerFrozen
const ak = a.au()

const al = a.b()
const am = al.LocalPlayer
const an = al.RunService

const ao = 1
const ap= {}

const function aq(ar)	for as, at in ar do
		if ae[at] then
			return true
		end
	end

	return false
end

const function ar()	
return ad.Active and ac.autofarm and ad.Humanoid.Health > 0
end

const function as(at, au)	
ae.Cancelled = nil
	ae.Cancelled2 = nil

	if au then
		ad.Task2 = at
		const av = af.Priorities.movetofield

		if av and at.Priority > av then
			ad.Status = "farm"
		end
	else
		ad.Task1 = at
		ad.Task2 = nil
	end

	const av, aw = xpcall(at.FN, function(av)
		return debug.traceback(tostring(av), 2)
	end, ae)
	ad.Status = nil

	if au then
		ad.Task2 = nil
		ae.Priority = nil
	end

	if av then
		return aw
	end

	const ax = os.clock()
	const ay = ap[at.Name]

	if not ay or ax - ay >= ao then
		ap[at.Name] = ax

		const az = ad.Notify		
az(`Task Error: {at.Name}`, tostring(aw), { Type = "error", Persistent = true })
	end

	return nil
end

const function at()	
for au, av in ai do
		if not ar() or ae.Cancelled then
			return false
		end

		if
			ag[av.Name]
			and not (av.SkipConditions and aq(av.SkipConditions))
			and not as(av, true)
		then
			return false
		end
	end
	return true
end

const function au(av)	
table.clear(ae)

	if av then
		for aw, ax in av do
			ae[aw] = ax
		end
	end

	return at()
end

const function av()
	ak.Add("farm", function()
		while an.Heartbeat:Wait() do
			if ad.Humanoid.Health == 0 then
				am.CharacterAdded:Wait()
				task.wait(1)
				continue
			end

			if ar() then
				table.clear(ae)

				for aw, ax in ah do
					if not ar() then
						break
					end

					if
						ag[ax.Name]
						and (ax.Name == "menus" or not aj())
						and not (ax.SkipConditions and aq(ax.SkipConditions))
					then
						
						const ay = as(ax, false)
						if ay == "farm" then at() end
						ad.Task1 = nil
						

						if not ay or ae.Cancelled then
							break
						end
					end
				end
			else
				task.wait(0.05)
			end
		end
	end)
end

return {
	Farm = au,
	Start = av,
}
end a.aP=function()local ab=a.cache.aP if not ab then ab={c=aa()}a.cache.aP=ab end return ab.c end end do local function aa()a.a()

const ac = a.g()

const ad = a.h().State

const ae = a.f()
const af = ae.Context

const ag = a.v().Items
const ah = ag.Sprout

const ai = a.b()
const aj = ai.Lighting
const ak = ai.RunService
const al = ai.LocalPlayer
const am = ai.WaitWhile

const an = a.d()
const ao = an.IsMobReady
const ap = an.Cache

const aq = a.i()
const ar = aq.Find
const as = aq.Set

const at = a.am()
const au = a.al().Pathfind

const av = a.aP().Farm
const aw = a.h()

local ax = 0
local ay
local az

const function aA()
	const aB = aw.GetUpdateEvent"sprouts_left"	
if aB then
		aB(`Amount Left: {ax}`)
	end
end

aw.OnChange("sprouts_amount", function(aB)
	if type(aB) == "number" and aB >= 0 and aB % 1 == 0 then
		ax = aB
		aA()
	end
end)

const function aB()
	local aC = 0
	for aD in ah do
		aC += 1
	end
	return aC
end

const function aC(aD)	
for aE, b in ah do
		if b.Field == aD then
			return true
		end
	end
	return false
end

const function aD(aE, b, c)	
as(b.Field, true)

	while not af.Cancelled and aE.Parent and ak.Heartbeat:Wait() do
		av()
	end

	if af.Cancelled then
		return false
	end

	ag.SproutLooting = true
	af.Priority = 0

	local d = os.clock()
	local e, f

	const g= {
		Loot = true,
	}

	while not af.Cancelled and os.clock() - d < 20 and ak.Heartbeat:Wait() do
		if ae.Humanoid.Health == 0 then
			af.Cancelled = nil
			al.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

		if not c or ad.sprouts_collect then
			if av(g) then
				e = os.clock()
			end

			if e and os.clock() - e > 1.5 then
				break
			end
		end

		if f then
			for h, i in ah do
				if i.Field == b.Field then
					ag.SproutLooting = nil
					ay = h
					az = i

					const j = ae.Console					
j.Status(nil, "Farming", i.RarityName, "Sprout in", i.Field)
					return aD(h, i, true)
				end
			end
		end

		if
			ad.sprouts_plant
			and ad.field == b.Field
			and ax > 0
			and (b.Field ~= "Stump Field" or not ao"StumpSnail")
			and (b.Field ~= "Coconut Field" or not ao"CoconutCrab")
			and (b.Field ~= "Mountain Top Field" or not ag.Mondo)
			and (not ad.sprouts_plant_day and not ad.sprouts_plant_night or ad.sprouts_plant_night and (aj.ClockTime >= 19 or aj.ClockTime <= 5) or ad.sprouts_plant_day and aj.ClockTime < 19 and aj.ClockTime > 5)
			and not aC(b.Field)
		then
			const h = ap()
			const i = h.PlayerActiveTimes["Magic Bean"]
			const j = h.Eggs.MagicBean

			if j and j > 0 and (not i or os.time() - i > 5) then
				ax -= 1
				aA()
				

				an.Event.PlayerActivesCommand{
					Name = "Magic Bean",
				}
				
const k = ae.Console				
k.Log("Planting sprout in", b.Field)

				d = os.clock()
				e = nil
				f = true
			end
		end
	end

	ag.SproutLooting = nil
	return true
end

const function aE()	
const b = ap()
	const c = b.Eggs.MagicBean
	local d = aB()

	if c and c > 0 then
		const e = ae.Console		
e.Status(nil, "Planting sprout in", ad.field)
		as(ad.field)

		if ar(ae.Root.Position) ~= ad.field then
			if not at.GummyLeave() then
				return false
			end

			if not au(ae.FieldPosition, ad.field) then
				return false
			end
		end

		const f = b.PlayerActiveTimes["Magic Bean"]
		if f and os.time() - f < 5 then
			am(function()
				return not af.Cancelled and aB() <= d
			end, 5)

			if af.Cancelled then
				return false
			end

			if aB() > d then
				return true
			end
		end

		ax -= 1
		aA()

		an.Event.PlayerActivesCommand{
			Name = "Magic Bean",
		}
		
am(function()
			return not af.Cancelled and aB() <= d
		end, 5)

		if af.Cancelled then
			return false
		end

		if aB() > d then
			return true
		end
	end

	return true
end

ac.Add("sprouts", function(b)
	if not next(ah) then
		ac.EnabledTasks.sprouts = nil
		return true
	end

	if ay and not ay.Parent then
		ay = nil
		az = nil
		ag.SproutCurrentRarity = nil
	end

	const c = ay ~= nil
	if not c then
		local d
		local e, f
		const g = ae.Root.Position

		for h, i in ah do
			const j = i.Field
			const k = i.Rarity

			if
				(j == ad.field or not ad.sprouts_rarity_bl[i.RarityName])
				and not (
					j ~= ad.field and ad.sprouts_fields_bl[j]
					or j == "Stump Field" and ao"StumpSnail"					
or j == "Coconut Field" and ao"CoconutCrab"					
or j == "Mountain Top Field" and ag.Mondo
				)
			then
				const l = i.Pos
				const m = l.X - g.X
				const n = l.Z - g.Z
				const o = m * m + n * n

				if not e or not f or k > e.Rarity or o < f then
					d = h
					e = i
					f = o
				end
			end
		end

		if d and e then
			ay = d
			az = e
			ag.SproutCurrentRarity = e.Rarity
		end
	end

	const d = ay
	const e = az

	if not d or not e then
		if
			ad.sprouts_plant
			and ax > 0
			and (ad.field ~= "Stump Field" or not ao"StumpSnail")
			and (ad.field ~= "Coconut Field" or not ao"CoconutCrab")
			and (ad.field ~= "Mountain Top Field" or not ag.Mondo)
			and (
				not ad.sprouts_plant_day and not ad.sprouts_plant_night
				or ad.sprouts_plant_night and (aj.ClockTime >= 19 or aj.ClockTime <= 5)
				or ad.sprouts_plant_day and aj.ClockTime < 19 and aj.ClockTime > 5
			)
		then
			return aE()
		end

		return true
	end

	if c then
		
		const f = ae.Console		
f.Status(nil, "Farming", e.RarityName, "Sprout in", e.Field)
	end

	return aD(d, e)
end)
return nil
end a.aQ=function()local ab=a.cache.aQ if not ab then ab={c=aa()}a.cache.aQ=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.v().Items
const af = a.d()
.GetBuffInfo

ab.Add("interrupt", function(ag)
	const ah = ac.FarmingField
	const ai = ac.Root

	if not ah or (ai.Position - ah.Position).Magnitude > 200 then
		return true
	end

	if
		ad.scorching and (ae.Scorching and ae.Scorching >= 26 or af"Scorching Star Aura")
		or ad.pop_star and af"Pop Star Aura"		or ad.gummy_star and af"Gummy Star Aura"	
then
		ag.Passive = true
		return true
	end

	return true
end)
return nil
end a.aR=function()local ab=a.cache.aR if not ab then ab={c=aa()}a.cache.aR=ab end return ab.c end end do local function aa()a.a()

const ac = a.v().Items.Sprout

const ad = a.f()
const ae = ad.Context
const af = a.h().State

const ag = a.d()
const ah = a.am()
const ai = a.i()
const aj = a.aP().Farm

const ak = a.b()
const al = ak.LocalPlayer
const am = ak.Lighting
const an = ak.RunService.Heartbeat
const ao = ak.WaitWhile






const ap= {}
const aq= {}

const ar= {
	Samovar = 10,
	["Snow Machine"] = 10,
	["Treat Dispenser"] = 10,
	["Memory Match"] = 10,

	["Sprout Summoner"] = 15,
	["Mythic Meteor Shower"] = 15,
	["Mega Memory Match"] = 15,
	["Beesmas Feast"] = 15,
	["Strawberry Dispenser"] = 15,
	["Honeyday Candles"] = 15,

	["Glue Dispenser"] = 20,
	["Free Ant Pass Dispenser"] = 20,

	["Sticker Printer"] = 25,
	["Onett's Lid Art"] = 30,
	["Night Memory Match"] = 30,
	["Free Robo Pass Dispenser"] = 30,

	["Extreme Memory Match"] = 35,
	["Coconut Dispenser"] = 35,
}

const as= {
	["Honey Wreath"] = true,
	["Beesmas Feast"] = true,
	["Honeyday Candles"] = true,
	Samovar = true,
	Stockings = true,
	["Onett's Lid Art"] = true,
}

const function at(au, av)	
const aw = ar[au]
	if aw and ad.Bees < aw then
		return false
	elseif au == "Coconut Dispenser" and ag.IsMobReady"CoconutCrab"then
		return false
	elseif
		au == "Night Memory Match"
		and (am.ClockTime < 19 and am.ClockTime > 5 or ad.Humanoid.WalkSpeed > 50)
	then
		return false
	elseif
		(au == "Mythic Meteor Shower" or au == "Free Royal Jelly Dispenser" or au == "Gummy Beacon")
		and not af.cannon
	then
		return false
	end

	local ax	
if au == "Strawberry Dispenser" or au == "Honeyday Candles" then
		ax = "Red HQ Gate"
	elseif au == "Blueberry Dispenser" then
		ax = "Blue HQ Gate"
	end
	if ax and not ag.IsGateOpen(ax, av) then
		return false
	end

	return true
end

const function au(av)	
for aw in af.printer_eggs do
		const ax = aw:gsub(" Egg", ""):gsub(" ", "")
		const ay = av.Eggs[ax] or 0

		if ay > 0 then
			return aw
		end
	end
	return nil
end

const function av(aw, ax, ay)	
if not at(aw, ay) or aw == "Glue Dispenser" and (ay.Eggs.Gumdrops or 0) <= 0 then
		return 30
	end

	const az = workspace:GetServerTimeNow()
	if aw == "Sticker Printer" then
		const aA = ay.SystemTimes.StickerPrinter
		if aA and az - aA < 3600 then
			return 3600 - (az - aA)
		end

		if not au(ay) then
			return 30
		end
	else
		local aA = ap[aw]
		local aB = if not aA then aq[aw] else nil

		if not aA and not aB then
			const aC = ax:FindFirstChild"Cooldown"			
const aD = if not aA then ax:FindFirstChild"PlaytimeCooldown"else nil

			if aC and aC:IsA"NumberValue"then
				const aE = aC.Value
				aA = aE
				ap[aw] = aE
			elseif aD and aD:IsA"NumberValue"then
				const aE = aD.Value
				aB = aE
				aq[aw] = aE
			else
				return 300
			end
		end

		if not aA and not aB then
			return 300
		end

		const aC = ay.ToyTimes[aw]
		if aA and aC and math.floor(az) - aC < aA then
			return aA - (math.floor(az) - aC)
		end

		if aB then
			const aD = ag.StatTools.GetTotalPlaytime(ay, true)
			if not aD then
				return 30
			end

			const aE = ay.ToyPlaytimes
			const b = aD - (aE and aE[aw] or 0)

			if b < aB then
				return aB - b
			end
		end
	end

	const aA, aB = ag.Button("Toys", true, al, ax)
	return if aA and aB ~= "Red" then 0 else 30
end

const function aw(ax)	
	
const ay = if ax == "Snow Machine" then "Blue Flower Field"
		elseif ax == "Honeystorm" then "Clover Field"
		else nil

	if ay then
		ai.Set(ay)
	end

	const az= {
		Loot = true,
		Loot2 = ax ~= "Snow Machine",
		IgnoreMask = true,
		IgnoreMats = true,
		IgnoreConvert = true,
		IgnoreSprinklers = true,
		IgnoreStatus = true,
	}

	if not ay then
		az.Origin = ad.Root.Position
		az.Range = 25

		az.IgnoreField = true
		az.IgnoreFlower = true
		az.IgnorePrio = true
		az.IgnoreHeight = ax ~= "Onett's Lid Art"
	end

	

	const aA = table.clone(ae)
	const aB = os.clock() + (if ay then 35 else 5)

	while not ae.Cancelled and ad.Active and af.autofarm and os.clock() < aB do
		aj(az)
		an:Wait()
	end

	if ae.Cancelled then
		return false
	end

	table.clear(ae)

	for aC, aD in aA do
		ae[aC] = aD
	end

	return true
end

const function ax(ay)
	if ay == "Stockings" then
		return
	end

	const az = tick()
	local aA

	ao(function()
		const aB = debug.getupvalue(ag.CameraCutScenes, 3)
		const aC = if type(aB) == "table" then aB[1] else nil

		if aC and not aC.Completed and aC.StartTick >= az - 1 then
			if ay ~= "Beesmas Feast" or aC.ShowDur == 0.41 then
				aA = aC
				return false
			end
		end

		return not ae.Cancelled
	end, if ay == "Beesmas Feast" then 10 else 5)

	if aA then
		ao(function()
			return not ae.Cancelled and not aA.Completed
		end, 5)
	end
end

const function ay(az, aA, aB)	
const aC = ad.Console	
aC.Status(true, "Doing", az)

	if not ah.Move(aA.Position, az, aB, true) then
		return false
	end

	const aD = ag.Cache()
	const aE = aA.Instance

	if av(az, aE, aD) > 0 then
		return true
	end

	if az == "Sticker Printer" then
		const b = au(aD)
		const c = ag.StickerPrinterAnimator

		if b and not c.IsAnimating then
			aC.Status(nil, "Doing", az, `({b})`)
			ag.Event.StickerPrinterActivate(b)

			ao(function()
				return not ae.Cancelled and not c.IsAnimating
			end, 5)
		end

		return not ae.Cancelled
	end

	const b = az == "Sprout Summoner" and af.sprouts_enabled
	const c= {}

	if b then
		for d in ac do
			c[d] = true
		end
	end

	aC.Status(nil, "Doing", az)
	ag.Button("Toys", false, al, aE)

	const d = ao(function()
		if ae.Cancelled then
			return false
		end
local
d, e =ag.Button("Toys", true, al, aE)
		return e ~= "Red"
	end, 5)

	if ae.Cancelled then
		return false
	end

	if not d then
		
		return true
	end

	if as[az] then
		ax(az)
		return not ae.Cancelled and aw(az)
	elseif az == "Snow Machine" or az == "Honeystorm" then
		return aw(az)
	elseif az:find("Memory Match", 1, true) then
		ao(function()
			return not ae.Cancelled
		end, 2)

		
		return false
	elseif b then
		const e = ao(function()
			if ae.Cancelled then
				return false
			end

			for e in ac do
				if not c[e] then
					return false
				end
			end

			return true
		end, 2)

		return e and not ae.Cancelled
	end
	

	



return true
end

return {
	DoToy = ay,
	GetCooldown = av,
}
end a.aS=function()local ab=a.cache.aS if not ab then ab={c=aa()}a.cache.aS=ab end return ab.c end end do local function aa()a.a()

const ac = a.g()
const ad = a.f()

const ae = a.h()
const af = ae.State

const ag = a.am()
const ah = a.al().GetPath
const ai = a.T()

const aj = a.d()
const ak = a.aS()

local al, am = 0, 0
local an






const ao= {
	["Wealth Clock"] = "wealth_clock",
	Honeystorm = "honeystorm",
	["Sprout Summoner"] = "sprout_summoner",
	["Mythic Meteor Shower"] = "meteor",

	["Beesmas Feast"] = "beesmas_feast",
	["Honeyday Candles"] = "candles",
	["Gingerbread House"] = "gingerbread_house",
	["Onett's Lid Art"] = "onett_lid_art",
	Samovar = "samovar",
	Stockings = "stockings",
	["Snow Machine"] = "snow_machine",

	["Blueberry Dispenser"] = "dispenser_blueberry",
	["Honey Dispenser"] = "dispenser_honey",
	["Strawberry Dispenser"] = "dispenser_strawberry",
	["Treat Dispenser"] = "dispenser_treat",
	["Coconut Dispenser"] = "dispenser_coconut",
	["Free Ant Pass Dispenser"] = "dispenser_antpass",
	["Free Robo Pass Dispenser"] = "dispenser_robopass",
	["Free Royal Jelly Dispenser"] = "dispenser_royaljelly",
	["Glue Dispenser"] = "dispenser_glue",

	["Memory Match"] = "memorymatch_basic",
	["Mega Memory Match"] = "memorymatch_mega",
	["Night Memory Match"] = "memorymatch_night",
	["Extreme Memory Match"] = "memorymatch_extreme",
	["Winter Memory Match"] = "memorymatch_winter",
	["Sticker Printer"] = "printer",

	
	
	
	
}

const ap = {
	["Wealth Clock"] = ao["Wealth Clock"],
}

const function aq(ar, as)	
const at = {}
	local au = 300
	const av = if as then ap else ao

	for aw, ax in av do
		if not ae.Values[ax] then
			continue
		end

		const ay = workspace.Toys:FindFirstChild(aw)
		const az = if ay then ay:FindFirstChild"Platform"else nil
		const aA = if az and az:IsA"BasePart"then az else nil

		if ay and aA then
			const aB = ak.GetCooldown(aw, ay, ar)
			if aB > 0 then
				au = math.min(au, aB)
			else
				at[aw] = {
					Instance = ay,
					Position = aA.Position,
				}
			end
		end
	end

	return at, au
end

const function ar(as)	
const at = ad.Root.Position
	local au	
local av = math.huge

	for aw, ax in as do
		const ay = aw == "Glue Dispenser"
		const az = ay and (at - ax.Position).Magnitude > 500

		if az and not an then
			const aA = workspace.Toys:FindFirstChild"Gummy Bee Claimer"			
const aB = if aA then aA:FindFirstChild"Platform"else nil

			if aB and aB:IsA"BasePart"then
				an = aB
			else
				continue
			end
		end

		const aA = if az and an then assert(an).Position else ax.Position
		const aB = (at - aA).Magnitude

		local aC		
local aD = aB

		if aB > 9 and not (ay and aA == ax.Position) then
			aC = ah(at, aA, af.cannon)

			if not aC then
				as[aw] = nil
				continue
			end

			aD = 0
			local aE = at

			for b, c in aC do
				aD += (c.Position - aE).Magnitude
				aE = c.Position
			end
		end

		if aw == "Night Memory Match" then
			return {
				Name = aw,
				Waypoints = aC,
			}
		end

		if aD < av then
			const aE= {
				Name = aw,
				Waypoints = if ay then nil else aC,
			}

			av = aD
			au = aE
		end
	end

	return au
end

ac.Add("toys", function(as, at)
	const au = as.NoInterrupt == true or at == true
	const av = if au then am else al

	if os.clock() < av then
		return true
	end

	const aw = aj.Cache()
	const ax, ay = aq(aw, au)

	while next(ax) and not as.Cancelled do
		const az = (ad.Root.Position - ai.GummyBearShop).Magnitude < 500
		if az and not ax["Glue Dispenser"] and not ag.GummyLeave() then
			return false
		end

		const aA= if az and ax["Glue Dispenser"]
			then { Name = "Glue Dispenser" }
			else ar(ax)

		if not aA then
			break
		end

		const aB = ax[aA.Name]
		const aC = aA.Name
		ax[aC] = nil

		if not ak.DoToy(aC, aB, aA.Waypoints) then
			return false
		end
	end

	if as.Cancelled then
		return false
	end

	if au then
		am = os.clock() + ay
	else
		al = os.clock() + ay
	end

	return true
end, nil, { "Passive" })

const function as()
	al, am = 0, 0
	ac.Cancel("toys", af.toys_enabled, ad.Task1, "Cancelled", true)
end

as()
ae.OnChange("toys_enabled", as)
ae.OnChange("printer_eggs", as)

for at, au in ao do
	ae.OnChange(au, as)
end

return nil
end a.aT=function()local ab=a.cache.aT if not ab then ab={c=aa()}a.cache.aT=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h().State
const ad = a.i()
const ae = a.f()

ab.Add("setfield", function()
	const af = ac.field

	if af ~= ae.FieldName then
		ad.Set(af, true, true)
	end

	const ag = ae.Console	
ag.Status(true, `Farming {af}`)
	return "farm"
end)

ab.EnabledTasks.setfield = true
return true
end a.aU=function()local ab=a.cache.aU if not ab then ab={c=aa()}a.cache.aU=ab end return ab.c end end do local function aa()a.a()

const ac = a.g()
const ad = a.h().State

const ae = a.d()
const af = ae.Cache

const ag = a.T()
const ah = a.O()
.Run
const ai = a.i().Find
const aj = a.an()
.Equip
const ak = a.am().Move

const al = a.f()
const am = al.Context

const an = a.b()
const ao = an.WaitWhile
const ap = an.RunService
const aq = an.LocalPlayer

local ar const function as()	const at = aq.CoreStats.Pollen.Value
	const au = aq.CoreStats.Capacity.Value
	const av = at / au * 100

	if ad.convert_wait then
		const aw = ad.convert_honey_at

		if not ar and av >= math.min(aw, 95) then
			ar = os.clock()
		elseif av < aw then
			ar = nil
		end
	end

	return av
end

const function at()
	al.Humanoid.Health = 0
	aq.CharacterAdded:Wait()
	task.wait(1)
end

const function au(av)	
const aw = aq.SpawnPos.Value.Position
	const ax = al.Root

	const ay = workspace:GetServerTimeNow()
	const az = av.Whirligig
	
if (not az or ay - az > 180) and (aw - ax.Position).Magnitude > 9 then
		ae.Event.PlayerActivesCommand{
			Name = "Whirligig",
		}
		
const function aA()
			if am.Cancelled or am.Cancelled2 then
				return false
			end

			const aB = aw.X - ax.Position.X
			const aC = aw.Z - ax.Position.Z
			const aD = aB * aB + aC * aC
			return aD >= 81
		end

		if not ao(aA, 4) or am.Cancelled or am.Cancelled2 then
			return false
		end
	end

	return true
end

const function av()	
if ad.convert_balloon_bag then
		return true
	elseif not ad.convert_balloon_bloat then
		return false
	end

	const aw = ae.GetBuffTile"Bubble Bloat"	
const ax = if aw then aw.Obj:FindFirstChild"BG"else nil
	const ay = if ax then ax:FindFirstChild"Bar"else nil
	return ay ~= nil and ay:IsA"Frame"and ay.Size.Y.Scale > 0.8
end

const function aw(
	ax,
	ay,
	az,
	aA
)	
if
		not (ad.convert_honey and ay >= ad.convert_honey_at)
		or ae.GetBuffInfo"Festive Blessing"	
then
		return false
	end

	const aB = ad.convert_snowflake
		and ay >= ad.convert_snowflake_at
		and (not ax.Snowflake or az - ax.Snowflake> 3)

	const aC = ad.convert_coconut_stand
		and ay >= ad.convert_coconut_stand_at
		and (not ax.Coconut or az - ax.Coconut> 10)

	const aD = al.FieldName
	if not (aB or aC) or not aD or ai(aA.Position) ~= aD then
		return false
	end

	if aB and not ae.GetBuffInfo"Cool Breeze"then
		ae.Event.PlayerActivesCommand{ Name = "Snowflake" }		
return true
	end

	if aC then
		ae.Event.PlayerActivesCommand{ Name = "Coconut" }		
return true
	end

	return false
end

const function ax(ay, az, aA)	
if
		ay
		and ad.convert_honey_mask
		and not az:FindFirstChild"Honey Mask"		
and not aj"Honey Mask"	
then
		return "restart"
	end

	if ad.convert_reset then
		at()
	elseif ay and ad.convert_instant and ad.convert_allowed_instants.Whirligig then
		au(aA or af().PlayerActiveTimes)
	end

	return "balloon"
end

const function ay(az, aA)	
if am.Cancelled or am.Cancelled2 then
		return nil
	end

	const aB = as()
	const aC = if az then af().PlayerActiveTimes else nil
	const aD = workspace:GetServerTimeNow()

	if aC then
		const aE = aC["Micro-Converter"]
		const b = aC.Coconut
		
if aE and aD - aE < 5 or b and aD - b < 10 then
			return nil
		end
	end

	const aE = al.Character
	const b = al.Root

	if aC and aw(aC, aB, aD, b) then
		return nil
	end

	if
		az
		and (
			ad.pop_star and (ae.GetBuffInfo"Pop Star Aura"or ae.GetBuffInfo"Tidal Surge")
			or ad.scorching and ae.GetBuffInfo"Scorching Star Aura"			
or ad.gummy_star and ae.GetBuffInfo"Gummy Star Aura"			
or ae.GetBuffInfo"Festive Blessing"		
)
	then
		return nil
	end

	

	







if aA and aB > 0 then
		return "honey"
	end

	const c = if ad.convert_balloon then af"HiveBalloon"else nil

	if aA and c and av() then
		return "balloon"
	end

	if c then
		const d = ae.GetBuffInfo"Balloon Blessing"		
if not d or 3600 - (aD - d) <= ad.convert_balloon_at * 60 then
			return ax(az, aE, aC)
		end
	end

	if ad.convert_wait and (not ar or os.clock() - ar < ad.convert_wait_time) then
		return nil
	end

	if
		(c or ad.convert_honey)
		and aB >= ad.convert_honey_at
		and (
			not ad.convert_field
			or ar == 0
			or al.FieldName and ai(b.Position) == al.FieldName
			or (b.Position - ag.MasterRoomShop).Magnitude < 20
		)
	then
		if c and av() then
			return ax(az, aE, aC)
		end

		if ad.convert_honey and not ae.GetBuffInfo"Festive Blessing"then
			if ad.convert_reset then
				at()
			end

			return "honey"
		end
	end

	return nil
end

local az

ac.Add("convert", function(aA, aB)
	if not az then
		az = aq.Honeycomb.Value
	end

	if not az or (not aB and not ad.convert_honey and not ad.convert_balloon) then
		return true
	end

	const aC = az.Phase
	const aD = az.Platform.Value
	const aE = ay(true, aC.Value ~= "Idle")

	if not aE and not aB then
		return true
	elseif aE == "restart" then
		return false
	end

	const b = al.Console	
b.Status(true, "Converting", if aB then "honey for rbc" else aE)

	while ay(nil, true) and ap.Heartbeat:Wait() do
		if not ak(aq.SpawnPos.Value.Position, "Hive") then
			return false
		end

		

		


if ad.convert_balloon and ad.convert_enzymes and af"HiveBalloon"then
			ah(aA, { Skip = true, Enzymes = true })
		end

		if ad.convert_cool_breeze and not ae.GetBuffInfo"Cool Breeze"then
			const c = af().PlayerActiveTimes
			const d = workspace:GetServerTimeNow()

			if not c.Snowflake or d - c.Snowflake> 3 then
				ae.Event.PlayerActivesCommand{
					Name = "Snowflake",
				}			
end
		end

		if aD and aC.Value == "Idle" then
			ae.Button("Hives", nil, aq, aD)

			ao(function()
				return aC.Value == "Idle"
			end, 2)

			if aC.Value == "Idle" then
				b.Error"Failed to press convert button"			
end
		end

		if ad.convert_festive_gift then
			
		end

		ao(function()
			return not am.Cancelled
		end, 1)
	end

	ao(function()
		return not am.Cancelled
	end, 5)

	return not am.Cancelled
end, true, { "ComboField", "IgnoreField", "IgnoreConvert" })

ac.EnabledTasks.convert = true
return nil
end a.aV=function()local ab=a.cache.aV if not ab then ab={c=aa()}a.cache.aV=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.an()
.Equip

const ad = a.f()
const ae = a.h().State

ab.Add("mask", function(af)
	const ag = ae.convert_default_mask
	const ah = ad.Character

	const ai = not ah:FindFirstChild(ag) and not ac(ag)
	return not ai
end, true, { "ComboField", "IgnoreMask" })
return nil
end a.aW=function()local ab=a.cache.aW if not ab then ab={c=aa()}a.cache.aW=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.am()
const ae = a.al().Pathfind
const af = a.i()

ab.Add("movetofield", function(ag)
	const ah = ac.Root
	const ai = ah.Position

	const aj = ac.FieldName
	local ak = ac.FieldPosition

	if not aj or not ak then
		return false
	end

	if af.Find(ai) == aj then
		return true
	end

	if not ad.GummyLeave() then
		return false
	end

	if aj == "Coconut Field" then
		ak += Vector3.new(0, 0, -10)
	end

	if not ae(ak, aj) then
		return false
	end

	return af.Find(ah.Position) == aj
end, true, { "IgnoreField" })

ab.EnabledTasks.movetofield = true
return nil
end a.aX=function()local ab=a.cache.aX if not ab then ab={c=aa()}a.cache.aX=ab end return ab.c end end do local function aa()a.a()


return function(ac)	
const ad = ac.Avoid or {}
	ac.Avoid = ad

	ac.IgnoreMask = true
	ac.IgnoreMats = true
	ac.IgnoreConvert = true
	ac.IgnoreSprinklers = true
	ac.IgnoreAvoidMobs = true
	ac.IgnoreStatus = true

	return ad
end
end a.aY=function()local ab=a.cache.aY if not ab then ab={c=aa()}a.cache.aY=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.v().Items

const af = a.O()
.Run
const ag = a.aY()

local ah
ab.Add("avoidmondo", function(ai)
	if ac.FieldName ~= "Mountain Top Field" then
		ah = nil
		return true
	end

	const aj = ae.Mondo
	if not aj then
		ab.EnabledTasks.avoidmondo = nil
		ah = nil
		return true
	end

	if not ah or not ah.Parent then
		const ak = aj:FindFirstChild"HumanoidRootPart"		
ah = if ak and ak:IsA"BasePart"then ak else nil
	end

	if not ah then
		return true
	end

	const ak = if ad.stingers then ad.stingers_wl["Mondo Chick"] else nil
	const al = if ad.starsaw then ad.starsaw_wl["Mondo Chick"] else nil

	if ak or al then
		af(ai, {
			Skip = true,
			Stingers = ak,
			StarSaw = al,
		})
	end

	const am = ag(ai)
	am[ah] = 40

	ai.Range = nil
	return true
end, true, { "IgnoreField" })
return nil
end a.aZ=function()local ab=a.cache.aZ if not ab then ab={c=aa()}a.cache.aZ=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h().State
const ad = a.v().Items
const ae = a.b()
.LocalPlayer

const af = a.O()
.Run
const ag = a.aY()

local ah
ab.Add("avoidsnail", function(ai)
	const aj = ad.StumpSnail

	if not aj then
		ab.EnabledTasks.avoidsnail = nil
		ah = nil
		return true
	end

	if ah and not ah.Parent then
		ah = nil
	end

	if not ah then
		const ak = aj:FindFirstChild"Target"		const al = aj:FindFirstChild"HumanoidRootPart"
		
if al and al:IsA"BasePart"and ak and ak:IsA"ObjectValue"then
			const am = ak.Value

			if am and am.Name == ae.Name then
				ah = al
			end
		end
	end

	if not ah then
		return true
	end

	local ak = if ac.stingers then ac.stingers_wl["Stump Snail"] else nil
	local al = if ac.starsaw then ac.starsaw_wl["Stump Snail"] else nil

	if ak or al then
		af(ai, {
			Skip = true,
			Stingers = ak,
			StarSaw = al,
		})
	end

	const am = ag(ai)
	am[ah] = 25

	ai.Range = nil
	return true
end, true, { "IgnoreField" })
return nil
end a.a_=function()local ab=a.cache.a_ if not ab then ab={c=aa()}a.cache.a_=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items
const ae = a.aY()

ab.Add("avoidvicious", function(af)
	const ag = ad.Vicious

	if not ag then
		ab.EnabledTasks.avoidvicious = nil
		return true
	end

	if ag.Field ~= ac.FieldName then
		return true
	end

	const ah = ae(af)
	for ai, aj in ad.Avoid do
		ah[ai] = aj
	end

	af.Origin = ag.Root.Position
	af.Range = 30

	local ai = workspace.Particles.WTs:FindFirstChild"WaitingThorn"	
if ai and ai:IsA"BasePart"then
		af.Loot = true
		af.Origin = ai.Position + Vector3.new(0, 0, 5)
		af.Range = 6
	end

	return true
end, true, { "IgnoreField" })
return nil
end a.a0=function()local ab=a.cache.a0 if not ab then ab={c=aa()}a.cache.a0=ab end return ab.c end end do local function aa()a.a()

const ac = a.g()
const ad = a.f()

const ae = a.aY()
const af = a.v().Items.Aphid

local ag
local ah

ac.Add("avoidaphid", function(ai)
	if ag and not ag.Parent then
		ag = nil
		ah = nil
	end

	if not ag then
		for aj, ak in af do
			if ak.Field == ad.FieldName then
				ag = aj
				ah = ak
				break
			end
		end
	end

	const aj = ag
	const ak = ah

	if not aj or not ak then
		return true
	end

	const al = ae(ai)
	al[ak.Root] = 20

	ai.Origin = ak.Root.Position
	ai.Range = 60

	return true
end, true, { "IgnoreField" })
return nil
end a.a1=function()local ab=a.cache.a1 if not ab then ab={c=aa()}a.cache.a1=ab end return ab.c end end do local function aa()

return nil
end a.a2=function()local ab=a.cache.a2 if not ab then ab={c=aa()}a.cache.a2=ab end return ab.c end end do local function aa()a.a()


return function(ac, ad, ae)	
const af, ag, ah = ad.X, ad.Y, ad.Z
	const ai = ae.X - af
	const aj = ae.Y - ag
	const ak = ae.Z - ah

	const al = ai * ai + aj * aj + ak * ak
	

	for am, an in ac do
		const ao = if typeof(am) == "Vector3" then am else am.Position
		const ap = an * an

		
		const aq, ar, as = ao.X - af, ao.Y - ag, ao.Z - ah

		
		const at, au, av = aq - ai, ar - aj, as - ak
		if at * at + au * au + av * av < ap then return true end

		
		const aw = aq * aq + ar * ar + as * as
		if aw <= ap then continue end

		
		const ax = aq * ai + ar * aj + as * ak

		if ax > 0 and ax < al then
			const ay = ax / al

			const az = aq - ai * ay
			const aA = ar - aj * ay
			const aB = as - ak * ay

			if az * az + aA * aA + aB * aB < ap then
				return true
			end
		end
	end

	return false
end
end a.a3=function()local ab=a.cache.a3 if not ab then ab={c=aa()}a.cache.a3=ab end return ab.c end end do local function aa()a.a()

const ac = a.f()
const ad = a.b()
.RunService

return function(
	ae,
	af,
	ag,
	ah,
	ai)	
const aj, ak = ac.Root, ac.Humanoid
	local al = aj.Position

	const am = os.clock()
	local an = 0

	while true do
		if ae.Cancelled or ae.Cancelled2 or not af[ag] then
			return false
		end

		const ao = aj.Position
		const ap = ag.X - ao.X
		const aq = ag.Z - ao.Z
		const ar = ap * ap + aq * aq

		if ar < ah then
			break
		end

		ak:Move(Vector3.new(ap, 0, aq).Unit, false)
		const as = ad.PreRender:Wait()

		const at = aj.Position
		const au = at - al

		if os.clock() - am > 0.2 and au:Dot(au) < 0.01 then
			an += as
			if an > 0.1 then
				return true
			end
		else
			al = at
			an = 0
		end
	end

	while not ae.Cancelled and not ae.Cancelled2 and af[ag] do
		if ai then
			ak:Move(Vector3.zero, false)
			ad.PreRender:Wait()
		else
			ad.Heartbeat:Wait()
		end
	end

	return true
end
end a.a4=function()local ab=a.cache.a4 if not ab then ab={c=aa()}a.cache.a4=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.v().Items.ComboCoconut

const af = a.aI()
const ag = a.a3()

const ah = a.d()
.GetBuffInfo
const ai = a.a4()

ab.Add("combo", function(aj, ak)
	if not next(ae) then
		ab.EnabledTasks.combo = nil
		return true
	end

	
	const al = ac.FieldName
	if not al then return false end
	

	if ad.combo_amount < 100 then
		const am, an = ah"Coconut Combo"
		if am and an and os.time() - am < 10 and an >= ad.combo_amount then
			return true
		end
	end

	const am = ac.Humanoid.WalkSpeed
	const an = ac.Root.Position

	const ao = os.clock()
	local ap

	for aq, ar in ae do
		if af(aq, ar, ae, aq) ~= al then
			continue
		end

		if ak then
			print("background combo", aq, ar.End - ao)
			const as = aq.X - an.X
			const at = aq.Z - an.Z
			const au = as * as + at * at

			const av = math.sqrt(au) / am
			const aw = ao + av

			if ar.End - aw > 1 then
				continue
			end
		end

		if aj.Avoid and ag(aj.Avoid, an, aq) then
			continue
		end

		ap = aq
		break
	end

	if not ap then
		return true
	end

	return ai(aj, ae, ap, 64, ak)
end, true, { "Loot", "NoWait" })
return nil
end a.a5=function()local ab=a.cache.a5 if not ab then ab={c=aa()}a.cache.a5=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.g()
const ad = a.h().State
const ae = a.i()

const af



= {}

ac.Add("follow", function(ag)
	if not af.Field or not af.Following then
		const ah = workspace:FindFirstChild(ad.follow)
		const ai = if ah then ah:FindFirstChild"HumanoidRootPart"else nil
		const aj = if ai and ai:IsA"BasePart"then ae.Find(ai.Position) else nil

		if aj and aj ~= af.Field and not ad.follow_fields_bl[aj] then
			af.Field = aj
		end
	end

	const ah = af.Field
	if ah then
		if not ad.follow_sprinkler_only or ab.SprinklersField ~= ah then
			if ah ~= ab.FieldName then
				ae.Set(ah, true)
			end

			const ai = ab.Console			
ai.Status(true, "Following player in", ah)

			return "farm"
		elseif ad.follow_sprinkler_only then
			ag.IgnoreSprinklers = true
		end
	end

	return true
end)

return af
end a.a6=function()local ab=a.cache.a6 if not ab then ab={c=aa()}a.cache.a6=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()
const ad = a.h().State
const ae = a.a6()

const af = a.Z()
const ag = a.am().FarmParticle

const ah = a.d()
const ai = ah.Event
const aj = ah.Cache

const ak= {
	["Silver Soakers"] = {
		Vector3.new(-12, 0, -12),
		Vector3.new(12, 0, 12),
	},
	["Golden Gushers"] = {
		Vector3.new(12, 0, -12),
		Vector3.new(-16, 0, -12),
		Vector3.new(0, 0, 12),
	},
	["Diamond Drenchers"] = {
		Vector3.new(-16, 0, 0),
		Vector3.new(16, 0, 0),
		Vector3.new(0, 0, 16),
		Vector3.new(0, 0, -16),
	},
}

ab.Add("sprinklers", function(al)
	const am = ac.FieldName
	const an = ac.FieldPosition

	if not am or not an then
		return true
	end

	if ac.SprinklersField == am or ae.Field ~= am and ad.follow_sprinkler_only then
		return true
	end

	const ao = aj().EquippedSprinkler
	local ap
	
if al.OneSprinkler and al.Origin then
		ap = { al.Origin }
	elseif ao == "The Supreme Saturator" or ao == "Basic Sprinkler" then
		ap = { an }
	else
		
		const aq = if ao then ak[ao] else nil
		if not aq then return true end
		

		ap = {}
		for ar, as in aq do
			ap[ar] = an + as
		end
	end

	const aq = #ap
	for ar, as in ap do
		if al.Cancelled or al.Cancelled2 or not ag(as, 4) then
			return false
		end

		task.wait(0.1)
		if ar > 1 then
			af.Jump()
			task.wait(0.2)
		end

		af.WaitUntilLanded(ac.Character, ac.Humanoid)
		if al.Cancelled or al.Cancelled2 then
			return false
		end

		ai.PlayerActivesCommand{
			Name = "Sprinkler Builder",
		}
		
if ar < aq then
			task.wait(0.8)
		end
	end

	ac.SprinklersField = am
	return true
end, true, { "ComboField", "Loot", "IgnoreSprinklers" })
return nil
end a.a7=function()local ab=a.cache.a7 if not ab then ab={c=aa()}a.cache.a7=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.O()
.Run

ab.Add("materials", ac, true, { "IgnoreMats" })
return nil
end a.a8=function()local ab=a.cache.a8 if not ab then ab={c=aa()}a.cache.a8=ab end return ab.c end end do local function aa()return function(ab, ac, ad)
	if ac and ad then
		const ae = ab.X - ac.X
		const af = ab.Z - ac.Z
		const ag = ae * ae + af * af

		if ag > ad * ad then
			return false
		end
	end

	return true
end
end a.a9=function()local ab=a.cache.a9 if not ab then ab={c=aa()}a.cache.a9=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items
const ae = ad.Flame

const af = a.aI()
const ag = a.a9()
const ah = a.a3()

const ai = a.h().State
const aj = a.d()
.GetBuffInfo
const ak = a.am().FarmParticle

const al = 15
const am = al * al

ab.Add("xflame", function(an)
	const ao = ac.FieldName
	const ap = ac.FieldPosition
	const aq = ac.FieldSize

	if not ao or not ap or not aq then
		return false
	end
local ar, as =aj"Scorching Star Aura"	
if not as or ai.scorching_score ~= 0 and as > ai.scorching_score then
		return true
	end

	
	const at, au = aj"Precision"	
const av = at and ai.precise and au == 10 and os.time() - at > 40

	if av then
		
		if ab.EnabledTasks.precise then
			const aw = ad.Precise
			const ax = ad.PreciseCollected

			if not next(aw) then
				ab.EnabledTasks.preciseavoid = nil
				ab.EnabledTasks.precisemaintain = nil
				ab.EnabledTasks.precise = nil
			else
				const ay = ac.Humanoid.WalkSpeed
				const az = ac.Root.Position

				local aA
				local aB, aC

				for aD, aE in aw do
					if aE.Touched or aE.Field ~= ao or ax[aD] then
						continue
					end

					const b = aE.Position
					const c = b.X - az.X
					const d = b.Z - az.Z
					const e = c * c + d * d

					if aE.End - os.clock() - 0.5 < e / (ay * ay) then
						continue
					end

					if aC and e >= aC or an.Avoid and ah(an.Avoid, az, b) then
						continue
					end

					aA = aD
					aB = b
					aC = e
				end

				if aB then
					ak(aB, 6, aw, aA, nil, true)
					return false
				end
			end
		end

		
		const aw = ad.Field[ao]
		if not aw then
			return false
		end

		const ax = aw.BuffToken
		const ay = ac.Root.Position

		local az
		local aA, aB

		for aC, aD in ax do
			const aE = aD.Pos
			if aD.Name ~= "Precision" or not an.IgnoreHeight and math.abs(aE.Y - ay.Y) > 6 then
				continue
			end

			const b = aE.X - ay.X
			const c = aE.Z - ay.Z
			const d = b * b + c * c

			if aB and d >= aB or an.Avoid and ah(an.Avoid, ay, aE) then
				continue
			end

			az = aC
			aA = aE
			aB = d
		end

		if aA and not ak(aA, 4, ax, az, true) then
			return true
		end
	end

	const aw = {}

	for ax, ay in ae do
		
		if af(ax, ay, ae, ax) ~= ao
			or not ag(ax, an.Origin, an.Range)
		then
			continue
		end

		aw[ax] = true
	end

	const ax = ac.Root.Position
	const ay = ax.Y

	const az = aq.X * 0.5
	const aA = aq.Z * 0.5

	local aB = 0
	local aC, aD

	for aE = ap.X - az, ap.X + az, 3 do
		for b = ap.Z - aA, ap.Z + aA, 3 do
			local c = 0
			local d = 0

			for e in aw do
				const f = e.X - aE
				const g = e.Z - b
				const h = f * f + g * g

				if h <= am then
					c += 1
					d += h
				end
			end

			if
				(c > aB or aD and c == aB and c > 0 and d < aD)
				and not (an.Avoid and ah(an.Avoid, ax, Vector3.new(aE, ay, b)))
			then
				aD = d
				aB = c
				aC = Vector3.new(aE, 0, b)
			end
		end
	end

	return if aC then ak(aC, 5) else true
end, true, { "Loot" })
return nil
end a.ba=function()local ab=a.cache.ba if not ab then ab={c=aa()}a.cache.ba=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items
const ae = ad.Precise

const af = a.h().State
const ag = a.a3()

const ah = a.am().FarmParticle
const ai = a.b()
.WaitWhile

ab.Add("xflamelineup", function(aj)
	const ak = ac.FieldName
	const al = ac.FieldPosition

	if not ak or not al then
		return false
	end

	const am = ad.XFlame
	const an = ad.Scorching

	
	if
		not am or am < 18
		or not ad.ScorchingActive and (not an or an < af.xflame_tokens)
	then
		return true
	end

	const ao = if am >= 22 then 30 else 40
	aj.Range = ao

	aj.Origin = al
	aj.XFlame = true

	if not ab.EnabledTasks.precise then
		return true
	end

	if not next(ae) then
		ab.EnabledTasks.preciseavoid = nil
		ab.EnabledTasks.precisemaintain = nil
		ab.EnabledTasks.precise = nil
		return false
	end

	
	const ap = ac.Humanoid.WalkSpeed
	const aq = ac.Root.Position

	local ar
	local as, at

	for au, av in ae do
		if av.Field ~= ak then
			continue
		end

		const aw = av.Position
		const ax = aw.X - al.X
		const ay = aw.Z - al.Z
		const az = ax * ax + ay * ay

		if av.End - os.clock() - 0.5 < az / (ap * ap) then
			continue
		end

		if
			at and az >= at
			or az > ao * ao
			or aj.Avoid and ag(aj.Avoid, aq, aw)
		then
			continue
		end

		ar = au
		as = aw
		at = az
	end

	if not as or not ah(as, 6, ae, ar, nil, true) then
		return true
	end

	ai(function()
		return not aj.Cancelled and not aj.Cancelled2 and ar ~= nil and ae[ar] ~= nil
	end, 4)

	return true
end, true, { "Avoid", "Loot", "Range", "Origin" })
return nil
end a.bb=function()local ab=a.cache.bb if not ab then ab={c=aa()}a.cache.bb=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.d()
.GetBuffInfo

const af = a.v().Items
const ag = af.PreciseCollected
const ah = af.PreciseGroup
const ai = af.Precise

const aj = a.a9()
const ak = a.a3()

const al = a.b()
const am = al.LocalPlayer.CoreStats
const an = am.Capacity
const ao = am.Pollen

ab.Add("preciseavoid", function(ap)
	if not next(ai) then
		ab.EnabledTasks.preciseavoid = nil
		ab.EnabledTasks.precisemaintain = nil
		ab.EnabledTasks.precise = nil
		return false
	end

	
	const aq = ac.FieldName
	if not aq then return false end
	

	const ar = ad.convert_precise_stand
		and ao.Value / an.Value * 100 >= ad.convert_precise_stand_at

	if not ad.precise and not ar then
		return true
	end

	const as, at = ae"Precision"
	
	local au = if ad.scorching then ae"Scorching Star Aura"else nil

	
	if au then
		local av = 0
		for aw in af.PreciseMark do
			av += 1
		end

		if av < 3 then
			au = false
		end
	end

	
	const av = as
		and not au
		and ad.precise_mark
		and at == 10
		and os.time() - as < 30

	const aw = ac.Humanoid.WalkSpeed
	const ax = ac.Root.Position

	local ay, az
	local aA, aB

	for aC, aD in ai do
		if aD.Touched or aD.Field ~= aq or ag[aC] then
			continue
		end

		local aE = "Collect"
		if av then
			aE = nil
			local b = 0
			const c = ah[aC]

			for d, e in ah do
				if c == e then
					b += 1
					const f = ai[d]

					if f and not f.Mark and f.Touched then
						aE = "Collect"
					end
				end
			end

			if not aE then
				if b == 3 and aD.Mark then
					aE = "Purple"
				else
					const d = ap.Avoid or {}
					ap.Avoid = d

					d[aD.Position] = 8
				end
			end
		end

		if aE then
			const b = aD.Position
			const c = b.X - ax.X
			const d = b.Z - ax.Z
			const e = c * c + d * d

			if aD.End - os.clock() - 0.5 < e / (aw * aw) then
				continue
			end

			if
				aB and e >= aB
				or ap.XFlame and not aj(b, ap.Origin, ap.Range)
				or ap.Avoid and ak(ap.Avoid, ax, b)
			then
				continue
			end

			ay = aC
			aA = b
			aB = e
			az = aE
		end
	end

	if ay and az and aA then
		ap.Precise = {
			ID = ay,
			Action = az,
			Pos = aA,
		}
	end

	return true
end, true, { "Loot" })
return nil
end a.bc=function()local ab=a.cache.bc if not ab then ab={c=aa()}a.cache.bc=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()
const ad = a.d()
.GetBuffInfo

ab.Add("precisemaintain", function(ae)
	if not ae.Precise then
		return true
	end

	const af, ag = ad"Precision"	if af and ag and ag >= 10 and os.time() - af <= 40 then
		return true
	end

	for ah, ai in ab.Fallback do
		if ai.Name == "precise" then
			ac.Task2 = ai
			return ai.FN(ae)
		end
	end

	return true
end, true, { "Loot" })
return nil
end a.bd=function()local ab=a.cache.bd if not ab then ab={c=aa()}a.cache.bd=ab end return ab.c end end do local function aa()a.a()

const ac = a.f()
const ad = a.a4()
const ae = a.aI()
const af = a.a9()
const ag = a.a3()







const function ah(ai, aj)	
const ak, al = aj.X - ai.X, aj.Z - ai.Z
	return math.sqrt(ak * ak + al * al)
end

const function ai(aj, ak, al)	
return ak < aj.ArriveTime and (not al or aj.EndTime - ak <= 1)
end

const function aj(ak, al, am, an)	
return ak > am or (ak == am and al < an)
end

return function(
	ak,
	al,
	am,
	an,
	ao,
	ap,
	aq,
	ar
)	
const as = math.sqrt(ao)

	while not ak.Cancelled and not ak.Cancelled2 do
		const at = ac.Root.Position
		const au = ac.Humanoid.WalkSpeed

		const av = os.clock()
		const aw = ak.Avoid
		const ax= {}

		for ay, az in al do
			const aA = math.min(az.Start + an, az.End)
			if aA <= av or (ap and not af(ay, ak.Origin, ak.Range)) then
				continue
			end

			if ae(ay, az, al, ay) == am then
				ax[#ax + 1] = { Pos = ay, ArriveTime = aA, EndTime = az.End }
			end
		end

		table.sort(ax, function(ay, az)
			return ay.EndTime < az.EndTime
		end)

		const ay = #ax
		local az, aA, aB = 0, math.huge, math.huge

		const aC = table.create(ay, 1)
		const aD = table.create(ay, 0)
		local aE
		
for b = ay, 1, -1 do
			const c = ax[b]
			const d = c.Pos

			local e = c.EndTime
			local f = 1

			if au > 0 then
				for g = b + 1, ay do
					const h = ax[g]
					if h.ArriveTime <= c.EndTime then
						continue
					end

					const i = 1 + aC[g]
					const j = aD[g]

					if not aj(i, j, f, e) then
						continue
					end

					const k = ah(d, h.Pos)
					const l = c.EndTime + k / au

					if
						not ai(h, l, aq)
						or aw and ag(aw, d, h.Pos)
					then
						continue
					end

					f = i
					e = j
				end
			end

			aC[b] = f
			aD[b] = e

			if aj(az, aA, f, e) then
				continue
			end

			const g = az == f and aA == e
			const h = ah(at, d)

			const i = if h < as
				then av
				elseif au > 0 then av + (h - as + 0.1) / au
				else math.huge

			if
				not ai(c, i, aq)
				or (g and i >= aB)
				or aw and ag(aw, at, d)
			then
				continue
			end

			aE = d
			az = f
			aA = e
			aB = i
		end

		if not aE then
			return true
		end

		if ar then
			ak.Priority = ar
		end

		if not ad(ak, al, aE, ao, aq) then
			return false
		end
	end

	return true
end
end a.be=function()local ab=a.cache.be if not ab then ab={c=aa()}a.cache.be=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Shower
const ae = a.be()

ab.Add("showers", function(af, ag)
	if not next(ad) then
		ab.EnabledTasks.showers = nil
		return true
	end

	
	const ah = ac.FieldName
	if not ah then return false end
	

	return ae(af, ad, ah, 1.75, 25, true, ag)
end, true, { "Loot", "NoWait" })
return nil
end a.bf=function()local ab=a.cache.bf if not ab then ab={c=aa()}a.cache.bf=ab end return ab.c end end do local function aa()a.a()


const ac = 3
const ad = (ac * 2) ^ 2
const ae = 1








const function af(ag, ah, ai)
	ag[ah][ai] = ""
	ag[ai][ah] = ""
end

const function ag(ah, ai)	
const aj = if ai > ac then ai - ac else ai
	const ak = math.floor(aj / ac)
	const al = ah - (ak * ac) * 0.5
	return al, ak + 1
end

const function ah(ai, aj)	
const ak, al, am = aj.X, aj.Y, aj.Z

	for an, ao in ai do
		const ap = ao.X - ak
		const aq = ao.Y - al
		const ar = ao.Z - am

		if ap * ap + aq * aq + ar * ar < ao.RadiusSquared then
			return true
		end
	end

	return false
end

return function(ai, aj, ak)
	const al, am = ag(ai.X, aj.X)
	const an, ao = ag(ai.Z, aj.Z)
	const ap = math.floor(ai.Y - aj.Y * 0.5 + ae)

	const aq= {}
	const ar= {}

	const as= {}
	const at= {}

	if ak then
		for au, av in ak do
			const aw = if typeof(au) == "Vector3" then au else au.Position

			table.insert(at, {
				X = aw.X,
				Y = aw.Y,
				Z = aw.Z,
				RadiusSquared = av * av,
			})
		end
	end

	const au = #at > 0
	local av = 1

	for aw = 1, am do
		const ax = math.floor(al + ac * (aw - 1))
		const ay= {}

		for az = 1, ao do
			const aA = math.floor(an + ac * (az - 1))
			const aB = Vector3.new(ax, ap, aA)

			if not au or not ah(at, aB) then
				const aC = av
				av += 1

				aq[aC] = aB
				ar[aC] = {}
				ay[az] = aC
			end
		end

		as[aw] = ay
	end

	for aw = 1, am do
		const ax = as[aw - 1]
		const ay = as[aw]
		const az = as[aw + 1]

		for aA = 1, ao do
			
			const aB = ay[aA]
			if not aB then continue end
			

			const aC = ay[aA + 1]
			if aC then
				af(ar, aB, aC)
			end

			if az then
				const aD = az[aA]
				if aD then
					af(ar, aB, aD)
				end

				const aE = az[aA + 1]
				if aE then
					af(ar, aB, aE)
				end
			end

			if ax then
				const aD = ax[aA + 1]
				if aD then
					af(ar, aB, aD)
				end
			end
		end
	end

	const aw= {}
	local ax = 0

	for ay = 1, am do
		const az = as[ay]
		const aA = ay == 1 or ay == am

		for aB = 1, ao do
			
			const aC = az[aB]
			if not aC then continue end
			

			if not next(ar[aC]) then
				aq[aC] = nil
				ar[aC] = nil
			elseif aA or aB == 1 or aB == ao then
				ax += 1
				aw[ax] = aC
			end
		end
	end

	for ay = 1, ax - 1 do
		const az = aw[ay]
		const aA = ar[az]
		const aB = aq[az]
		const aC, aD, aE = aB.X, aB.Y, aB.Z

		for b = ay + 1, ax do
			const c = aw[b]

			if not aA[c] then
				const d = aq[c]
				const e = d.X - aC
				const f = d.Y - aD
				const g = d.Z - aE

				if e * e + f * f + g * g < ad then
					af(ar, az, c)
				end
			end
		end
	end

	return aq, ar
end
end a.bg=function()local ab=a.cache.bg if not ab then ab={c=aa()}a.cache.bg=ab end return ab.c end end do local function aa()a.a()

const ac = a.bg()












local ad

const function ae(af, ag, ah, ai)	
if af.FieldPosition ~= ag or af.FieldSize ~= ah then
		return false
	end

	local aj = 0

	if ai then
		for ak, al in ai do
			aj += 1

			if
				af.Avoid[ak] ~= al
				or typeof(ak) ~= "Vector3" and af.Positions[ak] ~= ak.Position
			then
				return false
			end
		end
	end

	return aj == af.AvoidCount
end

return function(af, ag, ah)	
const ai = ad
	if ai and ae(ai, af, ag, ah) then
		return ai
	end

	const aj= {}
	local ak = 0

	if ah then
		for al in ah do
			ak += 1
			if typeof(al) ~= "Vector3" then
				aj[al] = al.Position
			end
		end
	end

	const al, am = ac(af, ag, ah)
	const an = {}

	for ao in al do
		table.insert(an, ao)
	end

	const ao= {
		FieldPosition = af,
		FieldSize = ag,
		Avoid = if ah then table.clone(ah) else {},
		Positions = aj,
		AvoidCount = ak,
		Waypoints = al,
		Connections = am,
		PointIds = an,
	}

	ad = ao
	return ao
end
end a.bh=function()local ab=a.cache.bh if not ab then ab={c=aa()}a.cache.bh=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.am().FarmParticle
const af = a.a3()

const ag = a.v().Items
const ah = ag.Precise
const ai = ag.PreciseCollected

const aj = a.bh()
const ak = a.al().GetPath
const al = a.d()
.GetBuffInfo

const am = a.b()
const an = am.RunService
const ao = am.WaitWhile

const ap = am.LocalPlayer.CoreStats
const aq = ap.Capacity
const ar = ap.Pollen

ab.Add("precise", function(as)
	const at = as.Precise
	if not at then
		return true
	end

	local au = ad.convert_precise_stand
		and ar.Value / aq.Value * 100 >= ad.convert_precise_stand_at

	local av = at.ID
	local aw = at.Pos

	if at.Action == "Purple" then
		const ax = ac.FieldPosition
		const ay = ac.FieldSize

		if not ax or not ay then
			return true
		end

		const az = aj(ax, ay, as.Avoid)
		const aA = ak(ac.Root.Position, aw, nil, az.Waypoints, az.Connections)

		if as.Cancelled or as.Cancelled2 then
			return false
		elseif not aA then
			const aB = ac.Console			aB.Warn"No path to precise found"
			
ai[av] = true
			return false
		else
			for aB, aC in ipairs(aA) do
				if not ae(aC.Position, 4, ah, av) then
					return false
				end
			end

			au = ad.convert_precise_stand
				and ar.Value / aq.Value * 100 >= ad.convert_precise_stand_at

			ai[av] = true

			if au or ad.convert_precise_stand and not al"Scorching Star Aura"then
				as.Priority = ab.Priorities.preciseavoid
				const aB = os.clock() + 4

				while not as.Cancelled and not as.Cancelled2 and ah[av] and os.clock() < aB do
					an.Heartbeat:Wait()
				end
			end

			return true
		end
	elseif au then
		
		const ax = ac.FieldName
		if not ax then return false end
		

		const ay = ac.Root
		const az = ac.Humanoid.WalkSpeed
		const aA = os.clock() + 4

		while aw and os.clock() < aA and an.Heartbeat:Wait() do
			if not ae(aw, 6, ah, av, nil, true) then
				return false
			end

			local aB, aC = 0, 0
			local aD, aE, b

			for c, d in ah do
				aC += 1

				if
					not d.Touched
					and d.Field == ax
					and not ai[c]
					and not (as.Avoid and af(as.Avoid, ay.Position, d.Position))
				then
					const e = d.Position.X - ay.Position.X
					const f = d.Position.Z - ay.Position.Z
					const g = e * e + f * f

					if d.End - os.clock() - 0.5 < g / (az * az) then
						continue
					end

					aB += 1
					if not b or g < b then
						aE = d.Position
						b = g
						aD = c
					end
				end
			end

			if aC > 2 and aB == 0 then
				as.Priority = ab.Priorities.preciseavoid

				ao(function()
					return not as.Cancelled and not as.Cancelled2 and av ~= nil and ah[av] ~= nil
				end, 4)

				return true
			else
				aw = aE
				av = aD
			end
		end
	elseif not ae(aw, 6, ah, av, nil, true) then
		return true
	end

	return true
end, true, { "Loot" })
return nil
end a.bi=function()local ab=a.cache.bi if not ab then ab={c=aa()}a.cache.bi=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items
const ae = ad.DupedSmiley

const af = a.h()
const ag = a.R()
const ah = a.aM()
const ai = a.d()
.GetBuffInfo

const aj = a.aI()
const ak = a.a9()
const al = a.a3()

const am = a.b()
const an = am.RunService

const ao = {
	inspire = "Inspire",
	focus = "Focus",
	red = "Red Boost",
	blue = "Blue Boost",
}

ab.Add("dupedsmiley", function(ap)
	if not next(ae) then
		ab.EnabledTasks.dupedsmiley = nil
		return false
	end

	
	const aq = ac.FieldName
	if not aq then return false end
	

	local ar = true
	if af.State.smiley then
		for as, at in ag do
			const au = at.value

			if au == "morph" then
				for av in ah do
					if ai(av) then
						ar = false
						break
					end
				end

				if not ar then
					break
				end
			elseif au == "love" and not ai"Baby Love"then
				ar = false
				break
			elseif au == "inspire" or au == "focus" or au == "red" or au == "blue" then
				const av = af.Values[`{au}_min`]
				if type(av) ~= "number" then
					continue
				end
local aw, ax =ai(ao[au])
				if not ax or ax < av then
					ar = false
					break
				end
			elseif au == "duped" then
				local av = 0

				for aw, ax in { ad.DupedBear, ad.DupedSmiley, ad.DupedTokens } do
					for ay in pairs(ax) do
						av += 1
					end
				end

				if av < af.State.smiley_duped_min then
					ar = false
					break
				end
			elseif au == "marks" then
				local av = 0

				for aw, ax in { ad.Mark, ad.PreciseMark } do
					for ay in ax do
						av += 1
					end
				end

				if av < af.State.smiley_marks_min then
					ar = false
					break
				end
			end
		end
	end

	const as, at = ac.Root, ac.Humanoid
	const au = as.Position

	local av
	local aw, ax

	for ay, az in ae do
		if not ar and az.End - os.clock() > 6 then
			continue
		end

		const aA = az.Position
		if aj(aA, az, ae, ay) ~= aq then
			continue
		end

		const aB = aA.X - au.X
		const aC = aA.Z - au.Z
		const aD = aB * aB + aC * aC

		if
			ax and aD >= ax
			or ap.XFlame and not ak(aA, ap.Origin, ap.Range)
			or ap.Avoid and al(ap.Avoid, au, aA)
		then
			continue
		end

		av = ay
		aw = az
		ax = aD
	end

	if not aw then
		return true
	end

	const ay = os.clock()
	local az = as.Position
	local aA = 0

	while true do
		if ap.Cancelled or ap.Cancelled2 or av and not ae[av] then
			return true
		end

		const aB = aw.Position.X - au.X
		const aC = aw.Position.Z - au.Z
		const aD = aB * aB + aC * aC

		if aw.ChargeStart or aD < 16 then
			break
		end

		at:Move(Vector3.new(aB, 0, aC).Unit, false)
		local aE = an.PreRender:Wait()

		if os.clock() - ay > 0.2 and (as.Position - az).Magnitude < 0.1 then
			aA += aE
			if aA > 0.1 then
				return true
			end
		else
			az = as.Position
			aA = 0
		end
	end

	while
		not ap.Cancelled
		and not ap.Cancelled2
		and aw.ChargeStart
		and os.clock() - aw.ChargeStart < 1
	do
		an.Heartbeat:Wait()
	end

	return true
end, true, { "Loot" })
return nil
end a.bj=function()local ab=a.cache.bj if not ab then ab={c=aa()}a.cache.bj=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.DupedBear
const ae = a.aM()
const af = a.d()
.GetBuffInfo

const ag = a.aI()
const ah = a.a9()
const ai = a.a3()

const aj = a.b()
const ak = aj.RunService

const al = {}
for am, an in ae do
	al[an] = am
end

ab.Add("dupedbear", function(am)
	if not next(ad) then
		ab.EnabledTasks.dupedbear = nil
		return false
	end

	
	const an = ac.FieldName
	if not an then return false end
	

	const ao, ap = ac.Root, ac.Humanoid
	const aq = ao.Position

	local ar
	local as, at

	for au, av in ad do
		if not av.IconId or av.End - os.clock() > 6 and af(al[av.IconId]) then
			continue
		end

		const aw = av.Position
		if ag(aw, av, ad, au) ~= an then
			continue
		end

		const ax = aw.X - aq.X
		const ay = aw.Z - aq.Z
		const az = ax * ax + ay * ay

		if
			at and az >= at
			or am.XFlame and not ah(aw, am.Origin, am.Range)
			or am.Avoid and ai(am.Avoid, aq, aw)
		then
			continue
		end

		ar = au
		as = av
		at = az
	end

	if not as then
		return true
	end

	const au = os.clock()
	local av = aq
	local aw = 0

	while true do
		if am.Cancelled or am.Cancelled2 or ar and not ad[ar] then
			return true
		end

		const ax = as.Position.X - aq.X
		const ay = as.Position.Z - aq.Z
		const az = ax * ax + ay * ay

		if as.ChargeStart or az < 16 then
			break
		end

		ap:Move(Vector3.new(ax, 0, ay).Unit, false)
		const aA = ak.PreRender:Wait()

		if os.clock() - au > 0.2 and (ao.Position - av).Magnitude < 0.1 then
			aw += aA
			if aw > 0.1 then
				return true
			end
		else
			av = ao.Position
			aw = 0
		end
	end

	while
		not am.Cancelled
		and not am.Cancelled2
		and as.ChargeStart
		and os.clock() - as.ChargeStart < 1
	do
		ak.Heartbeat:Wait()
	end

	return true
end, true, { "Loot" })
return nil
end a.bk=function()local ab=a.cache.bk if not ab then ab={c=aa()}a.cache.bk=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Field
const ae = a.am().FarmParticle

const af = a.a9()
const ag = a.a3()

ab.Add("petals", function(ah)
	const ai = ac.FieldName
	const aj = if ai then ad[ai] else nil
	const ak = if aj then aj.Petal else nil

	if not ak then
		return false
	end

	const al = ac.Root
	const am = al.Position

	local an
	local ao, ap

	for aq in pairs(ak) do
		const ar = aq.X - am.X
		const as = aq.Z - am.Z
		const at = ar * ar + as * as

		if
			ap and at >= ap
			or not af(aq, ah.Origin, ah.Range)
			or ah.Avoid and ag(ah.Avoid, am, aq)
		then
			continue
		end

		an = aq
		ao = aq
		ap = at
	end

	return if ao and an then ae(ao, 5, ak, an, true) else true
end, true, { "Loot" })
return nil
end a.bl=function()local ab=a.cache.bl if not ab then ab={c=aa()}a.cache.bl=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.DupedTokens
const ae = a.h().State

const af = a.aI()
const ag = a.a9()
const ah = a.a3()

const ai = a.b()
const aj = ai.RunService

ab.Add("dupedtokens", function(ak)
	if not next(ad) then
		ab.EnabledTasks.dupedtokens = nil
		return true
	end

	
	const al = ac.FieldName
	if not al then return false end
	

	const am, an = ac.Root, ac.Humanoid
	const ao = am.Position

	local ap
	local aq, ar

	for as, at in ad do
		if not at.IconId or not ae.duped_tokens_wl[at.IconId] then
			ad[as] = nil
			continue
		end

		const au = at.Position
		if af(au, at, ad, as) ~= al then
			continue
		end

		const av = au.X - ao.X
		const aw = au.Z - ao.Z
		const ax = av * av + aw * aw

		if
			ar and ax >= ar
			or ak.XFlame and not ag(au, ak.Origin, ak.Range)
			or ak.Avoid and ah(ak.Avoid, ao, au)
		then
			continue
		end

		ap = as
		aq = at
		ar = ax
	end

	if not aq then
		return true
	end

	const as = os.clock()
	local at = ao
	local au = 0

	while true do
		if ak.Cancelled or ak.Cancelled2 or ap and not ad[ap] then
			return true
		end

		const av = aq.Position.X - ao.X
		const aw = aq.Position.Z - ao.Z
		const ax = av * av + aw * aw

		if aq.ChargeStart or ax < 16 then
			break
		end

		an:Move(Vector3.new(av, 0, aw).Unit, false)
		const ay = aj.PreRender:Wait()

		if os.clock() - as > 0.2 and (am.Position - at).Magnitude < 0.1 then
			au += ay
			if au > 0.1 then
				return true
			end
		else
			at = am.Position
			au = 0
		end
	end

	while
		not ak.Cancelled
		and not ak.Cancelled2
		and aq.ChargeStart
		and os.clock() - aq.ChargeStart < 1
	do
		aj.Heartbeat:Wait()
	end

	return true
end, true, { "Loot" })
return nil
end a.bm=function()local ab=a.cache.bm if not ab then ab={c=aa()}a.cache.bm=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.v().Items.Coconut

const af = a.be()

const ag = a.b()
const ah = ag.LocalPlayer.CoreStats
const ai = ah.Capacity
const aj = ah.Pollen

ab.Add("coconuts", function(ak)
	if not next(ae) then
		ab.EnabledTasks.coconuts = nil
		return false
	end

	
	const al = ac.FieldName
	if not al then return false end
	

	const am = ad.convert_coconut_stand
		and aj.Value / ai.Value * 100 >= ad.convert_coconut_stand_at

	if not am and not ad.coconuts then
		return true
	end

	return af(
		ak,
		ae,
		al,
		2.5,
		64,
		ak.XFlame == true,
		nil,
		if am then ab.Priorities.preciseavoid else nil
	)
end, true, { "Loot", "NoWait" })
return nil
end a.bn=function()local ab=a.cache.bn if not ab then ab={c=aa()}a.cache.bn=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Field
const ae = a.am().FarmParticle

const af = a.a9()
const ag = a.a3()

ab.Add("tokenlink", function(ah)
	const ai = ac.FieldName
	const aj = if ai then ad[ai] else nil
	const ak = if aj then aj.TokenLink else nil

	if not ak then
		return false
	end

	const al = ac.Root
	const am = al.Position

	local an, ao
	local ap

	for aq, ar in ak do
		if not ah.IgnoreHeight and math.abs(ar.Y - am.Y) > 6 then
			continue
		end

		const as = ar.X - am.X
		const at = ar.Z - am.Z
		const au = as * as + at * at

		if
			ap and au >= ap
			or ah.XFlame and not af(ar, ah.Origin, ah.Range)
			or ah.Avoid and ag(ah.Avoid, am, ar)
		then
			continue
		end

		an = aq
		ao = ar
		ap = au
	end

	return if ao and an then ae(ao, 4, ak, an, true) else true
end, true, { "IgnorePrio" })

ab.EnabledTasks.tokenlink = true
return nil
end a.bo=function()local ab=a.cache.bo if not ab then ab={c=aa()}a.cache.bo=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.am().FarmParticle
const ae = a.a9()
const af = a.a3()

const ag = a.v().Items.Field
const ah = a.d()
.GetBuffTile

ab.Add("prioritytoken", function(ai, aj)
	const ak = ac.FieldName
	const al = if ak then ag[ak] else nil

	if not al then
		return false
	end

	const am = ac.Root
	const an = am.Position

	local ao
	local ap, aq, ar

	const as = al.PriorityTokenLoot
	for at, au in as do
		if not ai.IgnoreHeight and math.abs(au.Y - an.Y) > 6 then
			continue
		end

		const av = au.X - an.X
		const aw = au.Z - an.Z
		const ax = av * av + aw * aw

		if
			ar and ax >= ar
			or ai.XFlame and not ae(au, ai.Origin, ai.Range)
			or ai.Avoid and af(ai.Avoid, an, au)
		then
			continue
		end

		ao = as
		ap = at
		aq = au
		ar = ax
	end

	if not aj then
		const at = al.PriorityToken
		for au, av in at do
			if not ai.IgnoreHeight and math.abs(av.Y - an.Y) > 6 then
				continue
			end

			const aw = av.X - an.X
			const ax = av.Z - an.Z
			const ay = aw * aw + ax * ax

			if
				ar and ay >= ar
				or ai.XFlame and not ae(av, ai.Origin, ai.Range)
				or ai.Avoid and af(ai.Avoid, an, av)
			then
				continue
			end

			ao = at
			ap = au
			aq = av
			ar = ay
		end

		const au = al.BuffToken
		local av

		for aw, ax in au do
			const ay = ax.Pos
			if not ai.IgnoreHeight and math.abs(ay.Y - an.Y) > 6 then
				continue
			end

			const az = ay.X - an.X
			const aA = ay.Z - an.Z
			const aB = az * az + aA * aA

			if ar and aB >= ar then
				continue
			end

			const aC = ah(ax.Name)
			local aD = if aC then (aC.TimerDur - (os.time() - aC.TimerStart)) else 0
			local aE = if aC then (aD / aC.TimerDur) else 0

			if
				aD > 4
				or av and aE >= av
				or not ae(ay, ai.Origin, ai.Range)
				or ai.Avoid and af(ai.Avoid, an, ay)
			then
				continue
			end

			av = aE
			ao = au
			ap = aw
			aq = ay
			ar = aB
		end
	end

	return if aq and ap then ad(aq, 4, ao, ap, true) else true
end, true, { "IgnorePrio" })

ab.EnabledTasks.prioritytoken = true
return nil
end a.bp=function()local ab=a.cache.bp if not ab then ab={c=aa()}a.cache.bp=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Cloud
const ae = a.aI()
const af = a.a9()
const ag = a.a3()

const ah = a.am().FarmParticle
const ai = a.d()
.GetBuffInfo

const function aj()	const ak = os.time()
	const al = ai"Cloud Boost"
	
if al and ak - al < 3 then
		return true
	end

	const am = ai"Cloud Boost+"	
return am ~= nil and ak - am < 3
end

ab.Add("clouds", function(ak)
	if not next(ad) then
		ab.EnabledTasks.clouds = nil
		return true
	end

	
	const al = ac.FieldName
	if not al or aj() then return true end
	

	const am = ac.Root
	const an = am.Position

	local ao
	local ap, aq

	for ar, as in ad do
		const at = as.Plane.Position

		if ae(at, as, ad, ar) ~= al then
			continue
		end

		const au = at.X - an.X
		const av = at.Z - an.Z
		const aw = au * au + av * av

		if
			aq and aw >= aq
			or not af(at, ak.Origin, ak.Range)
			or ak.Avoid and ag(ak.Avoid, an, at)
		then
			continue
		end

		ao = ar
		ap = as.Plane
		aq = aw
	end

	return if ap and ao then ah(ap, 8, ad, ao, nil, nil, true, true) else true
end, true, { "Loot" })
return nil
end a.bq=function()local ab=a.cache.bq if not ab then ab={c=aa()}a.cache.bq=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Bloom
const ae = a.h().State

const af = a.d()
.GetBuffInfo
const ag = a.aI()
const ah = a.a3()

ab.Add("blooms", function(ai)
	if not next(ad) then
		ab.EnabledTasks.blooms = nil
		return true
	end

	
	const aj = ac.FieldName
	if not aj then return false end
	

	if
		ae.scorching and af"Scorching Star Aura"		or ae.pop_star and af"Pop Star Aura"		
or ae.gummy_star and af"Gummy Star Aura"	
then
		return true
	end

	const ak = ac.Root
	const al = ak.Position
	local am, an

	for ao, ap in ad do
		const aq = ap.Position

		if ag(aq, ap, ad, ao) ~= aj then
			continue
		end

		const ar = aq.X - al.X
		const as = aq.Z - al.Z
		const at = ar * ar + as * as

		if an and at >= an or ai.Avoid and ah(ai.Avoid, al, aq) then
			continue
		end

		am = aq
		an = at
	end

	if am then
		ai.Origin = am
		ai.Range = 25
	end

	return true
end, true, { "Avoid", "Loot", "Range", "Origin" })
return nil
end a.br=function()local ab=a.cache.br if not ab then ab={c=aa()}a.cache.br=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.aI()
const ae = a.a9()
const af = a.a3()

const ag = a.v().Items.Fuzzbomb
const ah = a.am().FarmParticle

ab.Add("fuzzbombs", function(ai)
	if not next(ag) then
		ab.EnabledTasks.fuzzbombs = nil
		return true
	end

	const aj = ac.Root
	const ak = aj.Position

	
	const al = ac.FieldName
	if not al then return false end
	

	local am
	local an, ao

	for ap, aq in ag do
		const ar = aq.Plane.Position

		if ad(ar, aq, ag, ap) ~= al then
			continue
		end

		const as = ar.X - ak.X
		const at = ar.Z - ak.Z
		const au = as * as + at * at

		if
			ao and au >= ao
			or not ae(ar, ai.Origin, ai.Range)
			or ai.Avoid and af(ai.Avoid, ak, ar)
		then
			continue
		end

		am = ap
		an = aq.Plane
		ao = au
	end

	return if an and am then ah(an, 2, ag, am, true, nil, true) else true
end, true, { "Loot" })
return nil
end a.bs=function()local ab=a.cache.bs if not ab then ab={c=aa()}a.cache.bs=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Bubble
const ae = a.h().State

const af = a.am().FarmParticle
const ag = a.d()
.GetBuffInfo

const ah = a.aI()
const ai = a.a9()
const aj = a.a3()

ab.Add("bubbles", function(ak)
	if not next(ad) then
		ab.EnabledTasks.bubbles = nil
		return true
	end

	
	const al = ac.FieldName
	if not al then return false end
	

	if
		not ae.bubbles
		and not (ae.pop_star and (ag"Pop Star Aura"or ag"Tidal Surge"))
	then
		return true
	end

	const am = ac.Root
	const an = am.Position

	local ao
	local ap, aq

	for ar, as in ad do
		const at = as.Position

		if ah(at, as, ad, ar) ~= al then
			continue
		end

		const au = at.X - an.X
		const av = at.Z - an.Z
		const aw = au * au + av * av

		if
			aq and aw >= aq
			or not ai(at, ak.Origin, ak.Range)
			or ak.Avoid and aj(ak.Avoid, an, at)
		then
			continue
		end

		ao = ar
		ap = at
		aq = aw
	end

	return if ap and ao then af(ap, 8.5, ad, ao, true) else true
end, true, { "Loot" })
return nil
end a.bt=function()local ab=a.cache.bt if not ab then ab={c=aa()}a.cache.bt=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Flame
const ae = a.h().State

const af = a.aI()
const ag = a.a9()
const ah = a.a3()

const ai = a.d()
.GetBuffInfo
const aj = a.am().FarmParticle

const ak = 15
const al = ak * ak

ab.Add("flames", function(am)
	if not next(ad) then
		ab.EnabledTasks.flames = nil
		return true
	end

	const an = ac.FieldName
	const ao = ac.FieldPosition
	const ap = ac.FieldSize

	if not an or not ao or not ap then
		return false
	end

	const aq = if ae.flames then ai"Flame Heat"else nil
	local ar, as

	if ae.scorching then
		ar, as = ai"Scorching Star Aura"	end

	if
		(not aq or os.time() - aq <= 4)
		and (not as or ae.scorching_score ~= 0 and as >= ae.scorching_score)
	then
		return true
	end

	const at = {}

	for au, av in ad do
		
		if af(au, av, ad, au) ~= an
			or not ag(au, am.Origin, am.Range)
		then
			continue
		end

		at[au] = true
	end

	const au = ac.Root.Position
	const av = au.Y

	const aw = ap.X * 0.5
	const ax = ap.Z * 0.5

	local ay = 0
	local az, aA

	for aB = ao.X - aw, ao.X + aw, 3 do
		for aC = ao.Z - ax, ao.Z + ax, 3 do
			local aD = 0
			local aE = 0

			for b in at do
				const c = b.X - aB
				const d = b.Z - aC
				const e = c * c + d * d

				if e <= al then
					aD += 1
					aE += e
				end
			end

			if aD > ay or aA and aD == ay and aD > 0 and aE < aA then
				aA = aE
				ay = aD
				az = Vector3.new(aB, 0, aC)
			end

			if
				(aD > ay or aA and aD == ay and aD > 0 and aE < aA)
				and not (am.Avoid and ah(am.Avoid, au, Vector3.new(aB, av, aC)))
			then
				aA = aE
				ay = aD
				az = Vector3.new(aB, 0, aC)
			end
		end
	end

	return if az then aj(az, 5) else true
end, true, { "Loot" })
return nil
end a.bu=function()local ab=a.cache.bu if not ab then ab={c=aa()}a.cache.bu=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.aI()

const af = a.v().Items
const ag = af.Balloon
const ah = af.Mark















const ai = 10
const aj = 0.25

local ak
local al = 0

const function am(an, ao)	
local ap = math.huge
	const aq = an.X
	const ar = an.Z

	for as, at in ao do
		const au = at.x - aq
		const av = at.z - ar
		const aw = au * au + av * av

		if aw < ap then
			ap = aw
		end
	end

	return ap
end

const function an(ao, ap, aq)
	const ar = ao.count + 1
	ao.count = ar
	ao.x[ar] = ap.X
	ao.z[ar] = ap.Z
	ao.r[ar] = aq
	ao.counts[ar] = 1
end

const function ao(ap)	
const aq = {
		x = {},
		z = {},
		r = {},
		counts = {},
		count = 0,
	}

	if ad.balloons then
		for ar, as in ag do
			const at = as.Body.Position
			if ae(at, as, ag, ar) == ap then
				an(aq, at, ai)
			end
		end
	end

	if ad.marks then
		for ar, as in ah do
			const at = as.Position
			if ae(at, as, ah, ar) == ap then
				an(aq, at, as.Radius)
			end
		end
	end

	return aq
end

const function ap(aq, ar, as)	
const at, au, av = aq.x, aq.z, aq.r
	const aw = at[ar]
	const ax = au[ar]
	const ay = av[ar]

	const az = {
		{ x = aw, z = ax, radius_sq = ay * ay },
	}

	if as <= 1 then
		return az
	end

	local aA = 1
	for aB = 1, aq.count do
		if aB == ar then
			continue
		end

		const aC = aw - at[aB]
		const aD = ax - au[aB]
		const aE = aC * aC + aD * aD

		const b = av[aB]
		const c = ay + b

		if aE < c * c then
			aA += 1
			az[aA] = { x = at[aB], z = au[aB], radius_sq = b * b }
		end
	end

	return az
end

const function aq(ar)	
const as = ar.count
	if as == 0 then
		return nil
	end

	const at = ar.x
	const au = ar.z
	const av = ar.r
	const aw = ar.counts

	if as == 1 then
		const ax = av[1]
		return { { x = at[1], z = au[1], radius_sq = ax * ax } }
	end

	local ax = 0
	local ay = 1
	local az = 0

	for aA = 1, as do
		const aB = at[aA]
		const aC = au[aA]
		const aD = av[aA]
		local aE = aw[aA]

		for b = aA + 1, as do
			const c = aB - at[b]
			const d = aC - au[b]
			const e = c * c + d * d
			const f = aD + av[b]

			if e < f * f then
				aE += 1
				aw[b] += 1
			end
		end

		aw[aA] = aE

		if aE > ax then
			ax = aE
			ay = aA
			az = 1
		elseif aE == ax then
			az += 1
		end
	end

	if az == 1 then
		return ap(ar, ay, ax)
	end

	const aA = ac.Root.Position
	local aB = math.huge
	local aC

	for aD = 1, as do
		if aw[aD] ~= ax then
			continue
		end

		const aE = ap(ar, aD, ax)
		const b = am(aA, aE)

		if not aC or b < aB then
			aB = b
			aC = aE
		end
	end

	return aC
end

const function ar(as)	
if not ak then
		return true
	end

	const at = as.X
	const au = as.Z

	for av, aw in ak do
		const ax = at - aw.x
		const ay = au - aw.z

		if ax * ax + ay * ay < aw.radius_sq then
			return true
		end
	end

	return false
end

ab.Add("overlap", function()	
const as = os.clock()
	if as < al then
		return true
	end

	al = as + aj
	const at = ac.FieldName

	if not at then
		return false
	end

	ak = aq(ao(at))
	return true
end, true, { "Loot" })

return ar
end a.bv=function()local ab=a.cache.bv if not ab then ab={c=aa()}a.cache.bv=ab end return ab.c end end do local function aa()a.a()

const ac = a.g()
const ad = a.f()

const ae = a.v().Items.Field
const af = a.h().State

const ag = a.bv()
const ah = a.a9()

const ai = a.am().FarmParticle
const aj = a.a3()

const function ak(
	al,
	am,
	an,
	ao
)	
local ap	
local aq, ar

	if al.Loot2 or not al.Loot and af.honey_tokens then
		const as = am.TreatToken
		for at, au in as do
			if not al.IgnoreHeight and math.abs(au.Y - ao.Y) > 6 then
				continue
			end

			const av = au.X - ao.X
			const aw = au.Z - ao.Z
			const ax = av * av + aw * aw

			if
				an and ax >= an
				or not ah(au, al.Origin, al.Range)
				or al.Avoid and aj(al.Avoid, ao, au)
			then
				continue
			end

			if
				al.Loot
				or al.Avoid
				or not af.balloons and not af.marks
				or ag(au)
			then
				ap = as
				aq = at
				ar = au
				an = ax
			end
		end
	end

	const as = am.BuffToken
	for at, au in as do
		const av = au.Pos
		if not al.IgnoreHeight and math.abs(av.Y - ao.Y) > 6 then
			continue
		end

		const aw = av.X - ao.X
		const ax = av.Z - ao.Z
		const ay = aw * aw + ax * ax

		if
			an and ay >= an
			or not ah(av, al.Origin, al.Range)
			or al.Avoid and aj(al.Avoid, ao, av)
		then
			continue
		end

		if al.Loot or al.Avoid or not af.balloons and not af.marks or ag(av) then
			ap = as
			aq = at
			ar = av
			an = ay
		end
	end

	const at = am.Token
	for au, av in at do
		if not al.IgnoreHeight and math.abs(av.Y - ao.Y) > 6 then
			continue
		end

		const aw = av.X - ao.X
		const ax = av.Z - ao.Z
		const ay = aw * aw + ax * ax

		if
			an and ay >= an
			or not ah(av, al.Origin, al.Range)
			or al.Avoid and aj(al.Avoid, ao, av)
		then
			continue
		end

		if al.Loot or al.Avoid or not af.balloons and not af.marks or ag(av) then
			ap = at
			aq = au
			ar = av
			an = ay
		end
	end

	if al.IgnorePrio then
		for au, av in { am.PriorityToken, am.PriorityTokenLoot, am.TokenLink } do
			for aw, ax in av do
				if not al.IgnoreHeight and math.abs(ax.Y - ao.Y) > 6 then
					continue
				end

				const ay = ax.X - ao.X
				const az = ax.Z - ao.Z
				const aA = ay * ay + az * az

				if
					an and aA >= an
					or not ah(ax, al.Origin, al.Range)
					or al.Avoid and aj(al.Avoid, ao, ax)
				then
					continue
				end

				ap = av
				aq = aw
				ar = ax
				an = aA
			end
		end
	end

	return ap, aq, ar, an
end

ac.Add("token", function(al)
	const am = ad.Root
	const an = am.Position

	local ao
	local ap, aq, ar

	if al.IgnoreField then
		for as, at in ae do
			const au, av, aw, ax = ak(al, at, ar, an)

			if aw then
				ao, ap, aq, ar = au, av, aw, ax
			end
		end
	else
		const as = ad.FieldName
		const at = if as then ae[as] else nil

		if not at then
			return false
		end

		ao, ap, aq, ar = ak(al, at, ar, an)
	end

	return if aq and ap then ai(aq, 4, ao, ap, true) else true
end, true)

ac.EnabledTasks.token = true
return nil
end a.bw=function()local ab=a.cache.bw if not ab then ab={c=aa()}a.cache.bw=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Leaves
const ae = a.h().State

const af = a.am().FarmParticle
const ag = a.b()
.RunService

const ah = a.bv()
const ai = a.a9()

const aj = a.aI()
const ak = a.a3()

ab.Add("leaves", function(al)
	if not next(ad) then
		ab.EnabledTasks.leaves = nil
		return true
	end

	
	const am = ac.FieldName
	if not am then return false end
	

	const an = ac.Root
	const ao = an.Position

	local ap
	local aq, ar

	for as, at in ad do
		const au = as.Position

		if aj(au, at, ad, as) ~= am then
			continue
		end

		const av = au.X - ao.X
		const aw = au.Z - ao.Z
		const ax = av * av + aw * aw

		if
			ar and ax >= ar
			or not ai(au, al.Origin, al.Range)
			or al.Avoid and ak(al.Avoid, ao, au)
		then
			continue
		end

		if al.Loot or al.Avoid or not ae.balloons and not ae.marks or ah(au) then
			ap = as
			aq = au
			ar = ax
		end
	end

	if not aq then
		return true
	end

	if not af(aq, 4, ad, ap) then
		return false
	end

	while not al.Cancelled and not al.Cancelled2 and ap and ad[ap] do
		ag.Heartbeat:Wait()
	end

	return true
end, true, { "Loot" })
return nil
end a.bx=function()local ab=a.cache.bx if not ab then ab={c=aa()}a.cache.bx=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.bv()
const ae = a.a9()
const af = a.b()
.WaitWhile

const ag = a.bh()
const ah = a.al().GetPath
const ai = a.am().FarmParticle

const aj = a.h().State
const ak = 100

ab.Add("flower", function(al)
	const am = ac.FieldName
	const an = ac.FieldPosition
	const ao = ac.FieldSize

	if not am or not an or not ao then
		return false
	end

	const ap = ac.Root.Position
	const aq, ar = ao.X, ao.Z

	if al.Avoid then
		const as = ag(an, ao, al.Avoid)
		const at = as.PointIds
		const au = #at

		if au > 0 then
			for av = 1, ak do
				const aw = as.Waypoints[at[math.random(1, au)] ]
				const ax = aw.X - ap.X
				const ay = aw.Z - ap.Z
				const az = ax * ax + ay * ay

				if az < 36 or not ae(aw, al.Origin, al.Range) then
					continue
				end

				
				const aA = ah(ap, aw, nil, as.Waypoints, as.Connections)

				if al.Cancelled or al.Cancelled2 then
					return false
				end

				if not aA then
					continue
				end

				for aB, aC in aA do
					if not ai(aC.Position, 4) then
						return false
					end
				end

				return true
			end
		end
	else
		const as = if al.Origin then al.Range else nil
		const at = if as then as * as else math.huge

		const au = if as then al.Origin or ap else ap
		const av = not al.Loot and (aj.balloons or aj.marks)
		const aw, ax = aq / 2, ar / 2

		for ay = 1, ak do
			const az = an.X + math.random(-aw, aw)
			const aA = an.Z + math.random(-ax, ax)

			const aB = az - au.X
			const aC = aA - au.Z
			const aD = aB * aB + aC * aC

			if aD > 36 and aD < at then
				const aE = Vector3.new(az, 0, aA)
				if not av or ad(aE) then
					return ai(aE, 4)
				end
			end
		end
	end

	al.Priority = ab.Priorities.preciseavoid
	af(function()
		return not al.Cancelled and not al.Cancelled2
	end, 0.25)

	return true
end, true, { "IgnoreFlower" })

ab.EnabledTasks.flower = true
return nil
end a.by=function()local ab=a.cache.by if not ab then ab={c=aa()}a.cache.by=ab end return ab.c end end do local function aa()a.aO()
a.y()a.aQ()
a.aR()
a.aT()
a.aU()
a.aV()
a.aW()
a.aX()
a.aZ()
a.a_()
a.a0()
a.a1()
a.a2()
a.a5()
a.a7()
a.a8()
a.ba()
a.bb()
a.bc()
a.bd()
a.bf()
a.bi()
a.bj()
a.bk()
a.bl()
a.bm()
a.bn()
a.bo()
a.bp()
a.bq()
a.br()
a.bs()
a.bt()
a.bu()
a.bv()
a.bw()
a.bx()
a.by()











return true
end a.bz=function()local ab=a.cache.bz if not ab then ab={c=aa()}a.cache.bz=ab end return ab.c end end do local function aa()



local ab = a.h()
local ac = a.ao()
local ad = a.aq()
local ae = a.ap()
local af = a.ar()

local ag= {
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

local ah = false

local function ai(aj)
	if type(aj) ~= "table" then
		return
	end

	local ak = ab.Values
	for al, am in ag do
		if ak[al] == nil then
			ak[al] = am
		end
	end

	if type(aj.KaitunConfig) == "table" then
		for al, am in aj.KaitunConfig do
			if string.find(al, "az_", 1, true) == 1 or al == "az_performance" then
				ak[al] = am
			end
		end
	end

	af.Apply(ab.Values.az_performance )
end

local function aj()
	if ah then
		return
	end
	ah = true

	if type(getgenv) == "function" then
		ai(getgenv())
	else
		ai(nil)
	end

	task.spawn(function()
		
		task.wait(2)
		ad.Tick()
		ac.Tick()
	end)
end

return {
	Start = aj,
	ForceTick = function()
		ad.Tick()
		ac.Tick()
	end,
	Status = ac.GetStatus,
	Progression = ac,
	Quests = ad,
	Movement = ae,
	Perf = af,
}
end a.bA=function()local ab=a.cache.bA if not ab then ab={c=aa()}a.cache.bA=ab end return ab.c end end end











while not game:IsLoaded() do
	task.wait()
end



local function aa(ab, ac, ad)
	pcall(function()
		local ae = game:GetService"StarterGui"		
ae:SetCore("SendNotification", {
			Title = ab,
			Text = tostring(ac),
			Duration = ad or 12,
		})
	end)
end

local function ab(ac, ad)
	local ae = tostring(ad)
	if #ae > 900 then
		ae = string.sub(ae, 1, 900) .. "..."
	end
	warn(`[KaitunFarm] {ac}: {ae}`)
	aa(`Kaitun Farm: {ac}`, ae, 15)
end

local function ac(ad, ae)	
local af = os.clock() + ae
	while ad() do
		if os.clock() >= af then
			return false
		end
		task.wait()
	end
	return true
end

local ad = game:GetService"Players"
local ae = ad.LocalPlayer
while not ae do
	task.wait()
	ae = ad.LocalPlayer
end
local af = (ae ).PlayerGui
while not af do
	task.wait()
	af = (ae ).PlayerGui
end

ac(function()
	local ag = af:FindFirstChild"LoadingScreenGui"	
local ah = if ag then ag:FindFirstChild"LoadingMessage"else nil
	return not ah or ah:IsA"GuiObject"and ah.Visible
end, 10)

local ag = _G.KaitunFarm
if
	_G.KaitunFarmRunning
	and type(ag) == "table"
	and ag.UI
	and ag.UI.Gui
	and ag.UI.Gui.Parent
then
	return
end
_G.KaitunFarmRunning = nil




local ah= {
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
	local ai= {}
	for aj, ak in ah do
		if ak[2] ~= "ok" then
			table.insert(ai, ak[1])
		end
	end
	if #ai > 0 then
		ab(
			"Executor không được hỗ trợ",
			`Thiếu hàm: {table.concat(ai, ", ")}. Hãy dùng executor PC hỗ trợ đầy đủ các hàm này.`
		)
		return
	end
end



local function ai(aj, ak, al)	
local am= aj
	local an = os.clock() + al
	local ao= {}

	for ap, aq in ak do
		if not am then
			break
		end

		local ar = am:FindFirstChild(aq)
		if not ar then
			local as = an - os.clock()
			if as > 0 then
				local at = am
				local au, av = pcall(function()
					return at:WaitForChild(aq, as)
				end)
				if au and typeof(av) == "Instance" then
					ar = av
				end
			end
		end

		if not ar then
			table.insert(ao, aq)
			break
		end
		am = ar
	end

	return am ~= nil, table.concat(ao, "/")
end

do
	local aj = ae:WaitForChild("PlayerGui", 10)
	if not aj then
		ab("Chưa sẵn sàng", "Không tìm thấy PlayerGui. Hãy chạy script sau khi đã vào game.")
		return
	end

	local ak= {
		{ "ScreenGui" },
		{ "ScreenGui", "NPC" },
		{ "ScreenGui", "MinigameLayer" },
		{ "Camera" },
		{ "Camera", "Controllers" },
		{ "Camera", "Controllers", "NPC" },
	}
	local al = ""
	for am, an in ak do
		local ao, ap = ai(aj, an, 25)
		if not ao then
			al = table.concat(an, "/") .. (if ap ~= "" then ` (thiếu {ap})` else "")
			break
		end
	end
	if al ~= "" then
		ab(
			"Game UI chưa sẵn sàng",
			`Không tìm thấy PlayerGui/{al}. Hãy chạy khi đã vào trong game và nhân vật đã spawn.`
		)
		return
	end
end

local aj = table.pack(xpcall(function()
	if not a.z()() then
		ab("Executor không được hỗ trợ", "Executor không vượt qua kiểm tra tương thích của Atlas BSS.")
		return
	end
a.i()

.Load()

	local aj = a.h()
	
	
	
aj.GenerateDefaults{
a.B(),
a.C(),
a.D(),
a.E(),
a.F(),
a.G(),
a.H(),
a.I(),
a.K(),
	}	
aj.GenerateDefaults{
a.M(),
a.N(),
a.P(),
a.Q(),
a.S(),
	}
	
local ak = a.f()
	local al = aj.State

	
	local am= {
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

	
	local an= {}
	for ao, ap in am do
		an[ao] = ap
	end
	if type(getgenv) == "function" then
		local ao= getgenv()
		if type(ao) == "table" and type(ao.KaitunConfig) == "table" then
			for ap, aq in ao.KaitunConfig do
				an[ap] = aq
			end
		end
	end
	for ao, ap in an do
		(al )[ao] = ap
	end

	
	local ao = a.as()()

	local function ap(...)		
for aq = 1, select("#", ...) do
			if select(aq, ...) then
				return true
			end
		end
		return false
	end

	local function aq(ar, as, ...)
		local at, au = pcall(as, ...)
		if not at then
			local av = ak.Notify
			if av then
				av("Kaitun Farm", `Skipped {ar}: {tostring(au)}`, { Type = "warning", Persistent = true })
			end
			warn(`[KaitunFarm] Skipped {ar}: {au}`)
		end
	end

	
	local ar = a.at()
	ar()
a.aC()

	
	
	
	

local as = a.aD()
	local at = a.aE()
	local au = a.aF()
	local av = a.aG()
	local aw = a.aH()
	local ax = a.aJ()

	if al.clouds == true then
		aq("clouds listener", as, true)
	end

	if ap(al.leaves, al.ant, al.quest_ants) then
		aq("flowers listener", at, true)
	end

	aq("sprouts listener", au)

	if ap(al.scorching, al.xflame) then
		aq("passives listener", av, true)
	end

	if ap(al.balloons, al.face_balloons, al.face_gballoons) then
		aq("balloons listener", aw, true)
	end

	if
		ap(
			al.face_balloons,
			al.face_gballoons,
			al.face_bubbles,
			al.face_gbubbles,
			al.face_blooms,
			al.face_center,
			al.face_direction,
			al.face_fires
		)
	then
		aq("face task", ax, true)
	end

	local function ay(az, aA, aB)
		if not aB then
			return
		end

		local aC = 0
		local function aD()
			aC += 1

			local aE, b = pcall(aA)
			if aE and type(b) == "function" then
				local c, d = pcall(b, true)
				if c then
					return
				end
				b = d
			end

			if aC < 20 then
				task.delay(1, aD)
				return
			end

			local c = ak.Notify
			if c then
				c(
					"Kaitun Farm",
					`Could not enable {az}: {tostring(b)}`,
					{ Type = "warning", Persistent = true }
				)
			end
			warn(`[KaitunFarm] Could not enable {az}: {b}`)
		end

		aD()
	end

	
	
	ay(
		"marks listener",
		function()
			return a.aK()
		end,
		ap(
			al.marks,
			al.precise_mark,
			al.precise,
			al.smiley_marks
		)
	)

	ay(
		"blooms listener",
		function()
			return a.aL()
		end,
		ap(al.blooms, al.face_blooms)
	)

	ay(
		"duped token listener",
		function()
			return a.aN()
		end,
		ap(al.duped_tokens, al.quest_duped_tokens)
	)
a.bz()

	
	
	


local az = (al ).sprouts_amount
	if type(az) == "number" then
		aj.RunAction("sprouts_amount", az, nil)
	end
a.aP()
.Start()

	local aA = a.bA()
	aA.Start()

	_G.KaitunFarmRunning = true
	_G.KaitunFarm = {
		Version = "2.0.0",
		Config = aj,
		State = ak,
		UI = ao,
		AZ = aA,
	}

	local aB = ak.Notify
	if aB then
		aB(
			"Kaitun A-Z",
			`Autopilot started | Field: {tostring(al.field)} | Toggle features in the HUD or _G.KaitunFarm.AZ`,
			{ Type = "success" }
		)
	end
end, function(aj)
	return debug.traceback(tostring(aj), 2)
end))

if not aj[1] then
	_G.KaitunFarmRunning = nil
	ab("Lỗi khởi động", aj[2])
end
