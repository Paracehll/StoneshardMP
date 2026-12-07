event_inherited();

if (is_open)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("2haxe"))
    {
        var _count = scr_enemy_count_player(5);
        _count = min(_count, 5);
        
        repeat (_count)
        {
            scr_temp_effect_update(object_index, owner, "CRTD", 10, 8, 5);
            scr_temp_effect_update(object_index, owner, "Bodypart_Damage", 10, 8, 5);
            scr_temp_effect_update(object_index, owner, "Cooldown_Reduction", -5, 8, 5);
        }
    }
}
