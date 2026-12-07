function scr_onUnitEffectsDestroy()
{
    var _effectsList = scr_onUnitEffectsListGet(id, -4);
    
    if (_effectsList != -1)
    {
        var _effectsListSize = ds_list_size(_effectsList);
        
        for (var _i = 0; _i < _effectsListSize; _i++)
        {
            var _effectsLayerList = ds_list_find_value(_effectsList, _i);
            var _effectsLayerListSize = ds_list_size(_effectsLayerList);
            
            while (_effectsLayerListSize > 0)
            {
                var _effectID = ds_list_find_value(_effectsLayerList, 0);
                
                if (instance_exists(_effectID))
                    instance_destroy(_effectID);
                else
                    ds_list_delete(_effectsLayerList, 0);
                
                _effectsLayerListSize = ds_list_size(_effectsLayerList);
            }
        }
    }
}
