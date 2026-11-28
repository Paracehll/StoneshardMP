if (!active)
{
    active = true;
    
    with (o_Attitude)
        is_draw = true;
    
    scr_guiVisibleUpdate(id, true);
    scr_guiLayoutOffsetUpdate(id, 467, -20);
}
