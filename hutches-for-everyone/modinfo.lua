local T = ChooseTranslationTable

name = "Hutches for Everyone"
description = T({
	[[
Version v0.6.0 (BETA)

This mod spawns a Star-Sky for each player entering the Caves, giving all players their very own Hutch!

Rename your Hutch using chat commands:

/rename_hutch <name>
/rh <name> (short version)




Note: This mod does not spawn a Fugu or Music Box Hutch. The player is still responsible for its transformation.
]],
	zh = [[
版本 v0.6.0（测试版）

此模组会为每位进入洞穴的玩家生成一个星空，让所有玩家都拥有属于自己的哈奇！

使用聊天命令为你的哈奇重命名：

/rename_hutch <名字>
/rh <名字>（简写）




注意：此模组不会生成河豚哈奇或音乐盒哈奇，变形仍需由玩家自行完成。
]],
	zht = [[
版本 v0.6.0（測試版）

此模組會為每位進入洞穴的玩家生成一個星空，讓所有玩家都擁有屬於自己的哈奇！

使用聊天命令為你的哈奇重新命名：

/rename_hutch <名字>
/rh <名字>（簡寫）




注意：此模組不會生成河豚哈奇或音樂盒哈奇，變形仍需由玩家自行完成。
]],
})
author = "Athena"
version = "0.6.0"
api_version = 10

configuration_options = {
	{
		name = "hutch_rename",
		label = T({ "Allow Hutch Rename", zh = "允许重命名哈奇", zht = "允許重新命名哈奇" }),
		hover = T({
			"Set if players are allowed to rename their own Hutches.",
			zh = "设置玩家是否可以为自己的哈奇重命名。",
			zht = "設定玩家是否可以為自己的哈奇重新命名。",
		}),
		options = {
			{
				description = T({ "Enabled", zh = "启用", zht = "啟用" }),
				data = true,
			},
			{
				description = T({ "Disabled", zh = "禁用", zht = "禁用" }),
				data = false,
			},
		},
		default = true,
	},
	{
		name = "hutch_access",
		label = T({ "Hutch Inventory Access", zh = "哈奇物品栏权限", zht = "哈奇物品欄權限" }),
		hover = T({
			"Set if players can open all Hutches or only their own.",
			zh = "设置玩家可以打开所有哈奇，还是只能打开自己的。",
			zht = "設定玩家可以打開所有哈奇，還是只能打開自己的。",
		}),
		options = {
			{
				description = T({ "Public", zh = "公共", zht = "公共" }),
				data = "public",
			},
			{
				description = T({ "Private", zh = "私人", zht = "私人" }),
				data = "private",
			},
		},
		default = "public",
	},
}

dst_compatible = true
all_clients_require_mod = true
client_only_mod = false
server_only_mod = false
forumthread = ""
icon_atlas = "modicon.xml"
icon = "modicon.tex"
