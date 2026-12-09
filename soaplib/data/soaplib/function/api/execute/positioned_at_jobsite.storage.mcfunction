#> soaplib:api/execute/jobsite.storage
# Equivlant to `/function <callback> with <storage> <path>` executed at villager jobsite
# @api
#   /function soaplib:api/execute/jobsite.storage {callback: "some_function", storage:"storage", path: "path.to.value"}
# @input callback
# @input storage
# @input path

execute unless data entity @s Brain.memories."minecraft:job_site" run return fail
data modify storage soaplib:execute positioned.x set from entity @s Brain.memories."minecraft:job_site".value.pos[0]
data modify storage soaplib:execute positioned.y set from entity @s Brain.memories."minecraft:job_site".value.pos[1]
data modify storage soaplib:execute positioned.z set from entity @s Brain.memories."minecraft:job_site".value.pos[2]
data modify storage soaplib:execute positioned.dimension set from entity @s Brain.memories."minecraft:job_site".value.dimension

$return run function soaplib:api/execute/with_storage.storage {\
    api : "api/execute/positioned",\
    api_args_storage : "soaplib:execute",\
    api_args_path : "positioned",\
    callback : "$(callback)",\
    cb_args_storage : "$(cb_args_storage)",\
    cb_args_path : "$(cb_args_path)" \
}