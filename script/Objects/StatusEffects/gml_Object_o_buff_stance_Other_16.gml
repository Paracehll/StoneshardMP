event_inherited();

if (weapon != "" && is_player(target) && !scr_is_weapon_type_any_hand(weapon))
    instance_destroy();
