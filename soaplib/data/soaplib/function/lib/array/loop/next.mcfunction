# Copy arguments for callback and set value and index
$data modify storage soaplib:execute loop.current set value $(cb_args)
execute store result storage soaplib:execute loop.current._index_ int 1 run scoreboard players get #soaplib soaplib.loop.index
data modify storage soaplib:execute loop.current._value_ set from storage soaplib:execute loop.array[0]

# Call the callback function and return on failure
$execute store result score #soaplib soaplib.loop.success \
    run function $(callback) with storage soaplib:execute loop.current
scoreboard players operation #soaplib soaplib.loop.sum += #soaplib soaplib.loop.success
execute if score #soaplib soaplib.loop.success matches 0 run return run scoreboard players get #soaplib soaplib.loop.sum

# Next iteration
scoreboard players add #soaplib soaplib.loop.index 1
data remove storage soaplib:execute loop.array[0]
$execute if data storage soaplib:execute loop.array[0] run return run function soaplib:lib/array/loop/next {cb_args:$(cb_args), callback:"$(callback)"}
return run scoreboard players get #soaplib soaplib.loop.sum