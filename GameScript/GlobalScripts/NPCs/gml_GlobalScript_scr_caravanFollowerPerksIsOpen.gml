function scr_caravanFollowerPerksIsOpen(arg0, arg1, arg2)
{
    return arg2 < 2 || (arg2 == 2 && arg1 >= 25) || arg1 >= 75;
}
