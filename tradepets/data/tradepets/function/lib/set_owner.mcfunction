#>
# @context Pet context
# @input UUID
#   Owner UUID
$data modify entity @s Owner set value $(UUID)
$tellraw @a[distance=..10] [{object:"atlas",atlas:"minecraft:gui",sprite:"minecraft:friends/friends"}," ", {"selector":"@p[nbt={UUID:$(UUID)}]"}]