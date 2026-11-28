if (!is_execute && instance_exists(owner))
{
    with (o_skill_aoe_zone)
    {
        if (main_owner == other.owner)
            instance_destroy();
    }
    
    var _snd = 2077;
    
    if (is_player(owner))
    {
        if (scr_atr("sexKey") == "Female")
            _snd = 2078;
    }
    
    audio_play_sound(_snd, 1, 0);
    is_execute = true;
    
    with (owner)
    {
        scr_noise_source_produce(12);
        scr_effect_create(6107, 6, id, id);
    }
    
    var _range = 9;
    var i = -_range;
    
    while (i <= _range)
    {
        var j = -_range;
        
        while (j <= _range)
        {
            if (i == 0 && j == 0)
            {
            }
            else
            {
                var _xx = x + (26 * i);
                var _yy = y + (26 * j);
                
                if (_xx >= 0 && _yy >= 0 && _xx <= room_width && _yy <= room_height)
                {
                    with (instance_create_depth(_xx, _yy, 0, o_war_cry_impact))
                    {
                        damage = other.damage;
                        owner = other.owner;
                        name = other.name;
                        is_crit = other.is_crit;
                        
                        if (instance_exists(owner))
                            len = point_distance(x, y, owner.x, owner.y);
                    }
                }
            }
            
            j += 1;
        }
        
        i += 1;
    }
}
