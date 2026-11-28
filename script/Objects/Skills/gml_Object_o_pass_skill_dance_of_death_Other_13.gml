event_inherited();

if (is_open && crit_attack)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("dagger"))
    {
        with (owner)
            scr_effect_update(114, id, 8, 4);
        
        scr_temp_effect_update(object_index, target, "Bleeding_Resistance", -5, 8, 4);
        scr_temp_effect_update(object_index, target, "Damage_Received", 5, 8, 4);
    }
}
