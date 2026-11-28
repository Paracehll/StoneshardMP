draw_set_font(global.f_digits);
draw_set_halign(_align);
scr_draw_text_transformed_shadow(_target.x + _x, _target.y + _y, _text, _fontSize, _fontSize, 0, _color);
draw_set_font(global.f_dmg);
