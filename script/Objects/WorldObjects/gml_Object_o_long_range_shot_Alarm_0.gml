if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6071, owner);
    var _target = target;
    var _arrow = false;
    
    if (_target.object_index != o_attacked_target)
    {
        var _double = 1;
        
        if (object_is_ancestor(_target.object_index, o_enemy) && (_target.state != "attack" && target.state != "npc combat"))
            _double = 2;
        
        var _hc = owner.isSlingman ? (0.15 * owner.PRC * _double) : 0;
        var _dist = scr_tile_distance(owner, _target);
        
        with (owner)
        {
            Hit_Chance += (_hc * _dist);
            _target = scr_shoot_target_miss(other.target, id);
        }
    }
    
    if (_target && instance_exists(_target))
    {
        if (variable_instance_exists(_target, "grid_x"))
        {
            var _double = 1;
            var _confuse_chance = 60 + (2 * owner.PRC);
            
            if (object_is_ancestor(_target.object_index, o_enemy))
            {
                if (_target.state != "attack" && target.state != "npc combat")
                {
                    _double = 2;
                    
                    if (scr_chance_value(_confuse_chance - target.Stun_Resistance))
                        scr_effect_create(5930, 10, _target, _target);
                }
            }
            
            var _dist = scr_tile_distance(owner, _target);
            var _wd = ((0.1 * owner.PRC) + (0.1 * owner.AGL)) * _double;
            var _ap = ((0.1 * owner.STR) + (0.1 * owner.AGL)) * _double;
            var _bd = ((0.15 * owner.PRC) + (0.15 * owner.AGL)) * _double;
            
            with (owner)
            {
                Weapon_Damage += (_dist * _wd);
                Armor_Piercing += (_dist * _ap);
                Bodypart_Damage += (_dist * _bd);
                force_attack = true;
                scr_skill_call_passive(6497, id);
                _arrow = scr_throw(_target, false, other.target);
                
                if (_arrow)
                {
                    with (_arrow)
                        is_skill = true;
                }
            }
        }
    }
    
    if (!_arrow)
        event_inherited();
}
else
{
    event_inherited();
}
