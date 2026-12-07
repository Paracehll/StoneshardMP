event_inherited();

if (is_open)
{
    scr_temp_effect_update(object_index, owner, "Cooldown_Reduction", -5, 5, 3);
    scr_temp_effect_update(object_index, owner, "Crit_Avoid", 8, 5, 3);
    scr_temp_effect_update(object_index, owner, "MP_Restoration", 10, 5, 3);
}
