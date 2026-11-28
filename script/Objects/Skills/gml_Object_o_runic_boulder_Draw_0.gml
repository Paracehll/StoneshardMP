var _sprite = 1522;

if (sprite_index == s_boulder_spawn)
{
    _sprite = 1423;
    draw_sprite(s_boulder_spawn_cracks, image_index, x, y);
}
else if (sprite_index == s_boulder_throw_start && image_index < 7)
{
    _sprite = 1527;
    draw_sprite(s_boulder_spawn_cracks, image_number - image_index - 1, x, y);
}
else if (sprite_index == s_boulder_destroy)
{
    _sprite = 1431;
}

draw_sprite(_sprite, image_index, x, y);
scr_draw_self_stuff();

if (sprite_index == s_boulder_spawn && image_speed == 0)
    scr_highlight_ext();
