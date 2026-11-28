function scr_onUnitEffectAdd(arg0, arg1)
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
                
                if (_effectIndex == -1)
                {
                    ds_list_add(_effectsLayerList, arg1);
                    scr_onUnitEffectsLayerListSort(_effectsLayerList);
                }
            }
        }
        
        with (arg0)
            onUnitEffectsExistValidate = true;
    }
}
