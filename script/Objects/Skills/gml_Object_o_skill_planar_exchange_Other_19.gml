with (o_player)
    scr_setside(6999);

if (global.UI_is_on)
{
    var _cur = 2136;
    var _target = collision_point(mouse_x, mouse_y, o_unit, 0, 0);
    var _new_text = ds_list_find_value(global.other_hover, 46);
    var _color = 16777215;
    
    if (instance_exists(_target) && _target.visible)
    {
        _cur = 2131;
        _new_text = "";
    }
    
    if (_new_text != "")
        scr_draw_text_transformed_shadow(mouse_x + 13 + 5, mouse_y + 13, _new_text, 0.5, 0.5, 0, _color);
    
    with (o_floor_target)
        cursor = _cur;
}
