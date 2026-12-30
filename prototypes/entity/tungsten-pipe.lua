require("lib.pipe-graphics")

local tungsten_pipe = table.deepcopy(data.raw["pipe"]["pipe"])
tungsten_pipe.name = "tungsten-pipe"
tungsten_pipe.minable.result = "tungsten-pipe"
tungsten_pipe.fast_replaceable_group = "tungsten-pipe"
tungsten_pipe.heating_energy = "50kW"
tungsten_pipe.fluid_box.max_pipeline_extent = 160
tungsten_pipe.corpse = "tungsten-pipe-remnants"
tungsten_pipe.icon = "__tungsten-pipes__/graphics/icons/tungsten-pipe.png"
tungsten_pipe.resistances = {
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

for _, connection in pairs(tungsten_pipe.fluid_box.pipe_connections) do
  connection.connection_category = { "molten" }
end

replace_pipe_covers(tungsten_pipe, "__tungsten-pipes__/graphics/entity/tungsten-pipe-covers/tungsten-pipe-cover")
replace_pipe_pictures(tungsten_pipe, "__tungsten-pipes__/graphics/entity/tungsten-pipe/tungsten-pipe")

return tungsten_pipe
