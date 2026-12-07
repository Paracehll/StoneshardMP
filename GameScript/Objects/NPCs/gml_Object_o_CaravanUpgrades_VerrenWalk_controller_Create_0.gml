delay = 9;
turn_count = 0;
turnsToEnd = 15;
dialog_id = undefined;

__step = function(arg0)
{
    var _target_x = o_player.x;
    var _target_y = o_player.y;
    var _force = turn_count >= turnsToEnd;
    
    with (arg0)
    {
        if (_force || scr_tile_distance_xy(x, y, _target_x, _target_y) <= 1)
            return false;
        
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
alarm[0] = 1;
