local tungsten_pipe_to_ground = table.deepcopy(data.raw["item"]["pipe-to-ground"])
tungsten_pipe_to_ground.name = "tungsten-pipe-to-ground"
tungsten_pipe_to_ground.place_result = "tungsten-pipe-to-ground"
tungsten_pipe_to_ground.default_import_location = "vulcanus"
tungsten_pipe_to_ground.icon = "__tungsten-pipes__/graphics/icons/tungsten-pipe-to-ground.png"
tungsten_pipe_to_ground.icon_size = 64

return tungsten_pipe_to_ground
