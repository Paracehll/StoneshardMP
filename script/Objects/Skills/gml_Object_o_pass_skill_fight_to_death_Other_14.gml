event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("2hsword")))
{
    if (attack_result != "miss")
    {
        scr_temp_effect_update(object_index, owner, "PRR", 3, 5, 3);
        scr_temp_effect_update(object_index, owner, "Block_Recovery", 5, 5, 3);
    }
}
