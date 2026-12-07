function scr_onUnitEffectsExist(arg0)
{
    var _effectsList = scr_onUnitEffectsListGet(arg0, -4);
    
    if (_effectsList != -1)
    {
        var _effectsListSize = ds_list_size(_effectsList);
        
        for (var _i = 0; _i < _effectsListSize; _i++)
        {
            if (ds_list_size(ds_list_find_value(_effectsList, _i)) > 0)
                return true;
        }
    }
    
    return false;
}
