function scr_characterMenuClose(arg0 = false)
{
    with (o_character_panel)
    {
        if (arg0)
            event_user(2);
        else
            event_user(0);
    }
}
