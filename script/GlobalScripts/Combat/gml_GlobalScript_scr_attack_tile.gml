function scr_attack_tile(arg0, arg1 = true)
{
    var _x = mouse_x;
    var _y = mouse_y;
    
    if (instance_exists(o_state_irrationality) && scr_chance_value(5 + (5 - (scr_atr("Morale") / 10)) + (5 - (scr_atr("Sanity") / 10))))
    {
        _x = mouse_x + choose(26, -26);
        _y = mouse_y + choose(26, -26);
        
        with (o_player)
        {
            var _range = max(1, range - 1) * 26;
            _x = clamp(_x, mouse_x - _range, mouse_x + _range);
            _y = clamp(_y, mouse_y - _range, mouse_y + _range);
        }
    }
    
    var _target = scr_check_tile_target(_x, _y);
    
    with (arg0)
    {
        if (instance_exists(_target))
        {
            if (arg1)
                return scr_projectile_target(_target.x, _target.y, _target);
            else
                return _target;
        }
        else
        {
            with (instance_create_depth(scr_round_cell(_x) + 13, scr_round_cell(_y) + 13, 0, o_attacked_target))
                _target = id;
            
            if (arg1)
                return scr_projectile_target(_target.x, _target.y, _target);
            else
                return _target;
        }
    }
}
