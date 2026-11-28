if (!is_created && instance_exists(target) && instance_exists(owner))
{
    is_created = true;
    
    if (target == owner)
    {
        instance_destroy();
        exit;
    }
    
    var _boost_damage = 1;
    var _target = target;
    var _owner = owner;
    
    with (o_unit)
    {
        if (id != _owner && id != _target)
        {
            if (scr_tile_distance_min(id, other.target) <= 1)
            {
                var _resonance = scr_instance_exists_in_list(4934);
                var _impulse = scr_instance_exists_in_list(9587);
                
                if (_resonance || _impulse)
                    _boost_damage = 2;
                
                break;
            }
        }
    }
    
    Shock_Damage = math_round(8 * ((100 + owner.Electromantic_Power) / 100)) * (1 + (0.25 * enemy_count));
    Shock_Damage *= _boost_damage;
    var _chance = math_round(40 * ((owner.Magic_Power + owner.Electromantic_Power) / 100));
    
    if (is_crit)
        _chance *= max(1, owner.Miracle_Power / 100);
    
    var _dmg = scr_skill_damage(target, false);
    scr_skill_call_passive(9578, owner, target, false, "", _dmg);
    event_inherited();
    
    with (target)
    {
        scr_guiAnimation_ext(x, y, 10647);
        scr_noise_produce(scr_noise_spell_cast(12), x div 26, y div 26);
    }
    
    if (instance_exists(target) && scr_chance_value(_chance - target.Stun_Resistance))
        scr_effect_create(5920, 4, target, owner);
    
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
    
    repeat (4 + random(4))
    {
        with (instance_create_depth(x + random_range(-3, 3), y, 0, o_lighting_particle))
        {
            speed = 4 + random(4);
            direction = random_range(20, 160);
        }
    }
}

instance_destroy();
