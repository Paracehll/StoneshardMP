event_inherited();
npc_sprite = 4054;
is_teleport = true;
start_y = y - 26;
instantly = true;
set_idle_state = false;
animation_speech_key = "prayDwarf";
alarm_speech_count = 1;
ds_list_add(work_sound_list, 2171, 550);

npc_script = function()
{
    with (c_roadAltar)
        event_user(5);
};
