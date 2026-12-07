function scr_dungeonDeleteSeedInGlobalmap(arg0)
{
    floorSeedArray[arg0 - 1] = string(-4);
    var _newFloorArray = "";
    var _size = array_length(floorSeedArray);
    
    for (var i = 0; i < _size; i++)
    {
        var _pref = (i == (_size - 1)) ? "" : "<";
        _newFloorArray += (floorSeedArray[i] + _pref);
    }
    
    if (!(0 || global.playerGridX == -4))
        scr_globaltile_dungeon_set("DungeonSeed", _newFloorArray);
    else
        global.dungeonSeed = _newFloorArray;
}
