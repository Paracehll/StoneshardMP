function scr_caravanAppearanceGetName(arg0, arg1 = true, arg2 = true)
{
    if (0 || global.playerGridX == -4)
        return "";
    
    var _appearanceKey = scr_caravanAppearanceGet(arg0);
    
    if (_appearanceKey == "blank")
    {
        _appearanceKey = "";
    }
    else
    {
        if (arg1)
            _appearanceKey = scr_stringTransformFirst(_appearanceKey, true);
        
        if (arg2)
            _appearanceKey = "_" + _appearanceKey;
    }
    
    return _appearanceKey;
}
