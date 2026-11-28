function scr_stop_player(arg0 = false)
{
    with (o_player)
    {
        if (!dont_stop_me_now)
        {
            if (path != -1)
            {
                next_step = true;
                
                with (o_floor_target)
                    event_user(2);
                
                path = -1;
            }
            
            end_turn = true;
        }
    }
}
