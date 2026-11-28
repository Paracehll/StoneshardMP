function scr_create_ghost_placefree(arg0, arg1 = 3998)
{
    var _tier = scr_globaldungeonTierGet();
    lootScriptShowData(_tier);
    var _ghost = -4;
    
    if (scr_chance_value(arg0))
    {
        var _enemy = scr_FindMobByTag(["Any"], "Any", _tier, "", "spectre", true);
        var _array = scr_free_tile_array(x, y, 1);
        
        if (is_array(_array))
            _ghost = scr_enemy_create(x + _array[0], y + _array[1], _enemy);
    }
    
    with (_ghost)
    {
        scr_characterStatsUpdateAdd("disturbedWraiths", 1);
        scr_agred(100);
        skip_turn = true;
        return true;
    }
    
    return false;
}
