if (active)
{
    active = false;
    
    with (o_Attitude)
        is_draw = false;
    
    scr_guiVisibleUpdate(id, false);
    scr_guiLayoutOffsetUpdate(id, 0, 1000);
}
