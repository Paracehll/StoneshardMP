event_inherited();
inv_object = 9683;
number = 0;
is_container = true;
container_type = 9682;
contentType = 4770;
cells_x_size = 5;
cells_y_size = 12;

if (__is_undefined(ds_map_find_value(data, "lootList")))
    ds_map_add_list(data, "lootList", __dsDebuggerListCreate());
