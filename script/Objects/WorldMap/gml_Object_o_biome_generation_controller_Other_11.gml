var _playerGridX = global.playerGridX;
var _playerGridY = global.playerGridY;

if (_playerGridX >= 0 && _playerGridY >= 0)
{
    var _tileLocation = scr_globaltile_get("Location", _playerGridX, _playerGridY, "N/A");
    
    if (_tileLocation != "ruinedbrige01Steppe")
    {
        var _tileType = scr_globaltile_get("Type", _playerGridX, _playerGridY, "N/A");
        var _tileSubtype = scr_globaltile_get("Subtype", _playerGridX, _playerGridY, "N/A");
        var _tileClass = scr_globaltile_get("Class", _playerGridX, _playerGridY, "N/A");
        
        if (fakeRoad || (_tileSubtype != "Location" && _tileType != "Settlement" && _tileType != "Satellite"))
        {
            if (scr_glmap_hasRoad(_playerGridX, _playerGridY) && !scr_glmap_hasWater(_playerGridX, _playerGridY))
            {
                var _index = scr_glmap_findRoadTile(_playerGridX, _playerGridY) + 1;
                var _roadOption = (_index < 3) ? ("_" + choose("0", "1", "2")) : "";
                var _presetName = "r_prce_road" + string(_index) + _roadOption;
                scr_preset_create(0, 0, _presetName, global.presets_map_encounter);
            }
        }
    }
    
    var _randomRoadList = randomRoadList;
    var _randomRoadOutRangeList = randomRoadOutRangeList;
    
    with (c_road)
    {
        if (x > 104 && x < (room_width - 260) && y > 104 && y < (room_height - 260))
            ds_list_add(_randomRoadList, id);
        else
            ds_list_add(_randomRoadOutRangeList, id);
    }
    
    if (_tileLocation != "FuneralCave")
    {
        var _mount = scr_globaltile_get("MountDirection", _playerGridX, _playerGridY, "N/A");
        
        if (_mount != "N/A" && _mount != "")
            scr_preset_create(0, 0, "r_prce_Mountains_" + _mount, global.presets_map_encounter);
    }
}
