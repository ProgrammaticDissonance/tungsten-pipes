function replace_pipe_covers(entity, path)
  if entity.fluid_box then
    for _, cardinal_direction in ipairs({ "east", "north", "south", "west" }) do
      entity.fluid_box.pipe_covers[cardinal_direction].layers[1].filename = path .. "-" .. cardinal_direction .. ".png"
    end
  elseif entity.fluid_boxes then
    for _, fluid_box in ipairs(entity.fluid_boxes) do
      for _, cardinal_direction in ipairs({ "east", "north", "south", "west" }) do
        fluid_box.pipe_covers[cardinal_direction].layers[1].filename = path .. "-" .. cardinal_direction .. ".png"
      end
    end
  end
end

function replace_pipe_pictures(entity, path)
  local pipe_pictures = entity.pictures
  for _, pipe_direction in ipairs({
    "corner_down_left", "corner_down_right", "corner_up_left", "corner_up_right", "cross",
    "ending_down", "ending_left", "ending_right", "ending_up", "horizontal_window_background",
    "straight_horizontal", "straight_horizontal_window", "straight_vertical", "straight_vertical_single",
    "straight_vertical_window", "t_down", "t_left", "t_right", "t_up", "vertical_window_background"
  }) do
    pipe_pictures[pipe_direction].filename = path .. "-" .. pipe_direction:gsub("_", "-") .. ".png"
  end
end

function replace_pipe_to_ground_pictures(entity, path)
  local pipe_to_ground_pictures = entity.pictures
  for direction, cardinal_direction in pairs({ right = "east", up = "north", down = "south", left = "west" }) do
    pipe_to_ground_pictures[cardinal_direction].filename = path .. "-" .. direction .. ".png"
  end
end

function replace_offshore_pump_graphics(entity, path)
  local offshore_pump_graphics = entity.graphics_set
  for _, cardinal_direction in ipairs({ "east", "north", "south", "west" }) do
    local capitalized_cardinal_direction = cardinal_direction:gsub("^%l", string.upper)
    offshore_pump_graphics.animation[cardinal_direction].layers[1].filename = path .. "_" .. capitalized_cardinal_direction .. ".png"
    offshore_pump_graphics.base_pictures[cardinal_direction].filename = path .. "_" .. capitalized_cardinal_direction .. "-legs.png"
    offshore_pump_graphics.underwater_pictures[cardinal_direction].filename = path .. "_" .. capitalized_cardinal_direction .. "-underwater.png"
  end
end

function replace_foundry_pipe_connections(entity, path)
  for _, working_visualisation in ipairs(entity.graphics_set.working_visualisations) do
    if working_visualisation.name then
      if working_visualisation.name == "output-pipe" then
        for _, cardinal_direction  in ipairs({ "east", "north", "south", "west" }) do
          working_visualisation[cardinal_direction .. "_animation"].filename = path .. "-pipe-connections-" .. cardinal_direction .. ".png"
        end
      elseif working_visualisation.name == "input-pipe" then
        for cardinal_direction, inverted_cardinal_direction  in pairs({ east = "west", north = "south", south = "north", west = "east" }) do
          working_visualisation[cardinal_direction .. "_animation"].filename = path .. "-pipe-connections-" .. inverted_cardinal_direction .. ".png"
        end
      end
    end
  end
end
