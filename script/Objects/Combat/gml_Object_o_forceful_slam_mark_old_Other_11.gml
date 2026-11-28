var _is_player = is_player(owner);

if (_is_player)
    owner = o_player.id;

if (instance_exists(owner) && instance_exists(target) && scr_tile_distance_min(owner, target) == 1)
{
    with (target)
    {
        with (scr_guiAnimation(442, 1, 1, 0))
            scr_set_lt();
        
        scr_audio_play_at(1834);
    }
    
    if (is_player(owner))
        owner.turn_available = false;
    
    alarm[5] = 15;
}
else
{
    instance_destroy();
}
