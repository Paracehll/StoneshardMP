function scr_unit_light_update()
{
    var _db_dark_force = false;
    
    if (scr_is_in_dungeon() || scr_timeIsInPeriod(22, 0, 6, 0))
        _db_dark_force = true;
    
    if (0 || global.playerGridX == -4)
        _db_dark_force = false;
    
    if (!instance_exists(o_fogrender))
        _db_dark_force = false;
    
    var _is_player = is_player();
    var _db_dark_exists = scr_instance_exists_in_list(3234);
    
    if (_db_dark_force)
    {
        if (!_db_dark_exists)
        {
            var _instance = scr_effect_create(3234, -1, id, id);
            
            if (_is_player)
            {
                with (_instance)
                    event_user(0);
                
                with (o_player)
                    scr_atr_calc();
                
                with (o_fogrender)
                    event_user(2);
            }
        }
    }
    else
    {
        var _recalc = false;
        
        with (_db_dark_exists)
        {
            _recalc = true;
            instance_destroy();
        }
        
        if (_recalc && _is_player)
        {
            with (o_player)
                scr_atr_calc();
            
            with (o_fogrender)
                event_user(2);
        }
    }
    
    if (is_pyrophobic)
    {
        var _db_pyrophobia_force = ds_grid_get_ext(global.__light_grid_fire, grid_x, grid_y) != -4;
        
        if (!_db_pyrophobia_force && variable_instance_exists(id, "target") && instance_exists(target))
        {
            var _target_x = target.x div 26;
            var _target_y = target.y div 26;
            var _grid_fire = ds_grid_get_ext(global.__light_grid_fire, _target_x, _target_y);
            
            if (_grid_fire != -4)
                _db_pyrophobia_force = true;
        }
        
        with (scr_passive_skill_is_open(3063, id, true))
        {
            is_activate = _db_pyrophobia_force;
            event_user(3);
        }
    }
}
