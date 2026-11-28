function scr_drawSurfaceClipped(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7 = 1, arg8 = 1, arg9 = 16777215, arg10 = 1)
{
    var _surfaceWidth = surface_get_width(arg0) * arg7;
    var _surfaceHeight = surface_get_height(arg0) * arg8;
    
    if (rectangle_in_rectangle(arg1, arg2, arg1 + _surfaceWidth, arg2 + _surfaceHeight, arg3, arg4, arg5, arg6) == 1)
    {
        draw_surface_ext(arg0, arg1, arg2, arg7, arg8, 0, arg9, arg10);
    }
    else
    {
        var _left = max(0, arg3 - arg1);
        var _right = max(0, (arg1 + _surfaceWidth) - arg5);
        var _top = max(0, arg4 - arg2);
        var _bottom = max(0, (arg2 + _surfaceHeight) - arg6);
        var _width = max(0, _surfaceWidth - _left - _right);
        var _height = max(0, _surfaceHeight - _top - _bottom);
        
        if (_width != 0 && _height != 0)
            draw_surface_part_ext(arg0, _left / arg7, _top / arg8, _width / arg7, _height / arg8, arg1 + _left, arg2 + _top, arg7, arg8, arg9, arg10);
    }
}
