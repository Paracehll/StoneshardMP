if (activation_duration > 0)
    tile_grid_marked = true;
else
    tile_grid_marked = false;

event_inherited();
depth = -y - 20;

if (is_activate)
    image_alpha = lerp(image_alpha, 1, 0.1);
