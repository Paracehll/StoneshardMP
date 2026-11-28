function scr_faction_map_init()
{
    global.faction_map = __dsDebuggerMapCreate();
}

function scr_faction_map_clear()
{
    global.faction_map = __dsDebuggerMapDestroy(global.faction_map);
}

global.faction_map = -4;
