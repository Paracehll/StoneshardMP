if (!is_open && !ds_map_empty(slot_data))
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
        var _asset = __asset_get_index(_sprite[0] + string(cells_x_size) + "_" + string(i + 1));
        
        if (_asset != -1)
            draw_sprite_ext(_asset, 0, _x, _y, 1, 1, 0, c_white, image_alpha);
        
        i--;
    }
}
