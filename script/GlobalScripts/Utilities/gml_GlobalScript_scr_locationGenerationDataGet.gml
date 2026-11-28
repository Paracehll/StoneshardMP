function scr_locationGenerationDataGet(arg0, arg1, arg2 = undefined)
{
    var _locationDataMap = scr_locationGet(arg0);
    var _value = arg2;
    
    if (_locationDataMap != -1)
    {
        var _locationGenerationDataMap = ds_map_find_value_ext(_locationDataMap, "generationDataMap", -1);
        
        if (_locationGenerationDataMap != -1)
            _value = ds_map_find_value_ext(_locationGenerationDataMap, arg1, arg2);
    }
    
    return _value;
}
