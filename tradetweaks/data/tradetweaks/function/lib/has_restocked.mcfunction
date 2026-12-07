# Get last restock from entity data
# if scoreboard is smaller or equal than last restock 
#     return true
# else
#     return false
# set scoreboard to last restock in tick1s
# this checks need to be run from 

execute as @s store result score @s tradetweaks.lastrestock.compare run data get entity @s LastRestock
execute if score @s tradetweaks.lastrestock < @s tradetweaks.lastrestock.compare run return 1
return fail