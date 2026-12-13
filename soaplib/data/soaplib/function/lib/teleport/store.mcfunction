data modify storage soaplib:execute teleport.UUID set from entity @s UUID
data modify storage soaplib:execute teleport.dimension set from entity @s Dimension
data modify storage soaplib:execute teleport.x set from entity @s Pos[0]
data modify storage soaplib:execute teleport.y set from entity @s Pos[1]
data modify storage soaplib:execute teleport.z set from entity @s Pos[2]
function soaplib:lib/teleport/store.macro with storage soaplib:execute teleport