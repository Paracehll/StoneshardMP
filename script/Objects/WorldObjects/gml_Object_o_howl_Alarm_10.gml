if (instance_exists(owner))
{
    var _snd = choose(1486, 1487, 1488, 1489, 1490);
    var _is_player_target = false;
    var _owner = owner;
    scr_audio_play_at(_snd, 650);
    
    with (owner)
    {
        spr = 8223;
        sprite_index = spr;
        image_index = 0;
        image_speed = 1;
        is_life = false;
        _is_player_target = is_player(target);
    }
    
    with (o_wolf)
    {
        if (id != _owner)
        {
            var _distance = scr_tile_distance(id, _owner);
            
            if (_distance <= 20)
            {
                if (_distance <= _owner.VSN)
                {
                    var _length = array_length(skill_id_name);
                    
                    for (var i = 0; i < _length; i++)
                    {
                        var _skill = skill_id_name[i];
                        scr_set_kd(_skill, "KD", 0);
                    }
                }
                
                if (state != "attack" && state != "npc combat")
                {
                    target = other.target;
                    scr_morale_add(0.5 * morale_max);
                    
                    if (_is_player_target)
                    {
                        alarmPercent = 100;
                        scr_stateAttackAbs(true);
                    }
                    else
                    {
                        scr_stateNPCCombatAbs(true);
                    }
                }
            }
        }
    }
}
else
{
    instance_destroy();
    exit;
}

event_inherited();
