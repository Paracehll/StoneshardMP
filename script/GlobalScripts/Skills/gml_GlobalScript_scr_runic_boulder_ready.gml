function scr_runic_boulder_ready()
{
    if (!instance_exists(o_player))
        return -4;
    
    var _boulder = scr_find_boulder(o_player.id, range);
    
    if (_boulder)
        return true;
    
    return false;
}
