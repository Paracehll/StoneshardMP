function scr_instance_placelist_draw(arg0)
{
    with (arg0)
    {
        if (!variable_instance_exists(id, "placelist"))
            continue;
        
        var _halign = draw_get_halign();
        var _valign = draw_get_valign();
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_white);
        var _placelist = placelist;
        var _count = array_length(_placelist);
        var _x = x div 26;
        var _y = y div 26;
        
        for (var i = 0; i < _count; i += 2)
        {
            var _draw_x = _x + _placelist[i];
            var _draw_y = _y + _placelist[i + 1];
            _draw_x *= 26;
            _draw_y *= 26;
            draw_set_alpha(0.2);
            draw_rectangle(_draw_x, _draw_y, _draw_x + 26, _draw_y + 26, false);
            draw_set_alpha(1);
            draw_text_transformed(_draw_x + 13, _draw_y + 13, string(int64(id)), 0.5, 0.5, 0);
        }
        
        draw_set_halign(_halign);
        draw_set_valign(_valign);
    }
}
