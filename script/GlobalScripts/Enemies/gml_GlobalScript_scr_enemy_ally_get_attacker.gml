function scr_enemy_ally_get_attacker()
{
    var _is_player_attacker = -4;
    var _ally_array = scr_enemy_find_ally_target(true, false);
    var _size = array_length(_ally_array);
    
    for (var i = 0; i < _size; i++)
    {
        var _ally = _ally_array[i];
        
        if (_ally.is_damage_taken)
        {
            if (is_player(_ally.last_attacker))
            {
                _is_player_attacker = true;
                break;
            }
        }
    }
    
    return _is_player_attacker;
}
