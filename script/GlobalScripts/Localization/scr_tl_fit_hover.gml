function scr_tl_fit_hover(arg0, arg1, arg2, arg3)
{
    var head = string(arg0);
    var maxW = arg1;
    var scale = arg2;
    var tail = string(arg3);
    
    if (maxW <= 0 || scr_stringGetWidth(head + tail, global.f_dmg, scale) <= maxW)
        return head + tail;
    
    var len = string_length(head);
    
    while (len > 1 && scr_stringGetWidth(string_copy(head, 1, len) + ".." + tail, global.f_dmg, scale) > maxW)
        len--;
    
    return string_copy(head, 1, len) + ".." + tail;
}
