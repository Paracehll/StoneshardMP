event_inherited();
container_type = 4761;
contentType = 5276;
shift_x = 52;
scr_consum_atr(7);
container_sprite = 6363;

if (!object_is_ancestor(object_index, o_loot))
{
    slot_data = __dsDebuggerMapCreate();
    ds_map_add(slot_data, "o_inv_arrows", ["s_inv_lsa_", 7061]);
    ds_map_add(slot_data, "o_inv_broadhead_arrows", ["s_inv_bha_", 7064]);
    ds_map_add(slot_data, "o_inv_bodkin_arrows", ["s_inv_ba_", 7063]);
    
    update_ammo_order = function()
    {
        var _list = ds_map_find_value(data, "lootList");
        var _size = ds_list_size(_list);
        ammo_order = [];
        
        for (var i = 0; i < _size; i++)
        {
            var _item = ds_list_find_value(_list, i);
            var _item_id = ds_list_find_value(_item, 0);
            
            if (!scr_array_contains(ammo_order, _item_id))
                array_push(ammo_order, _item_id);
        }
    };
}

can_equip = true;
char_sprite = -4;
slot = "arrow";
button_shift = 0;
draw_stack_shift = 70;
cells_x_size = 3;
cells_y_size = 3;
stack_limit = 20;
pickup_sound = 2451;
drop_gui_sound = 499;
