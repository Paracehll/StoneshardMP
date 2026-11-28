if (instance_exists(owner) && instance_exists(target))
{
    with (target)
    {
        if (object_is_ancestor(object_index, o_unit))
        {
            Body_Part_target = "";
            
            if (!is_player())
            {
                Body_Part_target = "tors";
                var _min = Body_DEF;
                
                if (Head_DEF < _min)
                {
                    _min = Head_DEF;
                    Body_Part_target = "head";
                }
                
                if (Arms_DEF < _min)
                {
                    _min = Arms_DEF;
                    Body_Part_target = choose("lhand", "rhand");
                }
                
                if (Legs_DEF < _min)
                    Body_Part_target = choose("legs", "rlegs");
                
                if (!scr_array_contains(Body_Part_available, Body_Part_target))
                    Body_Part_target = "tors";
            }
            else
            {
                var _min = 1000;
                var _item = -4;
                
                with (o_armor_slot_parent)
                {
                    if (object_index == o_inv_belt || object_index == o_inv_back)
                        continue;
                    
                    if (children > 0)
                    {
                        with (children)
                        {
                            var _def = scr_inv_atr("DEF");
                            
                            if (!__is_undefined(_def))
                            {
                                if (_def < _min)
                                {
                                    _min = _def;
                                    _item = other.object_index;
                                }
                            }
                        }
                    }
                    else
                    {
                        _min = 0;
                        _item = object_index;
                        break;
                    }
                }
                
                if (_item != -4)
                {
                    switch (_item)
                    {
                        case 4784:
                            Body_Part_target = "tors";
                            break;
                        
                        case 4790:
                            Body_Part_target = "head";
                            break;
                        
                        case 4787:
                            Body_Part_target = choose("lhand", "rhand");
                            break;
                        
                        case 4786:
                            Body_Part_target = choose("legs", "rlegs");
                            break;
                    }
                }
            }
        }
    }
    
    var _evs = -2.5 * owner.AGL;
    var _prr = -2.5 * owner.STR;
    scr_temp_effect_update(object_index, target, "EVS", _evs, 1, 1, 1);
    scr_temp_effect_update(object_index, target, "PRR", _prr, 1, 1, 1);
    
    with (owner)
    {
        if (is_player() && scr_is_weapon_type_shooting())
        {
            with (other.id)
                event_user(15);
            
            var _target;
            
            if (other.target.object_index == o_attacked_target)
                _target = 5287;
            else
                _target = scr_shoot_target_miss(other.target, id);
            
            var hit = scr_throw(_target, false, other.target);
            
            if (hit)
                other.turn_change = false;
            
            other.target = _target;
        }
        else if (is_shoot)
        {
            with (other.id)
                event_user(15);
            
            var _target = scr_shoot_target_miss(other.target, id);
            var hit = scr_throw(_target, false, other.target);
            
            if (hit)
                other.turn_change = false;
            
            other.target = _target;
        }
        else
        {
            var hit = scr_skill_attack("any");
            
            with (other.id)
                event_user(0);
        }
    }
}

if (turn_change)
    event_inherited();
