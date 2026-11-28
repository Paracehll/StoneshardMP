if (enter)
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha * 0.1);

draw_sprite_ext(markSpriteIndex, markImageIndex, x + (sprite_width / 2), y + (sprite_height / 2), 1, 1, image_angle, image_blend, image_alpha);
image_alpha = scr_approach(image_alpha, 1, 0.2);
