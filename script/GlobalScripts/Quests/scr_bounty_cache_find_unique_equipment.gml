function scr_bounty_cache_find_unique_equipment()
{
    var _level = round(argument[0]);
    
    if (_level < 3 || _level > 5)
        return "";
    
    var _pool_fn = asset_get_index("scr_bounty_revamp_unique_pool");
    
    if (_pool_fn == -1)
        return "";
    
    var _pool = script_execute(_pool_fn, _level);
    var _candidates = _pool[1];
    
    if (array_length(_candidates) > 0)
        return _candidates[irandom(array_length(_candidates) - 1)];
    
    return "";
}
