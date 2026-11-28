function scr_hintArrowCreate(arg0, arg1, arg2 = 0, arg3 = 0, arg4 = -4)
{
    if (!global.show_hints)
        return -4;
    
    var _x = scr_guiScreenInstanceX(arg1) + arg2;
    var _y = scr_guiScreenInstanceY(arg1) + arg3;
    var _arrow = scr_guiCreateSimple(global.guiBaseContainerVisible, 6770, arg0.depth - 1, _x, _y);
    
    with (_arrow)
        destroyMethod = arg4;
    
    with (arg0)
    {
        if (arrow != -4)
        {
            instance_destroy(arrow);
            arrow = -4;
        }
        
        arrow = _arrow;
    }
    
    return _arrow;
}
