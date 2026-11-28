function scr_bs_draw_part(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12)
{
    var spr = arg0;
    
    if (!sprite_exists(spr))
        return false;
    
    var sub = arg1;
    var sl = arg2;
    var st = arg3;
    var sw = arg4;
    var sh = arg5;
    var dx = arg6;
    var dy = arg7;
    var scale = arg8;
    
    if (scale <= 0 || sw <= 0 || sh <= 0)
        return false;
    
    if (dx < arg9)
    {
        var cutX = ceil((arg9 - dx) / scale);
        sl += cutX;
        sw -= cutX;
        dx += (cutX * scale);
    }
    
    if (dy < arg10)
    {
        var cutY = ceil((arg10 - dy) / scale);
        st += cutY;
        sh -= cutY;
        dy += (cutY * scale);
    }
    
    if ((dx + (sw * scale)) > arg11)
        sw = floor((arg11 - dx) / scale);
    
    if ((dy + (sh * scale)) > arg12)
        sh = floor((arg12 - dy) / scale);
    
    if (sw <= 0 || sh <= 0)
        return false;
    
    draw_sprite_part_ext(spr, sub, sl, st, sw, sh, dx, dy, scale, scale, c_white, 1);
    return true;
}
