function scr_unitInterractImpact(arg0 = 5376, arg1 = id, arg2 = 45)
{
    with (arg0)
    {
        diss = -arg2;
        drawdir = point_direction(arg1.x, arg1.y, x, y);
        
        if (object_is_ancestor(object_index, o_unit))
            scr_setside(arg1);
    }
}
