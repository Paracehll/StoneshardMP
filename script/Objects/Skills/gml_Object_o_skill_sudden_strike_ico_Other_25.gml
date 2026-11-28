event_inherited();

if (!(scr_is_weapon_type_any_hand("all") && !scr_is_weapon_type_shooting()))
    can_skill_use = false;
