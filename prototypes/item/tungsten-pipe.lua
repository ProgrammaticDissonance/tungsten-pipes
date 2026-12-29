local tungsten_pipe = table.deepcopy(data.raw["item"]["pipe"])
tungsten_pipe.name = "tungsten-pipe"
tungsten_pipe.place_result = "tungsten-pipe"
tungsten_pipe.default_import_location = "vulcanus"
tungsten_pipe.icon = "__tungsten-pipes__/graphics/icons/tungsten-pipe.png"
tungsten_pipe.icon_size = 64

return tungsten_pipe
