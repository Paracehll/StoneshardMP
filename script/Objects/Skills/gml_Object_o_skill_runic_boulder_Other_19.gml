with (o_player)
    scr_setside(6999);

var _cur = 2131;

with (o_skill_tile_indicator)
{
    if (image_alpha != 1)
    {
        _cur = 2136;
        
        with (o_controller)
            event_user(2);
    }
}

with (o_floor_target)
    cursor = _cur;
