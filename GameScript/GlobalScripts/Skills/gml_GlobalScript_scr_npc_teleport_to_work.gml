function scr_npc_teleport_to_work()
{
    if (state == "work")
    {
        var _target = target_array[3];
        
        if (argument_count > 0)
            _target = argument[0];
        
        var _x = _target.start_x + 13;
        var _y = _target.start_y + 13;
        
        if (x != _x || y != _y)
        {
            scr_change_coordinat(_x, _y);
            image_xscale = 1;
            animation_CD = 1;
            return true;
        }
    }
    
    return false;
}
