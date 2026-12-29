# No Owner
execute unless data entity @s Owner run return fail
# Wrong Owner
$execute unless data entity @s {Owner:$(UUID)} unless data entity @s {Owner:[I;1,1,1,1]} run return fail

# Change owner
effect give @s minecraft:glowing 2
# If owner by current
$execute if data entity @s {Owner:$(UUID)} run return run function tradepets:lib/set_owner {UUID:[I;1,1,1,1]}
# If not yet owned
$execute if data entity @s {Owner:[I;1,1,1,1]} run return run function tradepets:lib/set_owner {UUID:$(UUID)}
# Should not be reachable
return fail