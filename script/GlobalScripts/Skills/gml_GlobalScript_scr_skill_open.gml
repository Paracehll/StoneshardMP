function scr_skill_open(arg0)
{
    with (arg0)
    {
        if (!is_open)
        {
            is_lock = false;
            is_open = true;
            can_learn = true;
            event_user(15);
            event_user(8);
            event_user(6);
        }
    }
}
