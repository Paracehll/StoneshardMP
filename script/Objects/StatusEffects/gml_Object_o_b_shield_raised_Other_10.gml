event_inherited();

if (is_player(target))
{
    if (!scr_is_right_hand_type("shield") && !scr_is_weapon_type("shield"))
        instance_destroy();
}
