function scr_tutorial_cutscene_1()
{
    scr_cutscene_start();
    
    with (284688)
    {
        is_walkout = true;
        event_user(0);
        scr_camera_set_target(id);
    }
    
    return true;
}
