__dsDebuggerMapClear(data);

if (is_enemy_skill || scr_is_weapon_type_any_hand("spear"))
{
    var _enemy_count = 0;
    
    if (is_enemy_skill)
    {
        with (owner)
            _enemy_count = scr_enemy_count_around(1);
    }
    else
    {
        _enemy_count = scr_enemy_count_player(1);
    }
    
    if (_enemy_count <= 1)
    {
        var _double_bonus = (_enemy_count == 0) ? 2 : 1;
        ds_map_add(data, "Weapon_Damage", 5 * _double_bonus);
        ds_map_add(data, "Immob_Chance", 5 * _double_bonus);
        ds_map_add(data, "CRT", 3 * _double_bonus);
    }
}

event_inherited();
