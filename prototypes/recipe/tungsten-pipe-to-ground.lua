return {
  type = "recipe",
  name = "tungsten-pipe-to-ground",
  categories = { "metallurgy" },
  enabled = false,
  ingredients = {
    { type = "item", name = "tungsten-pipe", amount = 8 },
    { type = "item", name = "tungsten-plate", amount = 4 }
  },
  results = {
    { type = "item", name = "tungsten-pipe-to-ground", amount = 2 }
  },
  surface_conditions = {
    {
      max = 4000,
      min = 4000,
      property = "pressure"
    }
  }
}
