if (!is_execute)
{
    scr_skill_call_buff(6088, owner);
    scr_audio_play_at(1827);
    var _enemy_count = 0;
    
    with (o_skill_aoe_zone)
    {
        if (main_owner == other.owner)
        {
            var _target = scr_tile_get_instance(x, y);
            
            if (instance_exists(_target))
                _enemy_count++;
        }
    }
    
    with (o_skill_aoe_zone)
    {
        if (main_owner == other.owner)
            enemy_count = _enemy_count;
    }
}

event_inherited();
