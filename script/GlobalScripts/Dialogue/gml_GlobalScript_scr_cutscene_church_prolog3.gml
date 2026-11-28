function scr_cutscene_church_prolog3()
{
    instance_create_depth(x, y, 0, o_screenshake);
    
    with (o_churchorb_full)
        instance_destroy();
    
    with (o_phantomwall)
        instance_destroy();
    
    with (o_church_zombie)
        HP = 0;
    
    with (o_player)
        scr_setside(3879);
    
    with (o_vampire_archont)
        scr_setside(5376);
    
    with (o_churchdoubledoor)
    {
        image_speed = 0;
        image_index = 0;
        event_user(10);
    }
}
