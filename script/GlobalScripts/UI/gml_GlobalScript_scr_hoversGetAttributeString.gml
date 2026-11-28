function scr_hoversGetAttributeString(arg0, arg1, arg2 = true, arg3 = true)
{
    var _attributeValueString = scr_stringNumberFormat(arg1);
    
    if (arg2)
    {
        if (arg1 > 0)
            _attributeValueString = "+" + _attributeValueString;
    }
    
    if (arg3)
        _attributeValueString += scr_atr_percent(arg0);
    
    return _attributeValueString;
}
