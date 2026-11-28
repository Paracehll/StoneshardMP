function scr_cutscene_start()
{
    if (!instance_exists(o_cutscene_controller))
        instance_create_depth(0, 0, 0, o_cutscene_controller);
    
    with (o_cutscene_controller)
        event_user(0);
}
