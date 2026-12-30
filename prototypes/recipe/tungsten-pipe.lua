return {
  type = "recipe",
  name = "tungsten-pipe",
  categories = { "metallurgy" },
  enabled = false,
  ingredients = {
    { type = "item", name = "tungsten-plate", amount = 1 }
  },
  results = {
    { type = "item", name = "tungsten-pipe", amount = 1 }
  },
  surface_conditions = {
    {
      max = 4000,
      min = 4000,
      property = "pressure"
    }
  }
}
