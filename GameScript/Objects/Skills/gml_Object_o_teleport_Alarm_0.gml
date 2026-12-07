if (!instance_exists(owner) || !instance_exists(o_controller))
{
    instance_destroy();
    exit;
}

if (!is_player(owner))
{
    if (set_tile == -4)
    {
        x = owner.pathTargetTile[0];
        y = owner.pathTargetTile[1];
    }
    else
    {
        x = set_tile[0];
        y = set_tile[1];
    }
    
    if ((owner.x div 26) == (x div 26) && (owner.y div 26) == (y div 26))
    {
        var _is_complete = false;
        
        for (var i = -1; i <= 1; i++)
        {
            for (var j = -1; j <= 1; j++)
            {
                if (i == 0 && j == 0)
                    continue;
                
                var _x = x + (26 * i);
                var _y = y + (26 * j);
                
                if (!scr_pat_prototype(_x, _y, 0, 0) && !scr_tile_get_instance(_x, _y, 0, 0) && !scr_tile_mark_get_instance(_x div 26, _y div 26))
                {
                    x = _x;
                    y = _y;
                    _is_complete = true;
                    break;
                }
            }
            
            if (_is_complete)
                break;
        }
    }
}

if (x > (room_width - 26) || y > (room_height - 26) || x <= 26 || y <= 26 || scr_pat_prototype(x, y, 0, 0))
{
    instance_destroy();
}
else
{
    with (owner)
    {
        scr_collision_clear(o_controller.newgrid, xx / 26, yy / 26);
        var _scale = sign(x - other.x);
        
        if (_scale != 0)
            image_xscale = _scale;
        
        scr_stop_player();
        
        if (other.set_tile == -4)
            scr_change_coordinat(other.x + 13, other.y + 13, id, true);
        else
            scr_change_coordinat(other.x, other.y, id, true);
        
        with (o_fogrender)
            event_user(2);
        
        with (instance_create_depth(x, y - 3, 0, o_teleport_end))
            owner = other.id;
        
        scr_setside(target);
    }
    
    instance_destroy();
}
