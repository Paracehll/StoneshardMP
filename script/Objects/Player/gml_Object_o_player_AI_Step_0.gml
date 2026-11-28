if (!instance_exists(o_player))
    exit;

turn_delay = max(0, turn_delay - 1);

with (o_player)
{
    var _is_allow = is_allow_actions();
    _is_allow = true;
    
    if (_is_allow)
    {
        if (other.turn_delay == 0)
        {
            other.turn_delay = other.turn_delay_max;
            var _is_combat_enemy = scr_nearest_not_self(combat_array, true);
            
            if (_is_combat_enemy)
            {
                var _lock_movement = lock_movement;
                lock_movement = false;
                
                if (scr_tile_distance(id, _is_combat_enemy) > 1)
                {
                    var _weight = astar_get_weight(o_controller.newgrid, _is_combat_enemy.x div 26, _is_combat_enemy.y div 26);
                    scr_collision_clear(o_controller.newgrid, _is_combat_enemy.x div 26, _is_combat_enemy.y div 26);
                    scr_player_move(_is_combat_enemy.x, _is_combat_enemy.y);
                    scr_collision_add_enemy(o_controller.newgrid, _is_combat_enemy.x div 26, _is_combat_enemy.y div 26, _weight, false);
                }
                else
                {
                    with (_is_combat_enemy)
                        event_perform(ev_mouse, ev_left_press);
                }
                
                lock_movement = _lock_movement;
            }
            else
            {
                scr_player_move(x + (choose(-1, 1) * irandom(3) * 26), y + (choose(-1, 1) * irandom(3) * 26));
            }
        }
    }
}
