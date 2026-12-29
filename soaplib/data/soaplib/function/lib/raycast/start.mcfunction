$scoreboard players set #soaplib soaplib.raycast.count $(steps)

$execute at @s anchored eyes positioned ^ ^ ^ anchored feet rotated as @s \
    run function soaplib:lib/raycast/step {callback: "$(callback)", cb_args : $(cb_args), has_hit_cb : "$(has_hit_cb)", on_step_cb : "$(on_step_cb)", step_size : $(step_size)}