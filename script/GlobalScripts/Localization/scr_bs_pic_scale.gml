function scr_bs_pic_scale(arg0, arg1, arg2, arg3, arg4)
{
    var w = max(1, arg0);
    var h = max(1, arg1);
    var fit = min(arg2 / w, arg3 / h);
    
    if (fit >= 1)
        return clamp(floor(fit), 1, max(1, arg4));
    
    return max(0.1, fit);
}
