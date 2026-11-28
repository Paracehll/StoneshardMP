function scr_npc_lines_check_village(arg0, arg1 = -4)
{
    var _location = scr_glmap_getLocation(arg0);
    
    if (scr_globalmapFogGet(_location.x, _location.y) == 1 && room != arg1)
        return true;
    
    return false;
}

function scr_npc_lines_uncheck_village(arg0, arg1 = -4)
{
    var _location = scr_glmap_getLocation(arg0);
    
    if (scr_globalmapFogGet(_location.x, _location.y) == 0 && room != arg1)
        return true;
    
    return false;
}
