$data modify storage soaplib:execute dyn_with_storage set from storage $(api_args_storage) $(api_args_path)
$data modify storage soaplib:execute dyn_with_storage.callback set from $(cb_storage) $(cb_path)
$data modify storage soaplib:execute dyn_with_storage.cb_args set value $(cb_args)
$function $(api).args with storage soaplib:execute dyn_with_storage