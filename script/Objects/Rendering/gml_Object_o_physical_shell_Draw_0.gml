if (abs(hspeed))
    side = sign(hspeed);

image_angle = direction + (((-40 * relative_distance) + 20) * side);
shader_set(sh_whiteblend);
shader_set_uniform_f(white_col, shader_diss);
draw_sprite_ext(sprite_index, image_index, x, y - (20 * yy), 1, 1, image_angle, c_white, image_alpha);
shader_reset();
shader_diss /= 1.2;
draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, direction, c_black, 0.3);
