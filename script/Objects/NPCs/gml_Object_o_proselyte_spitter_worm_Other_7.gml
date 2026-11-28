event_inherited();

if (animation_state == "spit")
{
    sprite_index = s_SpitterWorm;
    spr = sprite_index;
    is_life = false;
    image_speed = 1;
    animation_state = "aIdle";
}
