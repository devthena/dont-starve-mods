PrefabFiles = { "cfe_eyebone", "cfe_chester" }

local strings = require("cfe_strings")

local chester_rename = GetModConfigData("chester_rename")

local function SpawnEyeBone(player)
	local player_name = player:GetDisplayName()
	local x, y, z = player.Transform:GetWorldPosition()
	local pt = GLOBAL.Vector3(x, y, z)

	local theta = math.random() * 2 * math.pi
	local offset = GLOBAL.FindWalkableOffset(pt, theta, 3, 8, true)
	local spawn_pt = offset ~= nil and (pt + offset) or pt

	local eyebone = GLOBAL.SpawnPrefab("cfe_eyebone")

	eyebone.PlayerID = player.userid
	eyebone.PlayerName = player_name

	eyebone:AddTag(player.userid .. "_eyebone")
	eyebone:AddComponent("named")
	eyebone.components.named:SetName(player_name .. "'s Eye Bone")

	eyebone.Transform:SetPosition(spawn_pt:Get())

	local sx, sy, sz = spawn_pt:Get()
	print("[Chesters for Everyone] Spawned Eye Bone for", player_name, "at", sx, sy, sz)
end

local function RelocateIfUnsafe(eyebone)
	local x, y, z = eyebone.Transform:GetWorldPosition()

	if GLOBAL.TheWorld.Map:IsPassableAtPoint(x, y, z) then
		return
	end

	local pt = GLOBAL.Vector3(x, y, z)
	local theta = math.random() * 2 * math.pi
	local offset = GLOBAL.FindWalkableOffset(pt, theta, 3, 8, true)
	local safe_pt = offset ~= nil and (pt + offset) or nil

	if safe_pt ~= nil then
		eyebone.Transform:SetPosition(safe_pt:Get())
		print("[Chesters for Everyone] Relocated Eye Bone away from an unsafe location")
	end
end

local function OnPlayerJoin(world, player)
	print("[Chesters for Everyone] Player joined:", player:GetDisplayName(), "| userid:", player.userid)

	if world:HasTag("cave") then
		print("[Chesters for Everyone] Skipping Eye Bone spawn — cave shard")
		return
	end

	local eyebone = GLOBAL.TheSim:FindFirstEntityWithTag(player.userid .. "_eyebone")

	if eyebone == nil then
		SpawnEyeBone(player)
	else
		RelocateIfUnsafe(eyebone)
		print("[Chesters for Everyone] Eye Bone already exists for", player:GetDisplayName())
	end
end

AddPrefabPostInit("world", function(inst)
	print("[Chesters for Everyone] Registering ms_playerjoined listener")
	inst:ListenForEvent("ms_playerjoined", function(_, player)
		if player then
			OnPlayerJoin(inst, player)
		end
	end)
end)

local id_table = {
	namespace = "chesters-for-everyone",
	id = "rename_chester",
}

AddModRPCHandler(id_table.namespace, id_table.id, function(player, name)
	if not chester_rename then
		player.components.talker:Say(strings.system.rename_disabled)
		return
	end

	if type(name) ~= "string" or name == "" then
		player.components.talker:Say(strings.system.rename_usage)
		return
	end

	if name:utf8len() > 30 then
		player.components.talker:Say(strings.system.name_too_long)
		return
	end

	if name:lower() == "chester" then
		player.components.talker:Say(strings.name_taken[player.prefab] or strings.name_taken.DEFAULT)
		return
	end

	local chester = GLOBAL.TheSim:FindFirstEntityWithTag(player.userid .. "_chester")

	if not chester then
		player.components.talker:Say(strings.system.companion_missing)
		return
	end

	if not chester.components.named then
		chester:AddComponent("named")
	end

	chester.components.named:SetName(name)
	chester.Nickname = name

	local template = strings.rename[player.prefab] or strings.rename.DEFAULT
	player.components.talker:Say((template:gsub("{name}", function()
		return name
	end)))
end)

AddUserCommand("rename_chester", {
	aliases = { "rc" },
	prettyname = strings.system.command_name,
	desc = strings.system.command_desc,
	permission = 0,
	params = { "name", "n2", "n3", "n4", "n5" },
	paramsoptional = { false, true, true, true, true },
	slash = true,
	usermenu = false,
	servermenu = false,
	vote = false,
	localfn = function(params)
		local parts = {}
		for _, key in ipairs({ "name", "n2", "n3", "n4", "n5" }) do
			if params[key] and params[key] ~= "" then
				table.insert(parts, params[key])
			end
		end
		SendModRPCToServer(GetModRPC(id_table.namespace, id_table.id), table.concat(parts, " "))
	end,
})
