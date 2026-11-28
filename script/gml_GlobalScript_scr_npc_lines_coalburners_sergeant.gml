function scr_npc_lines_coalburners_sergeant_check_willow()
{
    var _willow = scr_glmap_getLocation("RottenWillow");
    
    if (!_willow)
        return false;
    
    var _willow_x = _willow.x;
    var _willow_y = _willow.y;
    
    if (scr_globaltile_get("isOpen", _willow_x, _willow_y))
        return true;
    
    return false;
}
