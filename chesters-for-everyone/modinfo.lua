local T = ChooseTranslationTable

name = "Chesters for Everyone"
description = T({
	[[
Release v1.2.0

This mod spawns an Eye Bone for each player entering the world, giving all players their very own Chester!

Rename your Chester using chat commands:

/rename_chester <name>
/rc <name> (short version)




Note: This mod does not spawn a Snow or Shadow Chester. The player is still responsible for its transformation.
]],
	zh = [[
发布版本 v1.2.0

此模组会为每位进入世界的玩家生成一个眼骨，让所有玩家都拥有属于自己的切斯特！

使用聊天命令为你的切斯特重命名：

/rename_chester <名字>
/rc <名字>（简写）




注意：此模组不会生成雪地切斯特或暗影切斯特，变形仍需由玩家自行完成。
]],
	zht = [[
發布版本 v1.2.0

此模組會為每位進入世界的玩家生成一個眼骨，讓所有玩家都擁有屬於自己的賈斯特！

使用聊天命令為你的賈斯特重新命名：

/rename_chester <名字>
/rc <名字>（簡寫）




注意：此模組不會生成雪地賈斯特或暗影賈斯特，變形仍需由玩家自行完成。
]],
})
author = "Athena"
version = "1.2.0"
api_version = 10

configuration_options = {
	{
		name = "chester_rename",
		label = T({ "Allow Chester Rename", zh = "允许重命名切斯特", zht = "允許重新命名賈斯特" }),
		hover = T({
			"Set if players are allowed to rename their own Chesters.",
			zh = "设置玩家是否可以为自己的切斯特重命名。",
			zht = "設定玩家是否可以為自己的賈斯特重新命名。",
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
		name = "chester_access",
		label = T({ "Chester Inventory Access", zh = "切斯特物品栏权限", zht = "賈斯特物品欄權限" }),
		hover = T({
			"Set if players can open all Chesters or only their own.",
			zh = "设置玩家可以打开所有切斯特，还是只能打开自己的。",
			zht = "設定玩家可以打開所有賈斯特，還是只能打開自己的。",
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
