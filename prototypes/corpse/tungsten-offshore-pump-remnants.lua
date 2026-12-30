local tungsten_offshore_pump_remnants = table.deepcopy(data.raw["corpse"]["offshore-pump-remnants"])
tungsten_offshore_pump_remnants.name = "tungsten-offshore-pump-remnants"
tungsten_offshore_pump_remnants.localised_name[2][1] = "entity-name.tungsten-offshore-pump"
tungsten_offshore_pump_remnants.animation[1].filename = "__tungsten-pipes__/graphics/entity/tungsten-offshore-pump/remnants/tungsten-offshore-pump-remnants-variation-1.png"
tungsten_offshore_pump_remnants.animation[2].filename = "__tungsten-pipes__/graphics/entity/tungsten-offshore-pump/remnants/tungsten-offshore-pump-remnants-variation-2.png"
tungsten_offshore_pump_remnants.icon = "__tungsten-pipes__/graphics/icons/tungsten-offshore-pump.png"

return tungsten_offshore_pump_remnants
