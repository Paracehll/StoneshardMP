var s = 1 + ((image_index / 20) * (image_index < 13));

if (targetVisible)
{
    draw_sprite_ext(s_light, 0, x, y + yy, s, s, image_angle, c_red, 0.1);
    draw_sprite(sprite_index, image_index, x, y + yy);
}
