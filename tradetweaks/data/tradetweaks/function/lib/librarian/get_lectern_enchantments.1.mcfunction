#> tradetweaks:lib/librarian/get_lectern_enchantments.1
# @context Villager, Positioned on jobsite

# Preconditions
execute unless predicate soaplib:api/villager/level/is_master run return fail
execute unless predicate soaplib:api/villager/job/is_librarian run return fail
execute unless function tradetweaks:lib/librarian/librarian_has_custom_trade run return fail
execute if entity @s[distance=15..] run return fail

# Set to guide if no template in lectern
execute unless function tradetweaks:lib/librarian/lectern_has_template run return run function tradetweaks:lib/librarian/get_lectern_enchantments.else
execute if function tradetweaks:lib/librarian/lectern_has_template run return run function tradetweaks:lib/librarian/get_lectern_enchantments.if
