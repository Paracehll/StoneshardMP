function scr_onUnitEffectRemove(arg0, arg1)
{
    var _effectsList = scr_onUnitEffectsListGet(arg0, arg1);
    
    if (_effectsList != -1)
    {
        with (arg1)
        {
            var _effectsLayerList = ds_list_find_value_ext(_effectsList, depthLayer, -1);
            
            if (_effectsLayerList != -1)
            {
                var _effectIndex = ds_list_find_index(_effectsLayerList, arg1);
                
                if (_effectIndex != -1)
                    ds_list_delete(_effectsLayerList, _effectIndex);
            }
        }
        
        with (arg0)
            onUnitEffectsExistValidate = true;
    }
}
