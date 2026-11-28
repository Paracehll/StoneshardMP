if (instance_exists(target) && instance_exists(owner))
{
    if (!target.Stone_Resistance)
    {
        if (scr_chance_value(scr_petrification_get_chance() - target.Magic_Resistance))
        {
            var _buff = scr_instance_exists_in_list(6097, owner.buffs);
            var _dur = 1;
            
            if (instance_exists(_buff))
                _dur = 2 * _buff.stage;
            
            _dur = scr_skill_get_duration(_dur, owner);
            
            with (scr_effect_create(5928, _dur, target, owner))
                is_skill = true;
        }
    }
    
    with (boulder)
    {
        last_attacker = id;
        scr_skill_call_passive(6543, other.owner);
        event_user(3);
    }
}

instance_destroy();
