#> tradetweaks:lib/librarian/get_lectern_enchantments.cb
# @context Villager, Positioned on jobsite

# Preconditions
execute unless predicate soaplib:api/villager/level/is_master run return fail
execute unless predicate soaplib:api/villager/job/is_librarian run return fail
execute unless predicate tradetweaks:librarian/has_custom_trade run return fail
execute if entity @s[distance=15..] run return fail

# Set enchanted book
execute if function tradetweaks:lib/librarian/lectern_has_template if predicate tradetweaks:librarian/has_guide_trade run \
    return run function tradetweaks:lib/librarian/get_lectern_enchantments.if
# Set to guide if no template in lectern
execute unless function tradetweaks:lib/librarian/lectern_has_template if predicate tradetweaks:librarian/has_enchanted_trade run \
    return run function tradetweaks:lib/librarian/get_lectern_enchantments.else
