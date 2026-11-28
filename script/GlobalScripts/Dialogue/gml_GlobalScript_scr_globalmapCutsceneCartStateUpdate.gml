function scr_globalmapCutsceneCartStateUpdate(arg0)
{
    with (o_globalmap)
    {
        with (cutscene)
        {
            if (state != arg0)
            {
                state = arg0;
                event_user(0);
            }
        }
    }
}
