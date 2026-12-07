function scr_dungeonGetDoorSpawnShance(arg0, arg1, arg2)
{
    var _settings = o_dungeon_controller.settings;
    var _currentFloor = _settings.CurrentFloor;
    var _hasDoor = true;
    
    switch (arg0)
    {
        case "mid_and_mid":
            switch (_settings.DungeonType)
            {
                case "Catacombs":
                    _hasDoor = (_currentFloor > 1) ? false : bool(scr_chance_value(20));
                    break;
                
                case "Church":
                    _hasDoor = (_currentFloor == 1) ? false : bool(scr_chance_value(20));
                    break;
            }
            
            break;
        
        case "big_and_small":
            switch (_settings.DungeonType)
            {
                case "Crypt":
                    _hasDoor = _currentFloor == 1;
                    break;
            }
            
            break;
    }
    
    if (arg1.Type == "catacombs_Ascension" || arg2.Type == "catacombs_Ascension")
        _hasDoor = true;
    
    return _hasDoor;
}
