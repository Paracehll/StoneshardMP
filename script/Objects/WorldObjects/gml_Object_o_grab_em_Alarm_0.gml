if (instance_exists(owner) && instance_exists(target))
{
    var _def = 0;
    var hit;
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        hit = scr_skill_attack();
        
        with (other.target)
        {
            with (scr_guiAnimation(1899, 1, 1, 0))
                scr_set_lt();
        }
    }
    
    if (hit)
    {
        if (Body_Part_target == "rlegs" || Body_Part_target == "legs")
        {
            if (is_player(target))
            {
                if (instance_exists(o_inv_boots.children) && o_inv_boots.children.equipped)
                    _def = ds_map_find_value(o_inv_boots.children.data, "DEF");
            }
            else
            {
                _def = target.Legs_DEF;
            }
            
            if (scr_chance_value(80 - (_def * 10)))
                scr_effect_create(5922, 2, target, owner);
        }
        else if (Body_Part_target == "rhand" || Body_Part_target == "lhand")
        {
            if (is_player(target))
            {
                if (instance_exists(o_inv_gloves.children) && o_inv_gloves.children.equipped)
                    _def = ds_map_find_value(o_inv_gloves.children.data, "DEF");
                
                if (scr_chance_value(50 - (_def * 10)))
                {
                    var _slot = 4778;
                    
                    if (Body_Part_target == "lhand")
                        _slot = 4780;
                    
                    with (_slot)
                    {
                        with (children)
                        {
                            if (!ds_map_find_value(data, "is_cursed"))
                            {
                                forced_drop = true;
                                event_user(15);
                            }
                        }
                    }
                }
            }
            else
            {
                _def = target.Arms_DEF;
            }
        }
    }
}

event_inherited();
