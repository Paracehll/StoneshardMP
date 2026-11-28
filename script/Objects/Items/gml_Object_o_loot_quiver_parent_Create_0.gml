event_inherited();
image_speed = 0;
number = 0;
is_container = true;
container_type = 4761;
shift_x = 52;
cells_x_size = 3;
container_sprite = 6364;
button_shift = 0;
contentType = 5276;

if (__is_undefined(ds_map_find_value(data, "lootList")))
    ds_map_add_list(data, "lootList", __dsDebuggerListCreate());
