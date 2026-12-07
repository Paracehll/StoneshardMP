function scr_cutscene_stop(arg0 = -1)
{
    if (!instance_exists(o_cutscene_controller))
        instance_create_depth(0, 0, 0, o_cutscene_controller);
    
    with (o_cutscene_controller)
    {
        if (arg0 > 0)
        {
            alarm[1] = arg0;
            break;
        }
        
        event_user(1);
    }
}
