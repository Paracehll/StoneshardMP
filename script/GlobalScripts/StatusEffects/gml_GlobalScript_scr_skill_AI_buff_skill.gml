function scr_skill_AI_buff_skill(arg0, arg1 = true)
{
    var _target_exists = instance_exists(target);
    var _points = 0;
    
    if (_target_exists)
    {
        var _distance = scr_tile_distance(id, target);
        
        if (_distance > 2 && _distance <= 4)
        {
            if (scr_unit_pattern(target) == 2)
                _points += 3;
        }
        else if (_distance > 4)
        {
            _points -= 6;
        }
        
        if (_distance == 1)
        {
            if (arg0 == "2hmace")
            {
                if (scr_instance_exists_in_list(6084))
                    _points += 6;
            }
            
            _points -= 1;
            _points -= (scr_enemy_skill_hp_points(25) * 1);
            
            if (target.HP < (target.max_hp * 0.5))
                _points -= 4;
        }
        else if (scr_unit_pattern_shoot_mage(target))
        {
            _points -= 10;
        }
    }
    
    if (arg1)
        _points += (scr_enemy_skill_category_count("Charge", false) * 1);
    
    _points += scr_skill_branch_points(arg0, true, 1);
    
    if (scr_enemy_skill_is_stance_effect())
        _points -= 2;
    
    return _points;
}

function scr_enemy_skill_is_stance_effect()
{
    return scr_instance_exists_in_list(6062);
}

function scr_enemy_skill_is_maneuver_effect()
{
    return scr_instance_exists_in_list(9092);
}
