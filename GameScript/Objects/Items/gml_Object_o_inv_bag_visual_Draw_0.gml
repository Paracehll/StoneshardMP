if (visible && sprite_index != -4 && image_alpha > 0)
{
    var _ox = sprite_get_xoffset(sprite_index);
    var _oy = sprite_get_yoffset(sprite_index);
    draw_sprite_ext(sprite_index, image_index, (x - 59) + _ox, (y - 71) + _oy, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
