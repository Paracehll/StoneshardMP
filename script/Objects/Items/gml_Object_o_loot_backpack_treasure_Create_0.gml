event_inherited();
inv_object = 300;
number = 0;
is_container = true;
container_type = 6883;
contentType = 4769;

if (__is_undefined(ds_map_find_value(data, "lootList")))
    ds_map_add_list(data, "lootList", __dsDebuggerListCreate());

cells_x_size = 4;
cells_y_size = 3;
