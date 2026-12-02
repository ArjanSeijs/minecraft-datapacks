#> soaplib:api/execute/jobsite.args
# Equivlant to `/function <function> <args>` executed at villager jobsite
# @api
# @example
#   /function soaplib:api/execute/jobsite.args {function: "some_function", args : {arg1:"value1"}}
# @input function
# @input args

execute unless data entity @s Brain.memories."minecraft:job_site" run return fail
data modify storage soaplib:execute positioned.x set from entity @s Brain.memories."minecraft:job_site".value.pos[0]
data modify storage soaplib:execute positioned.y set from entity @s Brain.memories."minecraft:job_site".value.pos[1]
data modify storage soaplib:execute positioned.z set from entity @s Brain.memories."minecraft:job_site".value.pos[2]
data modify storage soaplib:execute positioned.dimension set from entity @s Brain.memories."minecraft:job_site".value.dimension
$data modify storage soaplib:execute positioned.function set value "$(function)"
$data modify storage soaplib:execute positioned.args set value $(args)

return run function soaplib:api/execute/positioned.args with storage soaplib:execute positioned