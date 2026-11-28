event_inherited();

if (instance_exists(target))
{
    if (place_meeting(x, y, o_trollBehaviourReturnTrigger))
    {
        var _validate = true;
        
        if (instance_exists(o_player))
            _validate = scr_tile_distance(id, o_player.id) > 1;
        
        if (_validate)
            state = "move_to_start";
    }
}
