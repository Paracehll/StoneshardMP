function scr_get_damage_of_weapon(arg0 = true, arg1 = 5376)
{
    if (arg0)
    {
        var _isTwoHand = false;
        var _dmg = 0;
        
        with (o_weapon_slot_parent)
        {
            if (instance_exists(children))
            {
                if (children.object_index == o_inv_slot)
                {
                    with (children)
                    {
                        if (equipped)
                            _dmg += ds_map_find_value_ext(data, "DMG", 0);
                    }
                    
                    if (children.hands == 2)
                    {
                        _isTwoHand = true;
                        break;
                    }
                }
            }
        }
        
        return _dmg;
    }
    else
    {
        with (arg1)
            return bDMG;
    }
}
