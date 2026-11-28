image_index = active;
draw_self();
var _x = x + (sprite_width / 2);
var _y = y + (sprite_height / 2);

if (active)
{
    var _alpha = (sin(current_time / 100) + 1) / 2;
    scr_drawText(_x, _y, "_", 16777215, 1, 1, global.f_digits, 0.5, _alpha);
}
else if (value == 37)
{
    draw_sprite(s_control_arrows, 0, _x, _y);
}
else if (value == 39)
{
    draw_sprite(s_control_arrows, 1, _x, _y);
}
else if (value == 38)
{
    draw_sprite(s_control_arrows, 2, _x, _y);
}
else if (value == 40)
{
    draw_sprite(s_control_arrows, 3, _x, _y);
}
else
{
    scr_drawText(_x, _y, scr_keycode_strings(value, valueIsMouse), 16777215, 1, 1, global.f_digits);
}
