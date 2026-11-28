event_inherited();

if (is_open)
{
    if (scr_is_weapon_type_any_hand("2hStaff") && o_player.attack_type != "spell" && o_player.attack_type != "noWeapon")
    {
        scr_temp_effect_update(object_index, 5376, "CRT", 12, 10, 3);
        scr_temp_effect_update(object_index, 5376, "Miracle_Chance", 12, 10, 3);
    }
}
