function scr_globalFractionGetVillage(arg0, arg1, arg2 = undefined)
{
    var _villagesMap = scr_globalFraction(arg1, "villages");
    
    if (__is_undefined(arg2))
    {
        return ds_map_find_value(_villagesMap, arg0);
    }
    else
    {
        var _existingValue = ds_map_find_value(ds_map_find_value(_villagesMap, arg0), arg2);
        
        if (__is_undefined(_existingValue))
        {
            var _x = scr_globalFractionGetVillage(arg0, arg1, "x");
            var _y = scr_globalFractionGetVillage(arg0, arg1, "y");
            _existingValue = scr_globaltile_get(arg2, _x, _y);
        }
        
        return _existingValue;
    }
}
