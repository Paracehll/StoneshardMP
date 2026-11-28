event_inherited();

if (is_open && (scr_is_weapon_type_any_hand("2hStaff") || is_enemy_skill))
{
    scr_temp_effect_update(object_index, target, "Damage_Received", 10, 5, 3);
    scr_temp_effect_update(object_index, target, "Magic_Resistance", -10, 5, 3);
    scr_temp_effect_update(object_index, target, "Nature_Resistance", -10, 5, 3);
}
