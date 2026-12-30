return {
  type = "recipe",
  name = "tungsten-offshore-pump",
  categories = { "metallurgy" },
  enabled = false,
  ingredients = {
    { type = "item", name = "electric-engine-unit", amount = 2 },
    { type = "item", name = "tungsten-pipe", amount = 3 },
    { type = "item", name = "advanced-circuit", amount = 1 }
  },
  results = {
    { type = "item", name = "tungsten-offshore-pump", amount = 1 }
  },
  surface_conditions = {
    {
      max = 4000,
      min = 4000,
      property = "pressure"
    }
  }
}
