function scr_shield_get_weight()
{
    var _shield_weight = "";
    
    with (o_weapon_slot_parent)
    {
        with (children)
        {
            if (type == "shield")
            {
                if (instance_exists(o_db_dual_shield) && Weight == "Light")
                    continue;
                else
                    _shield_weight = Weight;
            }
        }
    }
    
    return _shield_weight;
}
