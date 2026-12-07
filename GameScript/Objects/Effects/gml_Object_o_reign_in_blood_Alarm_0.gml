if (instance_exists(owner) && instance_exists(target))
{
    var _target = target;
    scr_skill_call_buff(6088, owner);
    var hit;
    
    with (owner)
    {
        scr_skill_hit();
        hit = scr_skill_attack(other.type);
    }
    
    if (hit)
    {
        var _bleed_chance = math_round(40 + owner.PRC + owner.STR);
        var _restore_mp = math_round(0.5 * owner.WIL);
        var _restore_mp_count = 0;
        
        with (target)
        {
            var _kd_inc = 0;
            var _wound_array = scr_instance_in_list(5965, buffs, 1);
            
            if (is_array(_wound_array))
            {
                var _length = array_length(_wound_array);
                
                for (var i = 0; i < _length; i++)
                {
                    var _bodypart = _wound_array[i].Body_Part;
                    var _resistance = scr_get_body_resistance(id, _bodypart);
                    
                    if (scr_chance_value(_bleed_chance - _resistance))
                        scr_bleedChange(id, _bodypart, irandom_range(4, 8), _resistance, other.owner);
                    
                    _kd_inc++;
                    _restore_mp_count++;
                }
            }
            
            _restore_mp_count += scr_instance_in_list(6043, buffs, 0);
            
            if (_restore_mp_count > 0)
                scr_restore_mp(other.owner, ((_restore_mp * other.owner.max_mp) / 100) * _restore_mp_count, scr_actionsLogGetNameSkill(other.id));
        }
    }
}

event_inherited();
