-- Makes it so that pumps can output to tungsten pipes and foundries
for _, connection in pairs(data.raw["pump"]["pump"].fluid_box.pipe_connections) do
  if connection.flow_direction == "output" then
    connection.connection_category = { "default", "molten" }
  end
end
