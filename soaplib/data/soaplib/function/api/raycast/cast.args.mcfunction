#> soaplib:api/raycast/cast.args
# Execute function at raytraced position
# @input callback
#   The callback function on success on the raytraced position
#   The context will be the execution context but positioned on the first location wher has_hit_cb returns a success
# @input cb_args
#   Arguments passed to the callback function
# @input has_hit_cb
#   function that should return success on a hit or fail otherwise
# @input on_step_cb
#    function that runs on every step, usefull for showing raycast trail 
#    for example: "soaplib:api/raycast/callback/poof" 
#    The context will be the execution context but positioned on the current ray trace step
# @input step_size
#    The step size, good value for testing for entities : 0.5, for blocks: 0.3
# @input steps
#   The amount of steps before failing

$function soaplib:lib/raycast/start {callback: "$(callback)", cb_args : $(cb_args), has_hit_cb : "$(has_hit_cb)", on_step_cb : "$(on_step_cb)", step_size : $(step_size), steps : $(steps)}