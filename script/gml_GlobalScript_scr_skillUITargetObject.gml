function scr_skillUITargetObject()
{
    var _cur = 2131;
    
    if (target_group != -4)
    {
        _cur = 2136;
        
        with (o_skill_tile_indicator)
            visible = 0;
        
        with (target_group)
        {
            var _col = collision_point(mouse_x, mouse_y, id, false, false);
            
            if (instance_exists(_col))
            {
                if (instance_exists(_col) && _col.visible)
                    _cur = 2131;
            }
        }
    }
    
    if (_cur == 2136 && global.UI_is_on)
        scr_draw_text_transformed_shadow(mouse_x + 13 + 5, mouse_y + 13, ds_list_find_value(global.other_hover, 46), 0.5, 0.5, 0, 16777215);
    
    return _cur;
}
