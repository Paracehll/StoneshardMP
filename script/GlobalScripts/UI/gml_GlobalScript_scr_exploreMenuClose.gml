function scr_exploreMenuClose(arg0 = -4)
{
    with (o_exploreMenu)
    {
        if (arg0 == -4 || unit == arg0)
            event_user(15);
    }
}
