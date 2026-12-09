#> soaplib:api/execute/dyn.args
# Pass the callback argument from a storage
# This is for api functions that follow the callback convention. Currently those are:
# - positioned.(args|storage)
# - positioned_at_job_site.(args|storage)
# For example instead of /function soaplib:postioned.args {x:value,y:value,z:value,callback:function, args:{callback_arg_1:value1,....}}
# /function dyn.args {
#       api: 'soaplib:api/execute/postioned', 
#       api_args : {x, y , z},
#       cb_storage: cb_storage, 
#       cb_path: cb_path:
#       cb_args:{callback_arg_1:value1,....}, 
#   }
# Where function is stored on cb_storage cb_path
# @api
# @input api
# @input api_args
# @input cb_storage
# @input cb_path
# @input cb_args_storage
# @input cb_args_path
$data modify storage soaplib:execute dyn set from value $(api_args)
$data modify storage soaplib:execute dyn.callback set from $(cb_storage) $(cb_path)
$data modify storage soaplib:execute dyn.cb_args_storage set value $(cb_args_storage)
$data modify storage soaplib:execute dyn.cb_args_path set value $(cb_args_path)
$function $(api).storage with storage soaplib:execute dyn