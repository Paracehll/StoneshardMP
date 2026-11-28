event_inherited();

if (is_enemy_skill || scr_two_hands_check())
    scr_temp_effect_update(object_index, owner, "CTA", 3, 10, 5, false);
