function scr_skillUITargetArea()
{
    var _cur = 2131;
    var _vis = collision_point(mouse_x, mouse_y, o_aoe_range, 0, 0);
    
    if (!_vis)
        _cur = 2136;
    
    with (o_skill_aoe_zone)
    {
        if (is_player(target))
            image_alpha = _cur == 2131;
    }
    
    if (_cur == 2136)
    {
        with (o_controller)
            event_user(2);
    }
    
    return _cur;
}
