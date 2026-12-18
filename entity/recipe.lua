-- Tungsten Cargo Wagon and Tungsten Fluid Wagon recipes

-- Cargo Wagon Recipe
data:extend({
    {
        type = "recipe",
        name = "tungsten-cargo-wagon",
        enabled = false,
        ingredients = {
            {
                type = "item",
                name = "iron-gear-wheel",
                amount = 10
            },
            {
                type = "item",
                name = "iron-plate",
                amount = 20
            },
            {
                type = "item",
                name = "tungsten-plate",
                amount = 20
            },
            {
                type = "item",
                name = "cargo-wagon",
                amount = 2
            }
        },
        energy_required = 1,
        results = { {
            type = "item",
            name = "tungsten-cargo-wagon",
            amount = 1
        } }
    },
})

-- Fluid Wagon Recipe
data:extend({
    {
        type = "recipe",
        name = "tungsten-fluid-wagon",
        enabled = false,
        ingredients = {
            {
                type = "item",
                name = "fluid-wagon",
                amount = 2
            },
            {
                type = "item",
                name = "iron-gear-wheel",
                amount = 10
            },
            {
                type = "item",
                name = "iron-plate",
                amount = 20
            },
            {
                type = "item",
                name = "tungsten-plate",
                amount = 20
            }
        },
        energy_required = 1.5,
        results = { {
            type = "item",
            name = "tungsten-fluid-wagon",
            amount = 1
        } }
    },
})
