event_inherited();

if (is_open)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("2haxe"))
    {
        if (target.PRR == 0)
            scr_temp_effect_update(object_index, owner, "FMB", -4, 6, 5);
    }
}
