event_inherited();
container_type = 1203;
contentType = 3192;
slot = "sling_ammo";

if (!object_is_ancestor(object_index, o_loot))
{
    __dsDebuggerMapClear(slot_data);
    ds_map_add(slot_data, "o_inv_ammo_bullet", ["", 9788]);
    ds_map_add(slot_data, "o_inv_ammo_metal", ["", 14538]);
    ds_map_add(slot_data, "o_inv_ammo_stone", ["", 16763]);
}

draw_stack_shift = 43;
cells_x_size = 2;
cells_y_size = 2;
stack_limit = 10;
