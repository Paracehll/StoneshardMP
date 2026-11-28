function scr_noise_attack_check(arg0, arg1, arg2 = undefined, arg3 = undefined)
{
    var _grid_x = 0;
    var _grid_y = 0;
    
    with (arg1)
    {
        _grid_x = grid_x;
        _grid_y = grid_y;
    }
    
    if (!__is_undefined(arg2))
    {
        _grid_x = arg2;
        _grid_y = arg3;
    }
    
    if (is_player(arg1))
    {
        var _hit_slot, _enemy_weapon;
        
        with (arg1)
        {
            _hit_slot = noise_body_part;
            _enemy_weapon = noise_enemy_weapon;
        }
        
        scr_noise_produce(scr_noise_hit(_hit_slot, _enemy_weapon), _grid_x, _grid_y);
    }
    else if (is_player(arg0))
    {
        var _value = 0;
        
        with (o_inv_weapon_slot)
        {
            with (children)
                _value += scr_noise_attack(id);
        }
        
        scr_noise_produce(_value, _grid_x, _grid_y);
    }
}
