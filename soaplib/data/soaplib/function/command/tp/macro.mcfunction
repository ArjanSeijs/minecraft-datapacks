function soaplib:lib/teleport/store
data modify storage soaplib:execute teleport.UUID set from entity @s UUID
$data modify storage soaplib:execute teleport.dimension set value "$(dimension)"
function soaplib:lib/teleport/tp with storage soaplib:execute teleport