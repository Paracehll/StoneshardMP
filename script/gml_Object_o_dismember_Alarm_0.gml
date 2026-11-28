if (instance_exists(owner) && instance_exists(target))
{
    var _target = target;
    var _bodypart = "";
    scr_skill_call_buff(6088, owner);
    var _buff;
    
    with (target)
    {
        _buff = scr_instance_exists_in_list(5966);
        
        if (_buff)
        {
            _bodypart = _buff.Body_Part;
        }
        else
        {
            _buff = scr_instance_exists_in_list(5969);
            
            if (_buff)
                _bodypart = _buff.Body_Part;
        }
        
        if (_bodypart != "")
        {
            Body_Part_target = _bodypart;
        }
        else
        {
            Body_Part_target = scr_choose_body_part_min(["rlegs", "legs", "lhand", "rhand"]);
            _bodypart = Body_Part_target;
        }
    }
    
    var hit;
    
    with (owner)
    {
        scr_audio_play_at(1825);
        scr_skill_hit();
        hit = scr_skill_attack(other.type);
    }
    
    if (hit)
    {
        var _damage = max(math_round(7.5 + (0.25 * owner.STR))) * 0.01;
        var _max_damage = 15 + owner.STR;
        var _bd = math_round(100 + (2 * owner.PRC));
        
        with (target)
        {
            var _new_buff = scr_instance_exists_in_list(5965);
            
            if (_buff || _new_buff)
            {
                var _resistance = scr_get_body_resistance(id, _bodypart);
                
                if (scr_chance_value(_bd - _resistance))
                    scr_bleedChange(id, _bodypart, irandom_range(4, 8), _resistance, other.owner);
                
                _damage = min(_max_damage, _damage * max_hp);
                scr_simple_damage(id, _damage);
                scr_damage_info(id, _damage, 0);
            }
        }
    }
}

event_inherited();
