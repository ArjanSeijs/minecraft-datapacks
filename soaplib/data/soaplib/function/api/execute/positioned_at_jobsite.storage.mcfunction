#> soaplib:api/execute/jobsite.storage
# Equivlant to `/function <function> with <storage> <path>` executed at villager jobsite
# @api
#   /function soaplib:api/execute/jobsite.storage {function: "some_function", storage:"storage", path: "path.to.value"}
# @input function
# @input storage
# @input path

execute unless data entity @s Brain.memories."minecraft:job_site" run return fail
data modify storage soaplib:execute positioned.x set from entity @s Brain.memories."minecraft:job_site".value.pos[0]
data modify storage soaplib:execute positioned.y set from entity @s Brain.memories."minecraft:job_site".value.pos[1]
data modify storage soaplib:execute positioned.z set from entity @s Brain.memories."minecraft:job_site".value.pos[2]
data modify storage soaplib:execute positioned.dimension set from entity @s Brain.memories."minecraft:job_site".value.dimension
$data modify storage soaplib:execute positioned.function set value "$(function)"
$data modify storage soaplib:execute positioned.storage set value "$(storage)"
$data modify storage soaplib:execute positioned.path set value "$(path)"

return run function soaplib:api/execute/positioned.storage with storage soaplib:execute positioned