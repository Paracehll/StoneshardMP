draw_self();
left_x = (x - (sprite_width / 2)) + 20 + shift_x;
left_y = (y - (sprite_height / 2)) + 24 + scr_font_shift();
right_x = x + 20;
right_y = (y - (sprite_height / 2)) + 20 + scr_font_shift();
draw_set_font(font_type);
var col = make_colour_rgb(46, 45, 44);
var _xx = 0;

if (over_sprite == 5012)
{
    _xx = width / 2;
    draw_set_halign(fa_center);
}

if (font_type == global.f_digits)
    draw_text_ext_transformed_colour(left_x + _xx, left_y, text, line_height, width * 2.35, 0.46, 0.46, 2, col, col, col, col, 1);
else
    draw_text_ext_transformed_colour(left_x + _xx, left_y, text, line_height, width * 2, 0.5, 0.5, 2, col, col, col, col, 1);

draw_set_halign(fa_left);

if (over_sprite != -4)
    draw_sprite(over_sprite, 0, x, y);

draw_set_font(global.f_dmg);
