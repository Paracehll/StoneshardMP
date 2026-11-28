if (draw_with_alpha)
    draw_self();
else
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, 1);

if (is_lighting)
    event_inherited();
