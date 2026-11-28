event_user(1);
var _resonance_chance = 0;
var _knockback_chance = 0;
var _reflection_attacker = -4;

if (instance_exists(owner))
{
    Shock_Damage = math_round(8 * ((100 + owner.Electromantic_Power) / 100));
    _knockback_chance = math_round(35 * ((owner.Magic_Power + owner.Electromantic_Power) / 100));
    _resonance_chance = math_round(70 * ((owner.Magic_Power + owner.Electromantic_Power) / 100));
    
    if (is_crit)
    {
        _resonance_chance *= max(1, owner.Miracle_Power / 100);
        _knockback_chance *= max(1, owner.Miracle_Power / 100);
    }
    
    _reflection_attacker = owner.reflection_attacker;
}

event_inherited();

if (!is_shield_block)
{
    if (is_player(owner))
    {
        with (o_pass_skill_chain_reaction)
        {
            target = other.target;
            event_user(3);
        }
    }
    
    if (!instance_exists(target) || (object_is_ancestor(target.object_index, o_unit) && target.HP < 1))
        scr_skill_call_passive(2204, owner, target);
    
    with (target)
        scr_audio_play_at(286);
}

if (instance_exists(target) && !is_shield_block)
{
    if (object_is_ancestor(target.object_index, o_unit))
    {
        if (scr_chance_value(_resonance_chance - target.Shock_Resistance))
        {
            var _impulse = scr_instance_exists_in_list(9587, target.buffs);
            
            if (!_impulse)
            {
                var _dur = scr_skill_get_duration(8, owner);
                scr_effect_create(4934, _dur, target, owner);
            }
            else
            {
                with (_impulse)
                {
                    duration += 8;
                    owner = other.owner;
                }
            }
        }
        
        if (!is_full_block && scr_chance_value(_knockback_chance - target.Knockback_Resistance))
        {
            var _side_array = -4;
            
            if (_reflection_attacker != -4 && instance_exists(_reflection_attacker))
                _side_array = scr_side_point_target(_reflection_attacker.x div 26, _reflection_attacker.y div 26, target.x div 26, target.y div 26);
            
            scr_cast_knockback(owner, target, 1, false, _side_array);
        }
        
        scr_skill_electromancy_water(target, Shock_Damage / 2);
        scr_skill_call_passive(9578, owner, target, false, "", damage_done);
    }
}
