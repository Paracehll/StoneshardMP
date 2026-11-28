event_inherited();
npc_sprite = 17240;
animation_speech_key = "prayHuman";
alarm_speech_count = 1;
ds_list_add(work_sound_list, 2171, 550);

npc_script = function()
{
    with (c_roadAltar)
        event_user(5);
};
