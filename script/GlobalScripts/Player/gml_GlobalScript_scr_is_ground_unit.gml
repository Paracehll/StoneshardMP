function scr_is_ground_unit(arg0, arg1)
{
    return is_flying ? 1 : scr_is_ground(arg0, arg1);
}
