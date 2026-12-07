event_inherited();

if (attack_result != "miss" && attack_result != "fumble" && attack_result != "fumbleBlock")
{
    with (target)
    {
        scr_temp_effect_update(other.object_index, id, "Crit_Avoid", -5, 5, 5);
        scr_temp_effect_update(other.object_index, id, "Fortitude", -4, 5, 5);
    }
}
