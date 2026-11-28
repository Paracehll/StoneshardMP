var _timer = get_timer();

if (visible)
{
    with (bottomContainer)
    {
        if (event != -4)
        {
            __show_debug_message("UPDATE PARAMS END TURN");
            event_user(event);
        }
    }
}

__show_debug_message("TIME ELAPSED UPDATE PARAMS: " + string(get_timer() - _timer));
