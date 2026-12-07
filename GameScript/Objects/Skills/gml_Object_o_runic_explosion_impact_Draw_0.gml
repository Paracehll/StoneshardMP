var _sprite = __asset_get_index(string(sprite_get_name(sprite_index) + "_shadows"));

if (_sprite)
{
    if (image_index < 6)
    {
        draw_sprite(s_boulder_spawn_cracks, 6 - image_index, x, y);
        draw_sprite(_sprite, image_index, x, y);
    }
}

draw_self();
