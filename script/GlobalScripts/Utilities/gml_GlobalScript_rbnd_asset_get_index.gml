global.assets_cache_map = __dsDebuggerMapCreate();

function __asset_get_index(arg0)
{
    var _assetsCacheMap = global.assets_cache_map;
    var _assetIndex = ds_map_find_value(_assetsCacheMap, arg0);
    
    if (__is_undefined(_assetIndex))
    {
        _assetIndex = asset_get_index(arg0);
        ds_map_set(_assetsCacheMap, arg0, _assetIndex);
    }
    
    return _assetIndex;
}
