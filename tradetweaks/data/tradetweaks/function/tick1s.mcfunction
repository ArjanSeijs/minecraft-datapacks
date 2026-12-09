# Once per second all librarians near players will run their lectern checking logic
execute as @e[type=minecraft:villager,tag=soaplib.lvl5] at @s if predicate soaplib:api/villager/job/is_librarian if entity @p[distance=..15] run function tradetweaks:lib/librarian/get_lectern_enchantments

# Update LastRestock scoreboard, All checks depending on this should be run before this command so this should be 
# as low as possible in this file
execute as @e[type=minecraft:villager,tag=soaplib.lvl5] store result score @s tradetweaks.lastrestock run data get entity @s LastRestock
