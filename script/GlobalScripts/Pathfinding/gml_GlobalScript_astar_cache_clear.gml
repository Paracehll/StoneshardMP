function astar_cache_clear()
{
    var key = ds_map_find_first(global.__astar_cache__);
    
    repeat (ds_map_size(global.__astar_cache__))
    {
        path_delete(ds_map_find_value(global.__astar_cache__, key));
        key = ds_map_find_next(global.__astar_cache__, key);
    }
    
    global.__astar_cache__ = __dsDebuggerMapDestroy(global.__astar_cache__);
    global.__astar_cache__ = __dsDebuggerMapCreate();
}
