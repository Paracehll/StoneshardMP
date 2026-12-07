if (instance_exists(o_player))
{
    var _x = scr_round_cell(mouse_x);
    var _y = scr_round_cell(mouse_y);
    
    if (distance_check && !scr_pat_prototype(_x, _y, 0, 0) && scr_is_ground(_x, _y))
    {
        scr_skill_call_buff(2871, 5376);
        
        if (scr_isSafeLocation())
            scr_npc_disorder();
        
        if (scr_atr("classKey") == "Woodward")
            scr_random_speech("useTrapDirwin");
        else
            scr_random_speech("useTrap");
        
        with (instance_create_depth(_x, _y, 0, o_bear_trap))
        {
            visible = true;
            
            if (instance_exists(other.parent))
                duration = ds_map_find_value(other.parent.data, "Duration");
            
            image_alpha = 1;
            image_index = image_number - 1;
            image_speed = -1;
            alarm[0] = -1;
            faction_key = "Player";
            scr_audio_play_at(1151);
            scr_characterStatsUpdateAdd("usedTraps", 1);
        }
        
        with (parent)
            instance_destroy();
        
        event_user(15);
        scr_allturn();
        
        with (o_floor_target)
            alarm[2] = 1;
    }
    else
    {
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
    }
}
else
{
    event_user(15);
}
