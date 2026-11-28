event_inherited();

if (is_open)
{
    scr_temp_effect_update(object_index, owner, "Hit_Chance", 5, 3, 2);
    scr_temp_effect_update(object_index, owner, "Damage_Received", -5, 3, 2);
    scr_temp_effect_update(object_index, owner, "Abilities_Energy_Cost", -5, 3, 2);
}
