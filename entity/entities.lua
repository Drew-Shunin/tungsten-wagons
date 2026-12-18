-- Tungsten Cargo Wagon and Tungsten Fluid Wagon entities

local twagon = util.table.deepcopy(data.raw["cargo-wagon"]["cargo-wagon"])
twagon.name = "tungsten-cargo-wagon"
twagon.icon = "__tungsten-wagons__/graphics/icons/cargo-wagon.png"
twagon.inventory_size = 60
-- Tungsten is denser than steel: 1.5x the vanilla wagon weight. Acceleration
-- and braking are inversely proportional to total train weight.
twagon.weight = 1500
twagon.minable.mining_time = 1
twagon.minable.result = "tungsten-cargo-wagon"
-- Share an explicit fast replaceable group with the base cargo wagon so the
-- upgrade planner can upgrade regular cargo wagons to this one. The vanilla
-- wagon leaves the group unset, which the game resolves per entity name, so
-- both entities need the same explicit group.
twagon.fast_replaceable_group = "cargo-wagon"
data.raw["cargo-wagon"]["cargo-wagon"].fast_replaceable_group = "cargo-wagon"
-- regular cargo wagons auto-upgrade to the tungsten cargo wagon
data.raw["cargo-wagon"]["cargo-wagon"].next_upgrade = "tungsten-cargo-wagon"
twagon.max_health = 800

twagon.minimap_representation.filename =
"__tungsten-wagons__/graphics/cargo-wagon/minimap-representation/cargo-wagon-minimap-representation.png"

twagon.selected_minimap_representation.filename =
"__tungsten-wagons__/graphics/cargo-wagon/minimap-representation/cargo-wagon-selected-minimap-representation.png"

twagon.corpse = "tungsten-cargo-wagon-remnants"
twagon.pictures.rotated.layers = {
    util.sprite_load("__tungsten-wagons__/graphics/cargo-wagon/cargo-wagon",
        {
            dice = 4,
            priority = "very-low",
            allow_low_quality_rotation = true,
            back_equals_front = true,
            direction_count = 128,
            scale = 0.5,
            usage = "train"
        }
    ),
    util.sprite_load("__base__/graphics/entity/cargo-wagon/cargo-wagon-shadow",
        {
            dice = 4,
            priority = "very-low",
            allow_low_quality_rotation = true,
            back_equals_front = true,
            draw_as_shadow = true,
            direction_count = 128,
            scale = 0.5,
            usage = "train"
        }
    )
}
twagon.horizontal_doors.layers = {
    util.sprite_load("__tungsten-wagons__/graphics/cargo-wagon/cargo-wagon-door-horizontal",
        {
            frame_count = 8,
            scale = 0.5,
            usage = "train"
        }
    )
}
twagon.vertical_doors.layers = {
    util.sprite_load("__tungsten-wagons__/graphics/cargo-wagon/cargo-wagon-door-vertical",
        {
            frame_count = 8,
            scale = 0.5,
            usage = "train"
        }
    )
}

-- Tungsten Fluid Wagon
local tfwagon = util.table.deepcopy(data.raw["fluid-wagon"]["fluid-wagon"])
tfwagon.name = "tungsten-fluid-wagon"
tfwagon.icon = "__tungsten-wagons__/graphics/icons/fluid-wagon.png"
tfwagon.capacity = 75000
-- Tungsten is denser than steel: 1.5x the vanilla wagon weight. Acceleration
-- and braking are inversely proportional to total train weight.
tfwagon.weight = 1500
tfwagon.minable.mining_time = 1
tfwagon.minable.result = "tungsten-fluid-wagon"
-- Share an explicit fast replaceable group with the base fluid wagon so the
-- upgrade planner can upgrade regular fluid wagons to this one.
tfwagon.fast_replaceable_group = "fluid-wagon"
data.raw["fluid-wagon"]["fluid-wagon"].fast_replaceable_group = "fluid-wagon"
-- regular fluid wagons auto-upgrade to the tungsten fluid wagon
data.raw["fluid-wagon"]["fluid-wagon"].next_upgrade = "tungsten-fluid-wagon"
tfwagon.max_health = 800

tfwagon.minimap_representation.filename =
"__tungsten-wagons__/graphics/fluid-wagon/minimap-representation/fluid-wagon-minimap-representation.png"

tfwagon.selected_minimap_representation.filename =
"__tungsten-wagons__/graphics/fluid-wagon/minimap-representation/fluid-wagon-selected-minimap-representation.png"

tfwagon.corpse = "tungsten-fluid-wagon-remnants"
tfwagon.pictures.rotated.layers = {
    util.sprite_load("__tungsten-wagons__/graphics/fluid-wagon/fluid-wagon",
        {
            dice = 4,
            priority = "very-low",
            allow_low_quality_rotation = true,
            back_equals_front = true,
            direction_count = 128,
            scale = 0.5,
            usage = "train"
        }
    ),
    util.sprite_load("__base__/graphics/entity/fluid-wagon/fluid-wagon-shadow",
        {
            dice = 4,
            priority = "very-low",
            allow_low_quality_rotation = true,
            back_equals_front = true,
            draw_as_shadow = true,
            direction_count = 128,
            scale = 0.5,
            usage = "train"
        }
    )
}

-- Elevated rails support
if mods["elevated-rails"] then
    -- Tungsten cargo wagon sloped graphics
    twagon.pictures.slope_angle_between_frames = 1.25
    twagon.pictures.slope_back_equals_front = true
    twagon.pictures.sloped.layers = {
        util.sprite_load("__tungsten-wagons__/graphics/elevated-rails/cargo-wagon/cargo-wagon-sloped",
            {
                dice = 4,
                priority = "very-low",
                back_equals_front = true,
                direction_count = 80,
                scale = 0.5,
                usage = "train"
            }
        ),
        util.sprite_load("__elevated-rails__/graphics/entity/cargo-wagon/cargo-wagon-sloped-shadow",
            {
                dice = 4,
                priority = "very-low",
                draw_as_shadow = true,
                direction_count = 80,
                scale = 0.5,
                usage = "train"
            }
        )
    }
    -- Tungsten fluid wagon sloped graphics
    tfwagon.pictures.slope_angle_between_frames = 1.25
    tfwagon.pictures.slope_back_equals_front = true
    tfwagon.pictures.sloped.layers = {
        util.sprite_load("__tungsten-wagons__/graphics/elevated-rails/fluid-wagon/fluid-wagon-sloped",
            {
                dice = 4,
                priority = "very-low",
                direction_count = 80,
                scale = 0.5,
                usage = "train"
            }
        ),
        util.sprite_load("__elevated-rails__/graphics/entity/fluid-wagon/fluid-wagon-sloped-shadow",
            {
                dice = 4,
                priority = "very-low",
                draw_as_shadow = true,
                direction_count = 80,
                scale = 0.5,
                usage = "train"
            }
        )
    }
end

data:extend({
    twagon,
    tfwagon
})
