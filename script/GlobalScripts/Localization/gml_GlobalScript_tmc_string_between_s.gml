function tmc_string_between_s(arg0, arg1, arg2, arg3)
{
    var s = tmc_string_left_of_s(arg0, arg2, arg3);
    return tmc_string_right_of_s(s, arg1, arg3);
}
