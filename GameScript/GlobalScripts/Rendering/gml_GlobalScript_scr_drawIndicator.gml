function scr_drawIndicator()
{
    var _x = argument[0];
    var _y = argument[1];
    draw_sprite(s_bottom_button_indicator, 0, _x, _y);
    draw_sprite_ext(s_bottom_button_indicator, 1, _x, _y, 1, 1, 0, c_white, 0.7 + (0.3 * sin(current_time / 200)));
}
