event_inherited();
inv_object = 4774;
number = 0;
is_container = true;
container_type = 4758;
contentType = 4770;
cells_x_size = 5;
cells_y_size = 4;

if (__is_undefined(ds_map_find_value(data, "lootList")))
    ds_map_add_list(data, "lootList", __dsDebuggerListCreate());
