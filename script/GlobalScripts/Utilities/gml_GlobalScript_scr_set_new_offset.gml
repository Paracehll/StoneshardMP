function scr_set_new_offset(arg0, arg1, arg2, arg3)
{
    x -= (arg2 - arg0);
    y -= (arg3 - arg1);
    sprite_set_offset(sprite_index, arg0, arg1);
}
