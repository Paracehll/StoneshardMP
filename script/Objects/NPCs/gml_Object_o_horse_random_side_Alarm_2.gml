event_inherited();

with (npc_target)
{
    npc_sprite = __asset_get_index(sprite_get_name(other.default_sprite) + "_idle");
    is_random_index = true;
    set_image_xscale = -1;
}
