function scr_onUnitEffectGet(arg0, arg1)
{
    var _effectsList = scr_onUnitEffectsListGet(arg0, -4);
    
    if (_effectsList != -1)
    {
        var _effectsListSize = ds_list_size(_effectsList);
        
        for (var _i = 0; _i < _effectsListSize; _i++)
        {
            var _effectsLayerList = ds_list_find_value(_effectsList, _i);
            var _effectsLayerListSize = ds_list_size(_effectsLayerList);
            
            for (var _j = 0; _j < _effectsLayerListSize; _j++)
            {
                with (ds_list_find_value(_effectsLayerList, _j))
                {
                    if (object_index == arg1)
                        return id;
                }
            }
        }
    }
    
    return -4;
}
