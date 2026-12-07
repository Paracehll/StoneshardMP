event_inherited();
var _list = ds_map_find_value(data, "lootList");

if (ds_list_empty(_list))
{
    i_index = 1;
}
else
{
    i_index = 0;
    
    if (!select)
    {
        if (draw_full_ico)
            draw_sprite(s_ico_backpackfull, 0, x, y + sprite_height);
        
        if (!is_open && draw_stack)
        {
            var _stack = ds_map_find_value(data, "Stack");
            
            if (_stack > 0)
                scr_draw_text_transformed_shadow(x + 1, y + draw_stack_shift, _stack, 0.5, 0.5, 0, 16777215, image_alpha);
        }
    }
}
