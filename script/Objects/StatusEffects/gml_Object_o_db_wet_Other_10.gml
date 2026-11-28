event_inherited();

if (scr_campfire_is_near(target))
    duration -= 5;

if (is_player(target))
{
    var _is_cloak = false;
    
    with (o_inv_back)
    {
        with (children)
        {
            if (type == "Back")
                _is_cloak = true;
        }
    }
    
    if (!_is_cloak || target.isGround < 1)
    {
        if (stage >= 3)
        {
            with (o_inv_slot)
            {
                if (equipped && Material == "metal")
                {
                    if (ds_map_find_value(data, "Metatype") == "Armor")
                        scr_duration_decrese_simple(0.0005, id);
                }
            }
        }
    }
    
    if (stage >= 3 && target.isGround >= 0)
        scr_psy_change("MoraleSituational", -0.005, "wet");
}

event_user(5);
