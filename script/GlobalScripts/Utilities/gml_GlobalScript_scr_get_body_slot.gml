function scr_get_body_slot(arg0)
{
    if (arg0 == "head")
    {
        return 4790;
    }
    else if (arg0 == "tors")
    {
        if (scr_chance_value(2.5))
            return 4782;
        else if (scr_chance_value(5))
            return 4789;
        else
            return 4784;
    }
    else if (arg0 == "rhand" || arg0 == "lhand")
    {
        return 4787;
    }
    else
    {
        return 4786;
    }
}

function scr_get_body_resistance(arg0, arg1)
{
    var _resistance = 0;
    
    with (arg0)
    {
        _resistance = Bleeding_Resistance;
        
        if (is_player())
        {
            if (arg1 == "head")
                _resistance = Bleeding_Resistance_Head;
            else if (arg1 == "tors")
                _resistance = Bleeding_Resistance_Tors;
            else if (arg1 == "lhand" || arg1 == "rhand")
                _resistance = Bleeding_Resistance_Hands;
            else if (arg1 == "legs" || arg1 == "rlegs")
                _resistance = Bleeding_Resistance_Legs;
        }
    }
    
    return _resistance;
}
