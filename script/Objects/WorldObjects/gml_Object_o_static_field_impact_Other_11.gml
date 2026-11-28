if (!is_created && instance_exists(target) && instance_exists(owner))
{
    is_created = true;
    var _dur = 6;
    
    if (is_crit)
        _dur *= max(1, owner.Miracle_Power / 100);
    
    _dur = scr_skill_get_duration(_dur, owner);
    event_inherited();
    
    with (target)
    {
        var _resonance = scr_instance_exists_in_list(4934);
        var _impulse = scr_instance_exists_in_list(9587);
        
        if (_resonance || _impulse)
            scr_effect_create(8768, _dur, id, other.owner);
    }
    
    if (is_player(owner))
    {
        with (o_pass_skill_chain_reaction)
        {
            target = other.target;
            event_user(3);
        }
    }
    
    if (!instance_exists(target) || target.HP < 1)
        scr_skill_call_passive(2204, owner, target);
}

instance_destroy();
