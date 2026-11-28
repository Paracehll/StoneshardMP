function scr_rest_disable(arg0 = id)
{
    if (is_player(arg0))
    {
        with (o_Meditative_Attitude)
        {
            if (is_activate)
            {
                event_user(0);
                
                with (o_fogrender)
                    event_user(2);
                
                return true;
            }
        }
    }
    
    return false;
}
