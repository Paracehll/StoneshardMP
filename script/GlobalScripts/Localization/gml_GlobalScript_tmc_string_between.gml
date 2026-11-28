function tmc_string_between(arg0, arg1, arg2)
{
    var s = arg0;
    var spos = arg1;
    var epos = arg2;
    var l = string_length(s);
    l = clamp((epos - spos) + 1, 0, (l - spos) + 1);
    return string_copy(s, spos, l);
}
