if (instance_exists(o_player) && !is_lock)
{
    if (alarm[5] <= 0 && ds_list_empty(o_player.lock_turn))
    {
        if (is_crime_door)
            scr_npc_disorder();
        
        event_inherited();
        audio_play_sound(snd, 4, false);
    }
}
else
{
    if (LVL == 100)
    {
        if (isQuest)
        {
            var _door_key_array = scr_choose_door_key();
            var _can_open = _door_key_array[0];
            
            if (_can_open)
            {
                open_skill = 6398;
                open_consume = _door_key_array[2];
                event_user(7);
                exit;
            }
        }
        
        with (o_player)
            scr_random_speech(other.speech_key, 100, id);
    }
    
    scr_door_lock_impact();
}
