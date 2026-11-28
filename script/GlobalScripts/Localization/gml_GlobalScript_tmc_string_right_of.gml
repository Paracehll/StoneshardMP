function tmc_string_right_of(arg0, arg1)
{
    var s = arg0;
    var l = string_length(s);
    var pos = arg1;
    return string_copy(s, pos, max(0, (1 + l) - pos));
}
