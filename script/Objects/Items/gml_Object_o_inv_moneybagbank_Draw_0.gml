var _list = ds_map_find_value(data, "lootList");

if (ds_list_empty(_list))
    i_index = 1;
else
    i_index = 0;

event_inherited();

if (!select && !is_open)
{
    var _stack = 0;
    
    if (i_index == 0)
        _stack = ds_map_find_value(data, "Stack");
    
    if (_stack > 0)
        scr_draw_text_transformed_shadow(x + 1, y + draw_stack_shift, _stack, 0.5, 0.5, 0, 16777215, image_alpha);
}
