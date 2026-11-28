if (is_next_turn && instance_exists(target))
{
    var _is_player = is_player(owner);
    
    if (_is_player)
        owner = o_player.id;
    
    if (instance_exists(owner) && instance_exists(target) && scr_tile_distance_min(owner, target) == 1 && !scr_instance_exists_in_list(6189, owner.buffs) && (!_is_player || scr_is_weapon_type_any_hand("2hmace")) && ds_list_empty(owner.lock_attack))
    {
        with (target)
        {
            with (scr_guiAnimation(442, 1, 1, 0))
                scr_set_lt();
            
            scr_audio_play_at(1834);
        }
        
        alarm[6] = 15;
    }
    else
    {
        instance_destroy();
    }
}
else
{
    instance_destroy();
}
