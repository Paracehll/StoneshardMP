if (instance_exists(o_player))
{
    if (alarm[5] <= 0 && ds_list_empty(o_player.lock_turn))
    {
        event_inherited();
        
        with (o_music_controller)
            stop_music = true;
    }
}
