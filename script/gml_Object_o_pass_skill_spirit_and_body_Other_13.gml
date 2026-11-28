event_inherited();

if (is_open)
{
    if (is_attack_skill)
    {
        scr_temp_effect_update(object_index, owner, "Magic_Power", 8, 4, 3);
        scr_temp_effect_update(object_index, owner, "Miscast_Chance", -4, 4, 3);
    }
    else
    {
        scr_temp_effect_update(object_index, owner, "Weapon_Damage", 5, 4, 3);
        scr_temp_effect_update(object_index, owner, "CRT", 2, 4, 3);
    }
}
