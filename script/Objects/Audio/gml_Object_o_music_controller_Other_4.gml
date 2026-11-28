is_outside = false;
battle_theme = 841;
is_deactivated = false;
var _inhouse = inhouse;

if (instance_exists(o_controller))
{
    inhouse = o_controller.inhouse;
    is_mysterious_place = o_controller.is_mysterious_place;
    is_quest_place = o_controller.is_quest_place;
    is_cave = o_controller.is_cave;
}

if (instance_exists(o_dungeon_controller))
{
    var dungeonType = o_dungeon_controller.settings.DungeonType;
    
    switch (dungeonType)
    {
        case "Bastion":
            place_type = "fortress";
            __dsDebuggerListClear(main_theme);
            ds_list_add(main_theme, bandit_fort_music, bandit_fort_music_layer, -4);
            battle_theme = 804;
            
            if (!audio_is_playing(snd_amb_crypt_dungeon_st_loop_remix))
                main_ambient1 = audio_play_sound(snd_amb_crypt_dungeon_st_loop_remix, 3, 1);
            
            break;
        
        case "Catacombs":
            place_type = "dungeon";
            __dsDebuggerListClear(main_theme);
            ds_list_add(main_theme, dungeon_music, dungeon_music_layer, -4);
            battle_theme = 842;
            
            if (!audio_is_playing(snd_chapel_empty_ambient))
                main_ambient1 = audio_play_sound(snd_chapel_empty_ambient, 1, 1);
            
            break;
        
        case "Crypt":
            place_type = "crypt";
            battle_theme = 842;
            break;
        
        case "Cave":
            __dsDebuggerListClear(main_theme);
            place_type = "cave";
            battle_theme = 1501;
            break;
        
        case "Church":
            place_type = "dungeon";
            __dsDebuggerListClear(main_theme);
            ds_list_add(main_theme, dungeon_music, dungeon_music_layer, -4);
            battle_theme = 842;
            
            if (!audio_is_playing(snd_chapel_empty_ambient))
                main_ambient1 = audio_play_sound(snd_chapel_empty_ambient, 1, 1);
            
            break;
    }
}
else if (is_cave)
{
    __dsDebuggerListClear(main_theme);
    place_type = "cave";
    battle_theme = 1501;
}

if (!(0 || global.playerGridX == -4))
{
    room_type = room;
    is_village = scr_globaltile_get("Savezone");
}

if (_inhouse != inhouse || is_village != previous_village || (0 || global.playerGridX == -4) || stop_music || is_quest_place || (global.floor_counter == 0 && previous_floor) || room == r_sea)
{
    music_fading = true;
    stop_music = false;
    is_battle = false;
    is_play_add_sound = true;
    audio_group_stop_all(1);
    audio_group_stop_all(3);
}
else
{
    music_fading = false;
}

previous_floor = global.floor_counter;
alarm[0] = 2;
alarm[10] = 1;

if (room == r_p_CorruptedChurch)
{
    if (!audio_is_playing(snd_chapel_empty_ambient))
        main_ambient1 = audio_play_sound(snd_chapel_empty_ambient, 4, 1);
    
    if (!audio_is_playing(snd_crypt_embient_add))
        main_ambient2 = 729;
    
    place_type = "prologue";
}
else if (room == r_p_tutorial)
{
    place_type = "prologue";
    
    if (!audio_is_playing(snd_crypt_embient_add))
        main_ambient1 = audio_play_sound(snd_crypt_embient_add, 2, 1);
    
    if (!audio_is_playing(snd_prison_ambience))
        main_ambient2 = audio_play_sound(snd_prison_ambience, 2, 1);
}
else if (room == r_p_Waterfall || room == r_p_archives)
{
    place_type = "prologue";
    
    if (!audio_is_playing(snd_church_hall_ambience))
        main_ambient1 = audio_play_sound(snd_church_hall_ambience, 3, 1);
    
    if (room == r_p_archives)
    {
        if (!audio_is_playing(snd_library_ambience))
            main_ambient2 = audio_play_sound(snd_library_ambience, 3, 1);
    }
}
else if (room == r_ManticoreCave)
{
    if (!audio_is_playing(snd_amb_crypt_dungeon_st_loop))
        main_ambient1 = audio_play_sound(snd_amb_crypt_dungeon_st_loop, 4, 1);
}
else if (inhouse && room != r_taverninside1floor && room != r_tavernmannshireinside1floor)
{
    if (!audio_is_playing(snd_room_ambience_st_loop))
        main_ambient1 = audio_play_sound(snd_room_ambience_st_loop, 4, 1);
    
    audio_sound_set_track_position(snd_room_ambience_st_loop, random(audio_sound_length(snd_room_ambience_st_loop)));
}

if (!instance_exists(o_rain) || !ds_map_find_value(global.weatherDataMap, "active"))
{
    audio_stop_sound(snd_amb_weather_rain_st_loop);
    audio_stop_sound(snd_amb_light_rain_loop);
    audio_stop_sound(snd_amb_weather_strong_wind_st_loop);
}
