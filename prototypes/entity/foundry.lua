require("lib.pipe-graphics")

local foundry = data.raw["assembling-machine"]["foundry"]
replace_pipe_covers(foundry, "__tungsten-pipes__/graphics/entity/tungsten-pipe-covers/tungsten-pipe-cover")
replace_foundry_pipe_connections(foundry, "__tungsten-pipes__/graphics/entity/foundry/foundry")

for _, fluid_box in pairs(data.raw["assembling-machine"]["foundry"].fluid_boxes) do
  if type(fluid_box) == "table" then
    if fluid_box.pipe_connections then
      for _, connection in pairs(fluid_box.pipe_connections) do
        connection.connection_category = { "molten" }
      end
    end
  end
end
