event_inherited();

if (instance_exists(target))
{
    if (is_player(target))
    {
        if (!scr_is_weapon_type_any_hand("2hmace"))
            instance_destroy();
    }
}
