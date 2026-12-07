if (!is_created && instance_exists(owner))
{
    is_created = true;
    target = scr_tile_get_instance(xx, yy, 0, 0);
    var dur = 8;
    
    if (is_crit)
        dur *= max(1, owner.Miracle_Power / 100);
    
    var _dur = scr_skill_get_duration(dur, owner);
    Shock_Damage = math_round(12 * ((100 + owner.Electromantic_Power) / 100));
    var _knockback_chance = math_round(40 * ((owner.Magic_Power + owner.Electromantic_Power) / 100));
    var _debuff_chance = math_round(85 * ((owner.Magic_Power + owner.Electromantic_Power) / 100));
    var _stagger_chance = math_round(100 * ((owner.Magic_Power + owner.Electromantic_Power) / 100));
    
    if (is_crit)
    {
        _knockback_chance *= max(1, owner.Miracle_Power / 100);
        _debuff_chance *= max(1, owner.Miracle_Power / 100);
        _stagger_chance *= max(1, owner.Miracle_Power / 100);
    }
    
    event_inherited();
    scr_skill_damage();
    
    if (!instance_exists(target) || target.HP < 1)
        scr_skill_call_passive(2204, owner, target);
    
    if (instance_exists(target))
    {
        var _impulse = -4;
        var _is_knockback = false;
        var _resonance = scr_instance_exists_in_list(4934, target.buffs);
        
        if (scr_chance_value(_knockback_chance - target.Knockback_Resistance))
            _is_knockback = scr_cast_knockback(owner, target, 1, 0);
        
        if (_resonance)
        {
            _dur = 8;
            
            with (_resonance)
            {
                _dur += duration;
                instance_destroy();
            }
            
            if (!_impulse)
                scr_effect_create(9587, _dur, target, owner);
        }
        else if (scr_chance_value(_debuff_chance - target.Shock_Resistance))
        {
            _impulse = scr_effect_create(9587, dur, target, owner);
        }
        
        if (!_is_knockback && scr_chance_value(_debuff_chance - target.Knockback_Resistance))
            scr_effect_create(5917, 2, target, owner);
        
        if (is_player(owner))
        {
            with (o_pass_skill_chain_reaction)
            {
                target = other.target;
                event_user(3);
            }
        }
    }
    
    scr_skill_electromancy_water(target, Shock_Damage / 2);
    
    repeat (4 + irandom(4))
    {
        with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_lighting_particle))
        {
            speed = 4 + random(4);
            direction = random_range(20, 160);
        }
    }
}
