function scr_tl_fit(arg0, arg1, arg2)
{
    var txt = string(arg0);
    var maxW = arg1;
    var scale = arg2;
    
    if ((string_width(txt) * scale) <= maxW)
        return txt;
    
    var lo = 1;
    var hi = string_length(txt);
    
    while (lo < hi)
    {
        var mid = (lo + hi + 1) div 2;
        
        if ((string_width(string_copy(txt, 1, mid) + "..") * scale) <= maxW)
            lo = mid;
        else
            hi = mid - 1;
    }
    
    return string_copy(txt, 1, lo) + "..";
}
