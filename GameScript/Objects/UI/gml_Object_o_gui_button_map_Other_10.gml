if (instance_exists(o_invisible_skill))
    exit;

if (instance_exists(o_globalmap))
{
    with (o_globalmap)
        event_user(15);
}
else
{
    scr_globalmapCreate(0, true);
    audio_play_sound(snd_global_map_open, 1, 0);
}
