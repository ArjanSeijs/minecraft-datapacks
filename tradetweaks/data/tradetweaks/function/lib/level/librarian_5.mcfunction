execute if predicate soaplib:api/villager/job/is_librarian run \
    function soaplib:api/villager/trade/prepend \
    {\
        trade: {\
            xp: 2, \
            priceMultiplier: 0.05f, \
            maxUses: 256, \
            demand: -32,\
            buy: {id: "minecraft:emerald", count: 1}, \
            buyB: {id: "minecraft:book", count: 1}, \
            sell: {\
                id: "minecraft:written_book",\
                count: 1, \
                components: {\
                    "minecraft:written_book_content": {\
                        title: "✦ Enchanters Guide ✦",\
                        author: "Villager #427",\
                        generation: 3,\
                        pages: [\
                        [\
                            {text: "Enchanters Guide", bold: true},\
                        ]\
                        ]\
                    },\
                    "minecraft:rarity": "uncommon",\
                    "minecraft:custom_data": {"tradetweaks:guide":1},\
                }\
            },\
            demand: -32\
        }\
    }