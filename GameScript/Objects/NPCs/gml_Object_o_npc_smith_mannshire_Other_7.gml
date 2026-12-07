if ((time_period == 0 || time_period == 1) && myfloor_counter == "S1")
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
        if (target == work)
            scr_npc_animation_sound(work_sound_1);
        else
            scr_npc_animation_sound(work_sound_2);
    }
}
