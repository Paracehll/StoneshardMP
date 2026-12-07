depth = -y + 71;

if (!is_visisble_lock)
    visible = is_visible();

event_user(2);

if (is_tile_grid_region)
    scr_tile_mark_region_update(tile_region_size);
else
    scr_tile_mark_update();
