delay = 9;
turn_count = 0;
turnsToEnd = 15;

__step = function(arg0)
{
    var _target_x = room_width - 78;
    var _target_y = room_height - 78;
    var _force = turn_count >= turnsToEnd;
    
    with (arg0)
    {
        if (_force || scr_tile_distance_xy(x, y, _target_x, _target_y) <= 1)
        {
            instance_destroy_enemy_not_execute();
            break;
        }
        
        var _state = state;
        state = "idle";
        scr_update_FSM_NPC();
        state = _state;
        scr_turn_npc(_target_x, _target_y);
        return true;
    }
    
    return false;
};

scr_cutscene_start();
event_perform(ev_alarm, 0);
