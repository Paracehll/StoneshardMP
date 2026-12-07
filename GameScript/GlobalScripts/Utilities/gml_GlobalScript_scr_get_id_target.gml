function scr_get_id_target(arg0)
{
    var _col = collision_point(mouse_x, mouse_y, arg0, 0, 0);
    
    if (_col)
    {
        if (i_id != arg0)
            path = -4;
        
        i_id = -4;
        i_id = _col;
    }
}
