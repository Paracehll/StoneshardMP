if (time_to_live > 0)
{
    time_to_live--;
    
    if (!time_to_live)
    {
        time_to_live = -1;
        HP = 0;
    }
}

event_inherited();

if (sprite_index == s_vineyardthief_cough && !cutscene_cough_sound)
{
    if (image_index >= 10)
    {
        if (ds_list_size(cought_list) > 0)
        {
            var _snd = scr_random_snd_list(cought_list);
            cough_snd = scr_audio_play_at(_snd);
        }
        
        cutscene_cough_sound = true;
    }
}
