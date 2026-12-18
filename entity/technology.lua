-- Tungsten Cargo Wagon and Tungsten Fluid Wagon technologies

data:extend({
    -- Cargo Wagon Technology
    {
        type = "technology",
        name = "tungsten-cargo-wagon",
        icon_size = 256,
        icon = "__base__/graphics/technology/railway.png",
        icon = "__tungsten-wagons__/graphics/technology/tungsten-cargo-wagon.png",
        effects = {
            {
                type = "unlock-recipe",
                recipe = "tungsten-cargo-wagon"
            },
        },
        prerequisites = { "railway", "tungsten-steel" },
        unit = {
            count = 750,
            ingredients = {
                { "automation-science-pack",  1 },
                { "logistic-science-pack",    1 },
                { "chemical-science-pack",    1 },
                { "production-science-pack",  1 },
                { "utility-science-pack",     1 },
                { "space-science-pack",       1 },
                { "metallurgic-science-pack", 1 },
            },
            time = 30
        },
        order = "c-g-a",
    },
    -- Fluid Wagon Technology
    {
        type = "technology",
        name = "tungsten-fluid-wagon",
        icon_size = 256,
        icon = "__tungsten-wagons__/graphics/technology/tungsten-fluid-wagon.png",
        effects = {
            {
                type = "unlock-recipe",
                recipe = "tungsten-fluid-wagon"
            }
        },
        prerequisites = { "fluid-wagon", "tungsten-steel" },
        unit = {
            count = 750,
            ingredients = {
                { "automation-science-pack",  1 },
                { "logistic-science-pack",    1 },
                { "chemical-science-pack",    1 },
                { "production-science-pack",  1 },
                { "utility-science-pack",     1 },
                { "space-science-pack",       1 },
                { "metallurgic-science-pack", 1 },
            },
            time = 30
        },
        order = "c-g-a-b",
    }
})
