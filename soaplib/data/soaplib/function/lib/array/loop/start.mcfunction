$data modify storage soaplib:execute loop.array set value $(array)
scoreboard players set #soaplib soaplib.loop.index 0
$execute if data storage soaplib:execute loop.array[0] run function soaplib:lib/array/loop/next {args:$(args), callback:"$(callback)"}