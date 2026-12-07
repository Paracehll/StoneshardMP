draw_sprite_ext(sprite_index, image_index, x, y - iconOffsetY, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

if (text != "N/A")
    scr_drawText(x - iconOffsetX - 5, y - iconOffsetY, text, 16777215, 2, 1, global.f_digits, 0.5, image_alpha);
