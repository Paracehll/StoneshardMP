draw_self();
scr_drawText(x + (sprite_width / 2), (y + sprite_height) - (pressed ? 0 : 6), text, 16777215, 1, 2, global.f_digits, 0.5, image_alpha - (pressed ? 0.5 : 0));
