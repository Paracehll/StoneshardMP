if (global.enemyinfo)
{
    var _hp = 0;
    var _max_hp = 0;
    
    if (variable_instance_exists(id, "HP"))
    {
        _hp = HP;
        _max_hp = max_hp;
    }
    
    if (position_meeting(mouse_x, mouse_y, id))
    {
        var _previousFont = draw_get_font();
        var _infoArray = ["Name: " + string(name), "HP: " + string(_hp), "MaxHP : " + string(_max_hp)];
        var _offsetY = 12;
        var _infoArrayLength = array_length(_infoArray);
        var _centerY = (sprite_height / 2) + (_infoArrayLength * _offsetY);
        draw_set_font(global.f_dmg);
        draw_set_halign(fa_center);
        
        for (var _i = 0; _i < _infoArrayLength; _i++)
            scr_draw_text_transformed_shadow(x, (y - _centerY) + (_offsetY * _i), _infoArray[_i], 0.5, 0.5, 0, 16777215);
        
        draw_set_halign(fa_left);
        draw_set_font(_previousFont);
    }
}
