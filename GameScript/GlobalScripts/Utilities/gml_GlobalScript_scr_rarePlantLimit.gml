function scr_rarePlantLimit()
{
    var _dungeon_Tier = scr_globaldungeonTierGet();
    var _n = 2;
    var _class = scr_globaltile_get("Class");
    
    if (_class == "Owergrown")
        _n = 3;
    else if (_class == "MineBandits" || _class == "MineAbandoned")
        _n = 1;
    
    return 1 + (_n * _dungeon_Tier);
}
