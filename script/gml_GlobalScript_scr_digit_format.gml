function scr_digit_format(arg0)
{
    return string_format(arg0, 1, (arg0 % 1) != 0);
}
