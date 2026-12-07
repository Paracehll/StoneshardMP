function scr_string_end_cut(arg0, arg1)
{
    return string_delete(arg0, string_length(arg0) - (arg1 - 1), arg1);
}
