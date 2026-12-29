
# On success
$execute if function $(has_hit_cb) run return run function $(callback) $(cb_args)

# Step count
scoreboard players remove #soaplib soaplib.raycast.count 1
# On fail
execute if score #soaplib soaplib.raycast.count matches ..0 run return fail

# Callback
$function $(on_step_cb)

# Recursive call
$execute positioned ^ ^ ^$(step_size) run return \
    run function soaplib:lib/raycast/step {callback: "$(callback)", cb_args : $(cb_args), has_hit_cb : "$(has_hit_cb)", on_step_cb : "$(on_step_cb)", step_size : "$(step_size)"}
