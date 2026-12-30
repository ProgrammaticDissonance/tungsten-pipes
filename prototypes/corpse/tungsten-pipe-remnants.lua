local tungsten_pipe_remnants = table.deepcopy(data.raw["corpse"]["pipe-remnants"])
tungsten_pipe_remnants.name = "tungsten-pipe-remnants"
tungsten_pipe_remnants.localised_name[2][1] = "entity-name.tungsten-pipe"
tungsten_pipe_remnants.animation[1].filename = "__tungsten-pipes__/graphics/entity/tungsten-pipe/remnants/tungsten-pipe-remnants.png"
tungsten_pipe_remnants.animation[2].filename = "__tungsten-pipes__/graphics/entity/tungsten-pipe/remnants/tungsten-pipe-remnants.png"
tungsten_pipe_remnants.icon = "__tungsten-pipes__/graphics/icons/tungsten-pipe.png"

return tungsten_pipe_remnants
