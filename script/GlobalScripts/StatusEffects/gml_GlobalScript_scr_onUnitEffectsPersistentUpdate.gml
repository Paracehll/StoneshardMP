function scr_onUnitEffectsPersistentUpdate(arg0, arg1)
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
                scr_onUnitEffectPersistentUpdate(ds_list_find_value(_effectsLayerList, _j), arg1);
        }
    }
}
