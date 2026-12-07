event_inherited();

if (instance_exists(target))
{
    if (is_player(target))
    {
        if (!scr_is_weapon_type("2hsword") && !scr_is_right_hand_type("2hsword"))
            instance_destroy();
    }
}
