function scr_attack_tile_get_back_target()
{
    var _x = mouse_x;
    var _y = mouse_y;
    var _tile_only = false;
    
    if (argument_count >= 2)
    {
        _x = argument[0];
        _y = argument[1];
    }
    
    var _attacker_target = 5287;
    
    if (argument_count > 2)
    {
        _attacker_target = argument[2];
        _tile_only = true;
    }
    
    var _target = scr_tile_get_instance(_x, _y, 0, 0);
    
    if (instance_exists(_target) && !_tile_only)
    {
        return _target;
    }
    else
    {
        with (instance_create_depth(scr_round_cell(_x) + 13, scr_round_cell(_y) + 13, 0, _attacker_target))
            _target = id;
        
        return _target;
    }
}
