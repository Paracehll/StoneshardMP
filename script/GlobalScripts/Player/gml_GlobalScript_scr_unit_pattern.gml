function scr_unit_pattern(arg0)
{
    with (arg0)
    {
        if (object_is(object_index, 3805))
        {
            if (is_mage)
                return 1;
            
            if (is_shoot)
                return 0;
            
            return 2;
        }
        else if (object_is(object_index, 5376))
        {
            return player_pattern;
        }
    }
    
    return 3;
}

function scr_unit_pattern_shoot_mage(arg0)
{
    var _pattern = scr_unit_pattern(arg0);
    return _pattern == 0 || _pattern == 1;
}

function scr_unit_pattern_name_get(arg0)
{
    var _pattern = scr_unit_pattern(arg0);
    
    switch (_pattern)
    {
        case 1:
            return "Mage";
            break;
        
        case 2:
            return "Melee";
            break;
        
        case 0:
            return "Ranger";
            break;
        
        case 3:
            return "N/A";
            break;
    }
    
    return "N/A";
}
