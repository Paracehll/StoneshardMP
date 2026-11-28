if (alarm[0] == -1)
{
    var _unitAlpha = (image_index / image_number) * (image_index > 3);
    var _lightScale = 2 * sin(image_index / 3);
    draw_sprite_ext(unit_sprite, unit_image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, _unitAlpha);
    scr_drawSpriteSolid(unit_sprite, unit_image_index, x, y, image_xscale, image_yscale, image_angle, make_color_rgb(216, 233, 172), ((6 * sign(_unitAlpha)) / (image_index + 1)) - _unitAlpha, 1);
    draw_self();
    draw_sprite_ext(s_light, 0, x, y, _lightScale, _lightScale, 0, c_green, 0.25);
}
