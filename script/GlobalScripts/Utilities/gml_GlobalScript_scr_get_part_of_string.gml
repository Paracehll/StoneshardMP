function scr_get_part_of_string(arg0, arg1)
{
    var str = arg0;
    var pos = string_pos(" / ", str);
    
    if (arg1 == 1)
        return string_delete(str, 1, pos + 1);
    else
        return string_delete(str, pos, string_length(str));
}
