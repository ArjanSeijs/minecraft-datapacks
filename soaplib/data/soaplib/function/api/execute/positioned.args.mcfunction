#> soaplib:api/execute/positioned.args
# Execute function with arguments at specific position
# equivalent to `/function <callback> <cb_args>` executed at position x y z in dimension
# @api
# @see soaplib:api/execute/positioned.storage
# @example
#   /function soaplib:api/execute/positioned.args {callback: "some_function", cb_args : {arg1:"value1"}, x : 10, y : 20, z : 30, dimension:"minecraft:overworld"}
# @input x
# @input y
# @input z
# @input dimension
# @input callback
# @input cb_args
$return run execute positioned $(x) $(y) $(z) in $(dimension) run function $(callback) $(cb_args)