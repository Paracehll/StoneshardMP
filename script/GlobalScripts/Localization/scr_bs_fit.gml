function scr_bs_fit(arg0, arg1, arg2)
{
    var txt = string(arg0);
    var maxW = arg1;
    var scale = arg2;
    
    if ((string_width(txt) * scale) <= maxW)
        return txt;
    
    var len = string_length(txt);
    
    while (len > 1 && (string_width(string_copy(txt, 1, len) + "..") * scale) > maxW)
        len--;
    
    return string_copy(txt, 1, len) + "..";
}
