event_inherited();
ds_map_add(data, "Stack", 0);

if (__is_undefined(ds_map_find_value(data, "lootList")))
    ds_map_add_list(data, "lootList", __dsDebuggerListCreate());

can_broke = false;
is_container = true;
is_open = false;
container_type = 4759;
contentType = 4769;
shift_x = -4;
draw_stack = false;
draw_full_ico = false;
