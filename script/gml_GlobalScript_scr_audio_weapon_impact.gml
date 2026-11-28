function scr_audio_weapon_impact()
{
    var _damage_type = "";
    
    if (argument_count > 0)
        _damage_type = argument[0];
    
    var sound = -4;
    
    if (_damage_type == "")
    {
        _damage_type = DamageType;
        
        if (is_player())
        {
            var _count = 0;
            
            with (o_weapon_slot_parent)
            {
                if (children > 0)
                {
                    with (children)
                    {
                        if (equipped)
                        {
                            if (type != "arrows")
                                _count++;
                        }
                    }
                }
            }
            
            if (!_count)
                return sound;
        }
    }
    
    if (_damage_type == "Blunt_Damage")
        sound = choose(1440, 1441, 1442, 1443);
    else if (_damage_type == "Piercing_Damage")
        sound = choose(1449, 1450, 1451, 1452);
    else if (_damage_type == "Rending_Damage")
        sound = choose(1457, 1458, 1459, 1460);
    else if (_damage_type != "Blank")
        sound = choose(1444, 1445, 1447, 1448);
    
    return sound;
}
