event_inherited();

if (is_open)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("2hStaff"))
    {
        scr_temp_effect_update(object_index, owner, "Damage_Received", -3, 10, 5);
        scr_temp_effect_update(object_index, owner, "Miscast_Chance", -3, 10, 5);
    }
}
