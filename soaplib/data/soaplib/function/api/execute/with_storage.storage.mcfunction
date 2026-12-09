#> soaplib:api/execute/with.storage
# Pass the API specific arguments from a storage instead of directly,
# This is for api functions that follow the callback convention. Currently those are:
# - positioned.(args|storage)
# - positioned_at_job_site.(args|storage)
# For example instead of /function soaplib:postioned.args {x:value,y:value,z:value,callback:function, args:{callback_arg_1:value1,....}}
# /function with.args {api: 'soaplib:api/execute/postioned', callback: 'function', args:{callback_arg_1:value1,....}, storage : api_storage, path: api_storage}
# Where x y z is stored on api_storage, api_path
# @api
# @input callback
# @input api
#   api function with callback
# @input storage
# @input path
# @input args
#   Arguments passed to the callback
$data modify storage soaplib:execute with_storage set from storage $(api_args_storage) $(api_args_path)
$data modify storage soaplib:execute with_storage.callback set value "$(callback)"
$data modify storage soaplib:execute with_storage.cb_args_storage set value "$(cb_args_storage)"
$data modify storage soaplib:execute with_storage.cb_args_path set value "$(cb_args_path)"
$function $(api).storage with storage soaplib:execute with_storage