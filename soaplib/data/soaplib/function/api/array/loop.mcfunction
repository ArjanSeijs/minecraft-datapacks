#> soaplib:api/array/loop
# @api
# @input array - The array to loop over
# @input callback - The function to call on every item
#    _index_, _value_, arg1, arg2, arg3, ... => 0 (break) | 1 (continue)
# @input args
#   {arg1: value1, arg2: value, arg: value3}
# @return The length of the loop
$function soaplib:lib/array/loop/start {array:$(array), callback:"$(callback)", args:$(args)}