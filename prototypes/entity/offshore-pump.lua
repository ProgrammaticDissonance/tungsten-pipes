-- Makes it so that offshore pumps can't be placed in lava
data.raw["offshore-pump"]["offshore-pump"].tile_buildability_rules[2].colliding_tiles.layers = { lava_tile = true }
