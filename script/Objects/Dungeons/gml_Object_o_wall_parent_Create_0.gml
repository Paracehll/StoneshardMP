event_inherited();
edge_draw = false;
placelist = [0, 0];

with (o_controller)
    ds_grid_set_ext(ext_wall_grid, other.x div 26, other.y div 26, other);
