event_inherited();

if (image_index > 5 && !is_execute)
{
    if (instance_number(object_index) == 1 && is_player(owner))
        scr_allturn();
    
    is_execute = true;
}

if (sprite_index == s_gravecold_hitmain)
{
    with (o_grave_cold_spellimpact)
        image_angle = other.image_angle;
}
