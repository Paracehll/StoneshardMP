event_inherited();

with (target)
{
    scr_temp_effect_update(other.object_index, id, "range", 1, 3, 2);
    scr_temp_effect_update(other.object_index, id, "Arcane_Damage", 0.25 * Arcane_Damage, 3, 2);
    scr_temp_effect_update(other.object_index, id, "Damage_Returned", 25, 3, 2);
    scr_temp_effect_update(other.object_index, id, "Hit_Chance", 10, 3, 2);
}
