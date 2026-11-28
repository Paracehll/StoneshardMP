if (can_broke)
{
    with (o_player)
    {
        var place_x = (other.grid_x + other.placelist[0]) * 26;
        var place_y = (other.grid_y + other.placelist[1]) * 26;
        var _target = -4;
        var _wallgrid_swap = false;
        var _player_grid_x = grid_x;
        var _player_grid_y = grid_y;
        var _wallgrid;
        
        with (o_controller)
        {
            _wallgrid_swap = true;
            _wallgrid = o_controller.wallgrid;
            var _wallgrid_temp = ds_grid_get_ext(_wallgrid, _player_grid_x, _player_grid_y, 0);
            ds_grid_set_ext(_wallgrid, _player_grid_x, _player_grid_y, 0);
        }
        
        if (scr_can_interract_posgrid(other.id, o_player.range) && !scr_isInFog(place_x, place_y, false, true))
            _target = scr_projectile_target(place_x, place_y, other.id);
        
        var _throw_result = scr_throw(_target, true, other.id);
        
        if (_wallgrid_swap)
        {
            with (o_controller)
                ds_grid_set_ext(_wallgrid, _player_grid_x, _player_grid_y, 0);
        }
        
        if (_throw_result == -4)
        {
            if (instance_exists(o_player))
            {
                var interract = scr_can_interract_posgrid(other.id, 1);
                
                if (interract && !lock_movement && !scr_unitTurnGetTime())
                {
                    lock_movement = true;
                    
                    with (o_floor_target)
                        animate += 6;
                    
                    scr_two_hands_attack(other.id);
                    
                    if (instance_exists(o_player))
                    {
                        with (other.id)
                            scr_blood_emit(7, 8, point_direction(o_player.x, o_player.y, x, y) + 90, part_order);
                    }
                    
                    scr_global_turn();
                }
            }
        }
    }
}
