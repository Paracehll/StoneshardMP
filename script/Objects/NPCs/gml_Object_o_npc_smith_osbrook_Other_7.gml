if (room == r_Osbrook && state == "work")
{
    if (swap_target)
    {
        if (target == work)
            target = temp_work;
        else
            target = work;
        
        swap_target = false;
        state = "idle";
        scr_update_FSM_NPC();
        state = "work";
    }
    
    if (image_speed > 0)
    {
        with (target)
            alarm[3] = alarm_3_count;
    }
}
