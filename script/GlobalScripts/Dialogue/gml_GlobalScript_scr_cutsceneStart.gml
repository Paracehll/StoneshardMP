function scr_cutsceneStart(arg0 = 0, arg1 = -4)
{
    with (o_cutscene_controller)
    {
        if (arg0 == 0)
        {
            event_user(0);
            
            if (arg1)
                script_execute(arg1);
        }
        else
        {
            alarm[1] = arg0;
            delayedScript = arg1;
        }
    }
}
