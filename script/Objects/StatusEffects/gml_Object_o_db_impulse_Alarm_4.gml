if (instance_exists(owner) && instance_exists(target) && !target.persistent)
{
    var _is_open = scr_passive_skill_is_open(2941, owner);
    var _enemy_count_array = [];
    
    if (_is_open)
    {
        with (owner)
        {
            if (is_player())
                _enemy_count_array = scr_enemy_count_player(VSN, true);
            else
                _enemy_count_array = scr_enemy_count_around(VSN, false, false, true);
        }
        
        var _length = array_length(_enemy_count_array);
        var _enemy_count = 1;
        
        for (var i = 0; i < _length; i++)
        {
            with (_enemy_count_array[i])
            {
                if (scr_instance_exists_in_list(4934) || scr_instance_exists_in_list(9587))
                    _enemy_count++;
            }
        }
        
        boost_damage = _enemy_count;
    }
    
    Shock_Damage = math_round(2 * ((100 + owner.Electromantic_Power) / 100)) * boost_damage;
    var _dmg = scr_damage_with_calc(target, true, 0, id, true);
    scr_skill_call_passive(9578, owner, target, false, "", _dmg);
    
    repeat (4 + random(4))
    {
        with (instance_create_depth(target.x + random_range(-3, 3), target.y, 0, o_lighting_particle))
        {
            speed = 4 + random(4);
            direction = random_range(20, 160);
        }
    }
    
    if (scr_chance_value(math_round(15 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)) - target.Knockback_Resistance))
    {
        if (scr_cast_knockback(owner, target, 1, 0) && _is_open && scr_chance_value(math_round(50 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)) - target.Knockback_Resistance))
            scr_effect_create(5922, 3, target, owner);
    }
    
    if (owner != target)
    {
        if (!instance_exists(target) || target.HP < 1)
            scr_skill_call_passive(2204, owner, target);
    }
}

if (target_is_visible)
{
    with (o_player)
        turn_available = true;
}
