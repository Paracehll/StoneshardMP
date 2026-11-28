draw_self();
var _currentHour = ds_map_find_value(global.timeDataMap, "hours");
var _hoursX = x;
var _hoursY = y - 14;
var _hoursOffsetX = 0;
var _previousFont = draw_get_font();
draw_set_font(global.f_dmg);
draw_set_halign(fa_center);
var _nextHour = _currentHour;

for (var _i = 0; _i < 24; _i++)
{
    var _color = (_i <= sleepScale) ? make_colour_rgb(157, 154, 154) : make_color_rgb(74, 72, 86);
    var _hoursOffsetY = 0;
    
    if (_i == position)
    {
        _color = 16777215;
        _hoursOffsetY = -1;
    }
    
    if (_nextHour >= 24)
        _nextHour = 0;
    
    draw_set_color(_color);
    draw_text_transformed(_hoursX + _hoursOffsetX, _hoursY + _hoursOffsetY, _nextHour, 0.5, 0.5, 0);
    
    if (_i != 0 && (_i + 1) != 24)
        draw_sprite(s_skip_time_bar_line, 0, _hoursX + _hoursOffsetX, y + 3);
    
    _hoursOffsetX += partWidth;
    _nextHour++;
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_font(_previousFont);
var _sleepLimitX = x;
var _sleepLimitY = y;

if (sleepScale == 0)
{
    draw_sprite_ext(s_point, 0, x, y, sprite_width, sprite_height, 0, make_color_rgb(18, 17, 26), 0.9);
}
else
{
    var _offsetX = sleepScale * partWidth;
    draw_sprite_ext(s_point, 0, x + _offsetX, y, sprite_width - _offsetX, sprite_height, 0, make_color_rgb(18, 17, 26), 0.9);
    draw_sprite(s_sleep_limiter, 0, x + _offsetX, y - 4);
}
