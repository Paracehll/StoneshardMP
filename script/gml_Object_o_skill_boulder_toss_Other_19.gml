with (o_player)
    scr_setside(6999);

var _cur = 2131;

if (use_count == 1)
{
    with (o_skill_tile_indicator)
    {
        if (image_alpha != 1)
        {
            _cur = 2136;
            
            with (o_controller)
                event_user(2);
        }
    }
    
    if (_cur != 2136)
    {
        with (main_target)
            scr_wave_line_draw(x, y - 8 - image_index, mouse_x, mouse_y, 1.5, 16777215, 1, 0);
    }
}
else if (use_count == 2)
{
    _cur = scr_skillUITargetObject();
}

with (o_floor_target)
    cursor = _cur;
