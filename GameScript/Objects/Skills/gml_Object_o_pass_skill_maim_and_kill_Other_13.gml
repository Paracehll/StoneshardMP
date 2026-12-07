event_inherited();

if (is_open)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("2haxe"))
    {
        scr_temp_effect_update(object_index, owner, "Weapon_Damage", 5, 5, 3);
        scr_temp_effect_update(object_index, owner, "CRT", 4, 5, 3);
    }
}
