#> soaplib:api/array/loop
# @api
# @input array - The array to loop over
# @input callback - The function to call on every item
#    _index_, _value_, arg1, arg2, arg3, ... => 0 (break) | >= 1 (continue)
# @input args
#   {arg1: value1, arg2: value, arg: value3}
# @return The sum of the return values in the callback til a break
$return run function soaplib:lib/array/loop/start {array:$(array), callback:"$(callback)", cb_args:$(cb_args)}