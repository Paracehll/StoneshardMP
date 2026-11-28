if (!is_open)
{
    var _x = select ? (global.guiMouseX + select_offset_x) : (x + draw_offset_x);
    var _y = select ? (global.guiMouseY + select_offset_y) : (y + draw_offset_y);
    var _loot_list = ds_map_find_value(data, "lootList");
    var _size = ds_list_size(_loot_list);
    var i = _size - 1;
    
    while (i >= 0)
    {
        var _item = ds_list_find_value(_loot_list, i);
        var _sprite = ds_map_find_value(slot_data, ds_list_find_value(_item, 0));
        var num = string(61 + i);
        var ourheadis = "s_inv_leaf";
        var myshaftis = "arrow";
        
        switch (_sprite[0])
        {
            case "s_inv_lsa_":
                ourheadis = "s_inv_leaf";
                myshaftis = "arrow";
                break;
            
            case "s_inv_bha_":
                ourheadis = "s_inv_broad";
                myshaftis = "arrow";
                break;
            
            case "s_inv_ba_":
                ourheadis = "s_inv_bodkin";
                myshaftis = "arrow";
                break;
            
            case "s_inv_lsb_":
                ourheadis = "s_inv_leaf";
                myshaftis = "bolt";
                break;
            
            case "s_inv_cbb_":
                ourheadis = "s_inv_broad";
                myshaftis = "bolt";
                break;
            
            case "s_inv_bb_":
                ourheadis = "s_inv_bodkin";
                myshaftis = "bolt";
                break;
        }
        
        _asset = asset_get_index(ourheadis + myshaftis + num);
        
        if (_asset != -1)
            draw_sprite_ext(_asset, 0, _x, _y, 1, 1, 0, c_white, image_alpha);
        
        i--;
    }
}
