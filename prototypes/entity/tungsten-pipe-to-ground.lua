require("lib.pipe-graphics")

local tungsten_pipe_to_ground = table.deepcopy(data.raw["pipe-to-ground"]["pipe-to-ground"])
tungsten_pipe_to_ground.name = "tungsten-pipe-to-ground"
tungsten_pipe_to_ground.minable.result = "tungsten-pipe-to-ground"
tungsten_pipe_to_ground.fast_replaceable_group = "tungsten-pipe"
tungsten_pipe_to_ground.heating_energy = "500kW"
tungsten_pipe_to_ground.fluid_box.max_pipeline_extent = 160
tungsten_pipe_to_ground.corpse = "tungsten-pipe-to-ground-remnants"
tungsten_pipe_to_ground.icon = "__tungsten-pipes__/graphics/icons/tungsten-pipe-to-ground.png"
tungsten_pipe_to_ground.resistances = {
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

for _, connection in pairs(tungsten_pipe_to_ground.fluid_box.pipe_connections) do
  connection.connection_category = { "molten" }
  if connection.direction == 8 then
    connection.max_underground_distance = 8
  end
end

replace_pipe_covers(tungsten_pipe_to_ground, "__tungsten-pipes__/graphics/entity/tungsten-pipe-covers/tungsten-pipe-cover")
replace_pipe_to_ground_pictures(tungsten_pipe_to_ground, "__tungsten-pipes__/graphics/entity/tungsten-pipe-to-ground/tungsten-pipe-to-ground")

return tungsten_pipe_to_ground
