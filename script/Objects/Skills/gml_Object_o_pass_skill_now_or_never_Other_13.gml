event_inherited();

if (is_open)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("2hStaff"))
    {
        scr_temp_effect_update(object_index, owner, "EVS", 8, 4, 3);
        scr_temp_effect_update(object_index, owner, "PRR", 8, 4, 3);
    }
}
