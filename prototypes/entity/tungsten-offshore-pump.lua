require("lib.pipe-graphics")

local tungsten_offshore_pump = table.deepcopy(data.raw["offshore-pump"]["offshore-pump"])
tungsten_offshore_pump.name = "tungsten-offshore-pump"
tungsten_offshore_pump.minable.result = "tungsten-offshore-pump"
tungsten_offshore_pump.fast_replaceable_group = "lava-offshore-pump"
tungsten_offshore_pump.heating_energy = "50kW"
tungsten_offshore_pump.tile_buildability_rules[1].colliding_tiles.layers = { lava_tile = true }
tungsten_offshore_pump.tile_buildability_rules[2].required_tiles.layers = { lava_tile = true }
tungsten_offshore_pump.corpse = "tungsten-offshore-pump-remnants"
tungsten_offshore_pump.resistances = {
  {
    percent = 60,
    type = "acid"
  },
  {
    percent = 100,
    type = "fire"
  },
  {
    percent = 40,
    type = "impact"
  },
  {
    percent = 10,
    type = "physical"
  }
}

for _, connection in pairs(tungsten_offshore_pump.fluid_box.pipe_connections) do
  connection.connection_category = { "molten" }
end

replace_pipe_covers(tungsten_offshore_pump, "__tungsten-pipes__/graphics/entity/tungsten-pipe-covers/tungsten-pipe-cover")
replace_offshore_pump_graphics(tungsten_offshore_pump, "__tungsten-pipes__/graphics/entity/tungsten-offshore-pump/tungsten-offshore-pump")

return tungsten_offshore_pump
