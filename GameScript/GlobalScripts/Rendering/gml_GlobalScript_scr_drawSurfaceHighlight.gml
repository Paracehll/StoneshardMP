function scr_drawSurfaceHighlight(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13)
{
    if (__is_undefined(arg10))
        arg10 = 0;
    
    if (__is_undefined(arg11))
        arg11 = 0;
    
    if (__is_undefined(arg12))
        arg12 = surface_get_width(arg0);
    
    if (__is_undefined(arg13))
        arg13 = surface_get_height(arg0);
    
    scr_drawSurfaceOutline(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg10, arg11, arg12, arg13);
    scr_drawSurfaceSolid(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg9, 1, 0.99, arg10, arg11, arg12, arg13);
}
