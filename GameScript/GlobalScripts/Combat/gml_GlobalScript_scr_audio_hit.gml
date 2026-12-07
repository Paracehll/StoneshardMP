function scr_audio_hit(arg0, arg1 = "hit", arg2 = 1)
{
    var impact_snd = scr_audio_hit_find(arg0.impact_sound);
    var woosh_snd = scr_audio_hit_find(woosh_sound);
    var weapon_impact_snd = scr_audio_hit_find(weapon_impact);
    var emo_snd = scr_audio_hit_find(arg0.emo_sound);
    var blood_snd = scr_audio_hit_find(arg0.blood_sound);
    var arr = array_create(0);
    
    if (arg1 != "throw" && arg1 != "miss")
    {
        var w_impact;
        
        if (weapon_impact_snd != -4)
            w_impact = weapon_impact_snd;
        else
            w_impact = scr_audio_weapon_impact();
        
        if (w_impact != -4)
            arr[0] = scr_audio_play_at(w_impact);
    }
    
    if (arg1 != "block" && arg1 != "miss" && arg1 != "fumbleBlock" && arg1 != "critBlock")
    {
        if (impact_snd != -4)
            arr[1] = scr_audio_play_at(impact_snd);
        
        arr[2] = scr_audio_play_at(blood_snd);
        
        if (arg2 > 0)
        {
            if (!audio_is_playing(argument[0].cough_snd) && scr_chance_value(60))
                arr[3] = scr_audio_play_at(emo_snd);
        }
    }
    
    arr = -4;
}
