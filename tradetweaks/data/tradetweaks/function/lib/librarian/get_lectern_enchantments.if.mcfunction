# If modified through enchant command or creative the enchantments will be in enchantments instead of stored_enchantments
data modify block ~ ~ ~ Book.components."minecraft:stored_enchantments" merge from block ~ ~ ~ Book.components."minecraft:enchantments"
data modify block ~ ~ ~ Book.components."enchantments" set value {}

execute if predicate soaplib:api/villager/job/is_librarian run \
    function soaplib:api/villager/trade/set.items \
    {\
        index: {sell:{components:{"minecraft:custom_data":{"tradetweaks:guide":1}}}},\
        buy: {id: "minecraft:emerald", count: 25}, \
        buyB: {id: "minecraft:book", count: 1}, \
        sell: {\
            id: "minecraft:enchanted_book",\
            count: 1, \
            components: {\
                "minecraft:custom_data": {"tradetweaks:enchanted_book":1},\
            }\
        },\
    }

# Update the enchantments
data modify entity @s Offers.Recipes[{sell:{components:{"minecraft:custom_data":{"tradetweaks:enchanted_book":1}}}}].sell.components."minecraft:stored_enchantments" \
        set from block ~ ~ ~ Book.components."minecraft:stored_enchantments"