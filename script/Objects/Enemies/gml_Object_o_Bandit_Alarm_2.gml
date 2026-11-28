event_inherited();

if (sprite_get_xoffset(sprite_index) == 36 && sprite_get_yoffset(sprite_index) == 43)
    sprite_set_offset(sprite_index, 37, 44);

var asset = __asset_get_index(sprite_get_name(sprite_index) + "_rest");

if (sprite_exists(asset))
{
    if (sprite_get_number(asset) > 2)
        ds_list_add(idle_animation, asset);
}
