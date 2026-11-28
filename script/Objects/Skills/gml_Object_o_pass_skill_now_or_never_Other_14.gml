event_inherited();

if ((attack_result == "miss" || attack_result == "fumble" || attack_result == "block" || attack_result == "fumbleBlock") && (is_enemy_skill || scr_is_weapon_type_any_hand("2hStaff")))
{
    scr_temp_effect_update(object_index, owner, "CTA", 10, 4, 3);
    scr_temp_effect_update(object_index, owner, "Magic_Power", 10, 4, 3);
}
