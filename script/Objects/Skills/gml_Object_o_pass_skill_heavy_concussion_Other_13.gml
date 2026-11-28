event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("2hmace")))
{
    with (target)
    {
        scr_temp_effect_update(other.object_index, id, "Knockback_Resistance", -15, 4, 2);
        scr_temp_effect_update(other.object_index, id, "FMB", 10, 4, 2);
        scr_temp_effect_update(other.object_index, id, "Hit_Chance", -10, 4, 2);
    }
}
