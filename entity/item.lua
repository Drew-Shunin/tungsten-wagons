-- Tungsten Cargo Wagon and Tungsten Fluid Wagon items

data:extend({
    -- Cargo Wagon
    {
        type = "item-with-entity-data",
        name = "tungsten-cargo-wagon",
        icon = "__tungsten-wagons__/graphics/icons/cargo-wagon.png",
        icon_size = 64,
        subgroup = "train-transport",
        order = "c[rolling-stock]-bb[cargo-wagon]",
        place_result = "tungsten-cargo-wagon",
        stack_size = 5
    },
    -- Fluid Wagon
    {
        type = "item-with-entity-data",
        name = "tungsten-fluid-wagon",
        icon = "__tungsten-wagons__/graphics/icons/fluid-wagon.png",
        icon_size = 64,
        subgroup = "train-transport",
        order = "c[rolling-stock]-cc[fluid-wagon]",
        place_result = "tungsten-fluid-wagon",
        stack_size = 5
    },
})

-- Space Exploration compatibility
if mods["space-exploration"] then
    local types = { "item", "item-with-entity-data" }
    local function change_subgroup(name, subgroup, order)
        for _, type in pairs(types) do
            if data.raw[type][name] then
                data.raw[type][name].subgroup = subgroup
                if order then
                    data.raw[type][name].order = order
                end
            end
        end
        if data.raw.recipe[name] then
            if data.raw.recipe[name].subgroup then
                data.raw.recipe[name].subgroup = subgroup
                if order then
                    data.raw.recipe[name].order = order
                end
            end
        end
    end
    change_subgroup("tungsten-cargo-wagon", "rail", "b")
    change_subgroup("tungsten-fluid-wagon", "rail", "b")
end
