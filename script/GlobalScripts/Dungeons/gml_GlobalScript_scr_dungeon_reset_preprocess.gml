function scr_dungeon_reset_preprocess(arg0, arg1, arg2 = true)
{
    if (arg2)
        scr_globaltile_reset(arg0, arg1, -4, "N/A", false);
    
    var _TierSame = 75;
    var _TierDecrease = 15 - scr_atr("LVL");
    var _TierIncrease = 100 - _TierSame - _TierDecrease;
    var _addLvl = 0;
    
    if (!scr_chance_value(_TierSame))
    {
        if (scr_chance_value(_TierDecrease))
            _addLvl = -5;
        else if (scr_chance_value(_TierIncrease))
            _addLvl = 5;
    }
    
    var _lvlMax = scr_globaltile_dungeon_get("mob_lvl_max", arg0, arg1);
    var _lvlMin = scr_globaltile_dungeon_get("mob_lvl_min", arg0, arg1);
    var _maxCap = 20;
    var _minCap = 10;
    
    if (scr_globaltile_dungeon_get("dungeon_faction", arg0, arg1) == "o_vamp")
    {
        _maxCap = 20;
        _minCap = 5;
    }
    
    scr_globaltile_dungeon_set("mob_lvl_max", clamp(_lvlMax + _addLvl, 5, _maxCap), arg0, arg1);
    scr_globaltile_dungeon_set("mob_lvl_min", clamp(_lvlMin + _addLvl, 1, _minCap), arg0, arg1);
    var _dungeVer = scr_globaltile_dungeon_get("dungeVer", arg0, arg1);
    
    if (_dungeVer < 0)
        _dungeVer = 0;
    
    scr_globaltile_dungeon_set("dungeVer", _dungeVer + 1, arg0, arg1);
    scr_glmap_InitDungeonMaps(arg0, arg1);
}
