event_inherited();

if (!scr_instance_exists_in_list(972))
{
    sprite_index = sprite_get_index(sprite_get_name(default_sprite) + choose("_idle01", "_idle02"));
    spr = sprite_index;
}
