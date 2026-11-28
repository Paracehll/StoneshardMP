target_tag = "S1";

if (scr_npc_check_time_period(1))
{
    npc_sprite = 12926;
    animation_speech_key = "npc_cidery_owner";
    alarm_speech_count = 266;
    ds_list_add(work_sound_list, 1536, 501);
}
else
{
    npc_sprite = 11312;
}
