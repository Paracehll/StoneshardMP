event_inherited();

if (attack_result == "arcane_damage")
{
    scr_temp_effect_update(object_index, owner, "Hit_Chance", 2, 4, 3);
    scr_temp_effect_update(object_index, owner, "FMB", -2, 4, 3);
    scr_temp_effect_update(object_index, owner, "Miscast_Chance", -2, 4, 3);
    scr_temp_effect_update(object_index, owner, "CRT", 2, 4, 3);
    scr_temp_effect_update(object_index, owner, "Miracle_Chance", 2, 4, 3);
}
else
{
    scr_temp_incr_atr("Arcanistic_Distance", 1, 4, owner, owner);
    scr_temp_incr_atr("Backfire_Damage_Change", -5, 4, owner, owner);
}
