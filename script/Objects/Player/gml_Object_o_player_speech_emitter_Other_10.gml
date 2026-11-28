if (instance_exists(o_player) && scr_tile_distance(id, 5376) < o_player.VSN)
{
    time_delay--;
    
    if (time_delay == 0)
    {
        if (check_every_turn)
            scriptEvent();
        
        if (is_destroyed)
            exit;
        
        if (name == "N/A" && instance_exists(owner))
            name = scr_id_get_name(owner);
        
        scr_random_speech(voice_tag, 100, id, true);
        time_delay = 10;
    }
}
