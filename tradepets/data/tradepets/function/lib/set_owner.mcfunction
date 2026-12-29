#>
# @context Pet context
# @input UUID
#   Owner UUID
$data modify entity @s Owner set value $(UUID)
execute if data entity @s {Owner:[I;1,1,1,1]} run return run tellraw @a[distance=..10] ["[",{selector:"@s"},"] ",{object:"atlas",atlas:"minecraft:gui",sprite:"minecraft:friends/sort_presence"}]
$tellraw @a[distance=..10] ["[",{selector:"@s"},"] ",{object:"atlas",atlas:"minecraft:gui",sprite:"minecraft:friends/friends"}," ", {"selector":"@p[nbt={UUID:$(UUID)}]"}]