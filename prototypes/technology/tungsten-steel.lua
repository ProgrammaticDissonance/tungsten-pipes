local tungsten_steel = data.raw["technology"]["tungsten-steel"]

table.insert(tungsten_steel.effects, { recipe = "tungsten-offshore-pump", type = "unlock-recipe" })
table.insert(tungsten_steel.effects, { recipe = "tungsten-pipe-to-ground", type = "unlock-recipe" })
table.insert(tungsten_steel.effects, { recipe = "tungsten-pipe", type = "unlock-recipe" })

if settings.startup["tungsten-pipes-easier-tungsten-steel"].value then
  tungsten_steel.prerequisites = { "foundry" }
  tungsten_steel.research_trigger = {
    fluid = "molten-iron",
    type = "craft-fluid"
  }
  data.raw["technology"]["metallurgic-science-pack"].prerequisites = { "tungsten-steel", "big-mining-drill" }
end
