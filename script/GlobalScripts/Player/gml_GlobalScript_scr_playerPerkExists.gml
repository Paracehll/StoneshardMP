function scr_playerPerkExists(arg0)
{
    if (is_string(arg0))
    {
        var _perk_name = arg0;
        arg0 = __asset_get_index(_perk_name);
        
        if (!object_exists(arg0))
            return false;
    }
    
    return instance_exists(arg0);
}
