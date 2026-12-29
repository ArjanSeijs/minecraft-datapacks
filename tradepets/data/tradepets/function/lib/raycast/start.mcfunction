advancement revoke @s only tradepets:click
execute if score @s tradepets.cooldown matches 1.. run return fail
scoreboard players set @s tradepets.cooldown 3
function soaplib:api/raycast/cast.args {callback: "tradepets:lib/raycast/callback", cb_args : {woof:"Woof!"}, step_size : 0.5, on_step_cb : "soaplib:api/raycast/callback/poof", has_hit_cb : "tradepets:lib/raycast/has_hit", steps: 15}
