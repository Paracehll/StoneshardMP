event_inherited();

if (!empty && is_drawning)
{
    if (!select)
    {
        var _sx = x + 1;
        var _sy = (y + sprite_height) - global.f_dmg_height;
        
        if (!is_open)
        {
            var _loot_list = ds_map_find_value(data, "lootList");
            var _size = ds_list_size(_loot_list);
            
            if (_size > 0)
            {
                var _stack = 0;
                
                for (var i = 0; i < _size; i++)
                {
                    var _item = ds_list_find_value(_loot_list, i);
                    _stack += ds_list_find_value(_item, 6);
                }
                
                scr_draw_text_transformed_shadow(_sx, _sy, _stack, 0.5, 0.5, 0, 16777215, image_alpha);
            }
        }
        else
        {
            var _stack = 0;
            var _owner = container_id;
            
            with (o_inv_ammunition_parent)
            {
                if (owner == _owner && !select)
                    _stack += stack;
            }
            
            if (_stack > 0)
                scr_draw_text_transformed_shadow(_sx, _sy, _stack, 0.5, 0.5, 0, 16777215, image_alpha);
        }
    }
}
