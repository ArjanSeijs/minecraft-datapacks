#> soaplib:api/execute/positioned.args
# Execute function with arguments at specific position
# equivalent to `/function <function> <args>` executed at position x y z in dimension
# @api
# @see soaplib:api/execute/positioned.storage
# @example
#   /function soaplib:api/execute/positioned.args {function: "some_function", args : {arg1:"value1"}, x : 10, y : 20, z : 30, dimension:"minecraft:overworld"}
# @input x
# @input y
# @input z
# @input dimension
# @input function
# @input args
$return run execute positioned $(x) $(y) $(z) in $(dimension) run function $(function) $(args)