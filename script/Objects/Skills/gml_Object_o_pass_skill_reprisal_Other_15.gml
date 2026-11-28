event_inherited();

if (is_enemy_skill || scr_is_weapon_type_any_hand("axe"))
{
    if (attack_result != "miss")
    {
        if (!has_wound)
            scr_temp_effect_update(object_index, owner, "Bodypart_Damage", 8, 5, 3);
    }
}
