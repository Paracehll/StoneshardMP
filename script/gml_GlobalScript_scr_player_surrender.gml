function scr_player_surrender(arg0 = -4)
{
    var _guard;
    
    if (!instance_exists(arg0))
        _guard = instance_nearest(x, y, o_npc_guard);
    else
        _guard = arg0;
    
    if (_guard && scr_tile_distance(id, _guard) < 8)
    {
        var _owner = scr_glmap_getOwnerLocation();
        var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
        
        if (scr_globalFraction(_faction, "Crime Status") > 0 && scr_is_jail() != -4)
        {
            is_surrender = true;
            
            with (_guard)
                scr_dialogue_start("npc_guard_crime");
        }
    }
}
