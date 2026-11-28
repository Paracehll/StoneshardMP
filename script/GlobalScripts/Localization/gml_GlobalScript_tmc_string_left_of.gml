function tmc_string_left_of(arg0, arg1)
{
    var s = arg0;
    var pos = arg1;
    var l = string_length(s);
    return string_copy(s, 1, clamp(pos - 1, 0, l));
}
