require("util")
--cargo wagon corpse
local twcorpse = util.table.deepcopy(data.raw["corpse"]["cargo-wagon-remnants"])
twcorpse.name = "tungsten-cargo-wagon-remnants"
twcorpse.icon = "__tungsten-wagons__/graphics/icons/cargo-wagon.png"
twcorpse.animation.filename = "__tungsten-wagons__/graphics/remnants/tungsten-cargo-wagon-remnants.png"
--fluid wagon corpse
local tfwcorpse = util.table.deepcopy(data.raw["corpse"]["fluid-wagon-remnants"])
tfwcorpse.name = "tungsten-fluid-wagon-remnants"
tfwcorpse.icon = "__tungsten-wagons__/graphics/icons/fluid-wagon.png"
tfwcorpse.animation.filename = "__tungsten-wagons__/graphics/remnants/tungsten-fluid-wagon-remnants.png"
data.extend({
    twcorpse,
    tfwcorpse
})
