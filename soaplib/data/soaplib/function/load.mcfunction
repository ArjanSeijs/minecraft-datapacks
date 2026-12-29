tellraw @a "> Soaplib Loaded"
function #soaplib:onload
schedule function soaplib:tick1s 1s

scoreboard objectives add soaplib.loop.index dummy
scoreboard objectives add soaplib.loop.success dummy
scoreboard objectives add soaplib.raycast.count dummy