alarm[0] = 1;

if (is_deactivated)
    exit;

if (place_type == "crypt")
{
    if (!audio_is_playing(snd_amb_crypt_dungeon_st_loop))
        main_ambient1 = audio_play_sound(snd_amb_crypt_dungeon_st_loop, 1, 1);
    
    if (!audio_is_playing(intro_music))
    {
        if (!audio_is_playing(global.inst_snd) && !audio_is_playing(global.choir_snd))
        {
            if (alarm[1] < 0)
                alarm[1] = room_speed * irandom_range(6, 10);
        }
    }
}
else if (place_type == "fortress" || place_type == "dungeon")
{
    if (!audio_is_playing(main_snd) && is_play_add_sound)
    {
        var theme = scr_random_snd_list(main_theme);
        main_snd = audio_play_sound(scr_random_snd_list(theme), 1, 0);
    }
}
else if (place_type == "cave")
{
    if (!audio_is_playing(main_snd) && is_play_add_sound)
        main_snd = audio_play_sound(snd_caves_ambience_loop_music, 1, 1);
    
    if (!audio_is_playing(snd_cave_ambience))
        main_ambient1 = audio_play_sound(snd_cave_ambience, 1, 1);
}
else if (!is_quest_place && place_type != "prologue")
{
    is_outside = true;
    
    if (is_mysterious_place)
    {
        if (!audio_is_playing(main_snd))
        {
            if (alarm[4] < 0)
                alarm[4] = room_speed * 7.5;
        }
    }
    
    if (room == r_sea)
    {
        if (!audio_is_playing(main_snd) && !is_battle)
        {
            main_snd = audio_play_sound(snd_sea_ambient, 1, 1);
            main_ambient1 = audio_play_sound(snd_bird_seagulls_loop, 1, 1);
        }
    }
    else if (!inhouse)
    {
        var amb1 = 50;
        var amb2 = 53;
        var amb3 = 51;
        
        if (is_mysterious_place)
        {
            if (!audio_is_playing(main_snd))
            {
                if (alarm[4] < 0)
                    alarm[4] = room_speed * 7.5;
            }
        }
        else if (is_village)
        {
            if (!audio_is_playing(snd_village_amb_leafs_st_loop))
                main_ambient4 = audio_play_sound(snd_village_amb_leafs_st_loop, 4, 1);
            
            amb1 = 747;
            amb2 = 742;
            amb3 = 748;
            
            if (is_play_add_sound)
            {
                if (!audio_is_playing(intro_music) && !audio_is_playing(main_snd))
                {
                    if (alarm[3] < 0)
                        alarm[3] = room_speed * 7.5;
                }
                else if (audio_is_playing(main_snd))
                {
                    if (audio_sound_get_gain(main_snd) == 0)
                        audio_stop_sound(main_snd);
                }
            }
        }
        else if (!audio_is_playing(main_snd) && !is_battle)
        {
            var _mus = 845;
            
            if (is_night)
                _mus = 844;
            
            main_snd = audio_play_sound(_mus, 1, 1);
        }
        else if (audio_is_playing(main_snd))
        {
            if (audio_sound_get_gain(main_snd) == 0)
                audio_stop_sound(main_snd);
        }
        
        if (!audio_is_playing(main_ambient1))
        {
            main_ambient1 = audio_play_sound(amb1, 4, 1);
            main_ambient2 = audio_play_sound(amb2, 4, 1);
            main_ambient3 = audio_play_sound(amb3, 4, 1);
        }
        
        audio_sound_gain(main_ambient1, scr_get_gain_from_time(4, 16, 8, 12, 1, 3), 100);
        audio_sound_gain(main_ambient2, scr_get_gain_from_time(12, 24, 16, 20, 3, 5), 100);
        var ambience_gain = 0;
        var _current_hour = ds_map_find_value(global.timeDataMap, "hours");
        
        if ((_current_hour >= 20 && _current_hour <= 24) || (_current_hour >= 0 && _current_hour <= 8))
        {
            if (_current_hour >= 0 && _current_hour <= 4)
                ambience_gain = 1;
            else if (_current_hour <= 24 && _current_hour >= 20)
                ambience_gain = (_current_hour / 4) - 5;
            else
                ambience_gain = 1 - ((_current_hour / 4) - 1);
        }
        else
        {
            ambience_gain = 0;
        }
        
        audio_sound_gain(main_ambient3, ambience_gain, 100);
    }
}
