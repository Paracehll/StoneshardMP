function astar_cache_init()
{
    if (!variable_global_exists("__astar_cache__"))
        global.__astar_cache__ = __dsDebuggerMapCreate();
}
