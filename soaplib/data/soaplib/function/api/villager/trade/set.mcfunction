#> tradetweaks:lib/set_trade
# @api
# @input index
#   Trade index accessor (number or partial object)
# @input trade
#   {xp: int, 
#   buy: {id: id, count: int}, 
#   sell: {id: id, count: int}, 
#   priceMultiplier: float, 
#   maxUses: int, 
#   demand: int}

$data modify entity @s Offers.Recipes[$(index)] set value $(trade)