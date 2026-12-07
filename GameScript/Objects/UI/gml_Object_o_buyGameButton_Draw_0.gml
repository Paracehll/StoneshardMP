draw_sprite_ext(steamLogoSprite, 0, ((x + width) - steamLogoWidth) + 1, y + textOffsetY + 1, 1, 1, 0, c_black, image_alpha);
draw_sprite_ext(steamLogoSprite, 0, (x + width) - steamLogoWidth, y + textOffsetY, 1, 1, 0, c_white, image_alpha);
scr_drawText((x + width) - textOffsetX, y - textOffsetY, text, make_color_rgb(246, 187, 21), 2, 0, global.f_digits, 0.5, image_alpha);
image_alpha = scr_approach(image_alpha, 1, 0.05);
