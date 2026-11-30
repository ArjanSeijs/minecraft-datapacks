#> soaplib:api/execute/positioned.storage
# Execute function with arguments at specific position
# equivalent to `/function <function> with <storage> <path>` executed at position x y z in dimension
# @api
# @see soaplib:api/execute/positioned.args
# @example
#   /function soaplib:api/execute/positioned.storage 
#   {function: "some_function", storage:"storage", path: "path.to.value", x : 10, y : 20, z : 30, dimension:"minecraft:overworld"}
# @input x
# @input y
# @input z
# @input dimension
# @input function
# @input storage
# @input path
$return run execute positioned $(x) $(y) $(z) in $(dimension) run function $(function) with $(storage) $(path)