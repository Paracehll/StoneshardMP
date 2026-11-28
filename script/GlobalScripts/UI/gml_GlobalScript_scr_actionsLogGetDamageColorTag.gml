function scr_actionsLogGetDamageColorTag(arg0)
{
    var _colorTag = "~w~";
    
    if (arg0 == "Fire")
        _colorTag = "~o~";
    else if (arg0 == "Poison")
        _colorTag = "~dg~";
    else if (arg0 == "Shock")
        _colorTag = "~ly~";
    else if (arg0 == "Frost")
        _colorTag = "~c~";
    else if (arg0 == "Caustic")
        _colorTag = "~g~";
    else if (arg0 == "Arcane")
        _colorTag = "~p~";
    else if (arg0 == "Unholy")
        _colorTag = "~r~";
    else if (arg0 == "Sacred")
        _colorTag = "~ly~";
    else if (arg0 == "Psionic")
        _colorTag = "~dp~";
    
    return _colorTag;
}
