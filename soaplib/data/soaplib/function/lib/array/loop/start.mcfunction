$data modify storage soaplib:execute loop.array set value $(array)
scoreboard players set #soaplib soaplib.loop.index 0
scoreboard players set #soaplib soaplib.loop.sum 0
$execute if data storage soaplib:execute loop.array[0] run return run function soaplib:lib/array/loop/next {cb_args:$(cb_args), callback:"$(callback)"}
return 0