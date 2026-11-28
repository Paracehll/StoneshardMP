if (is_single_animation && time_period < 2)
{
    state = "idle";
    scr_update_FSM_NPC();
    state = "work";
}
else if (instance_exists(move_target))
{
    if (state == "work" && is_array(move_target.npc_sprite))
    {
        do_animation();
    }
    else if (image_speed > 0 && state != "KO" && !move_target.loop_sound)
    {
        if (move_target.alarm_3_count == -1)
        {
            scr_npc_animation_sound(move_target.work_sound_list);
        }
        else
        {
            with (move_target)
                alarm[3] = alarm_3_count;
        }
    }
}

if (alarm_speech_count != -1 && !alarm[8])
{
    alarm[8] = alarm_speech_count;
    is_first_speech = true;
}
