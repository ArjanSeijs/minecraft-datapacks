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

$data modify storage tradetweaks:temp trade set from entity @s Offers.Recipes[$(index)]
$data modify storage tradetweaks:temp trade.sell set value $(sell)
$data modify storage tradetweaks:temp trade.buy set value $(buy)
$data modify storage tradetweaks:temp trade.buyB set value $(buyB)
$data modify entity @s Offers.Recipes[$(index)] set from storage tradetweaks:temp trade