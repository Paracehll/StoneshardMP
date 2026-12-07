function scr_invisible_teleport(arg0, arg1)
{
    scr_collision_clear(o_controller.newgrid, xx / 26, yy / 26);
    var _side = sign(x - other.x);
    
    if (_side != 0)
        image_xscale = _side;
    
    scr_stop_player();
    temp_x = xx;
    temp_y = yy;
    is_moving = true;
    xx = arg0;
    yy = arg1;
    diff_x = x - xx;
    diff_y = y - yy;
    x = xx;
    y = yy;
    grid_x = x div 26;
    grid_y = y div 26;
}
