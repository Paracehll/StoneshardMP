alarm[0] = delay;

if (instance_exists(o_black_overlay) && o_black_overlay.alarm[0])
    exit;

var _target = target;

with (owner)
{
    var _distance = scr_tile_distance(id, other.target);
    
    if (_distance <= other.distance)
    {
        var _cb = other.completion_callback;
        
        if (is_method(_cb) || (is_numeric(_cb) && script_exists(_cb)))
            _cb();
        
        instance_destroy(other.id);
        exit;
    }
    
    var _current_state = state;
    state = "idle";
    scr_update_FSM_NPC();
    
    if (other.animation_sprite != -4)
        scr_npc_change_animation(other.animation_sprite);
    
    state = _current_state;
    
    if (!scr_turn_npc(_target.x, _target.y, true) && _distance == 1)
    {
        var _cb = other.completion_callback;
        
        if (is_method(_cb) || (is_numeric(_cb) && script_exists(_cb)))
            _cb();
        
        instance_destroy(other.id);
        exit;
    }
}
