event_inherited();
contentType = 5281;
slot = "bolt";

if (!object_is_ancestor(object_index, o_loot))
{
    __dsDebuggerMapClear(slot_data);
    ds_map_add(slot_data, "o_inv_leafshaped_bolts", ["s_inv_lsb_", 7066]);
    ds_map_add(slot_data, "o_inv_broadhead_bolts", ["s_inv_cbb_", 7072]);
    ds_map_add(slot_data, "o_inv_bodkin_bolts", ["s_inv_bb_", 7067]);
}

draw_stack_shift = 43;
cells_x_size = 2;
cells_y_size = 2;
