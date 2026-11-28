if (can_broke)
{
    var _attackMode = global.attack_mode_on || hasOwner;
    scr_draw_self_stuff();
    scr_draw_self_effect_hit();
    
    if (instance_exists(highsign) && !position_meeting(mouse_x, mouse_y, id))
        scr_draw_highlight_ext(sprlight, image_index, _attackMode, true, 0.3);
    else
        scr_highlight_ext(sprlight, _attackMode);
}
else
{
    var _attackMode = hasOwner;
    draw_self();
    
    if (instance_exists(highsign) && !position_meeting(mouse_x, mouse_y, id))
        scr_draw_highlight(sprlight, image_index, _attackMode, true, 0.3);
    else
        scr_highlight(sprlight, _attackMode);
}
