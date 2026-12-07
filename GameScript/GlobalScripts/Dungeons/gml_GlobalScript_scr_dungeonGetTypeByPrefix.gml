function scr_dungeonGetTypeByPrefix(arg0)
{
    var _roomName = string_split(arg0, "_", true, 100);
    var _currentFloor = 0;
    var _dungeonType = "";
    
    switch (_roomName[2])
    {
        case "f2":
        case "church":
            _currentFloor = 2;
            break;
        
        default:
            _currentFloor = 1;
            break;
    }
    
    switch (_roomName[1])
    {
        case "prc":
            _dungeonType = "Crypt";
            break;
        
        case "prcav":
            _dungeonType = "Cave";
            break;
        
        case "prcat":
            _dungeonType = "Catacombs";
            break;
        
        case "prb":
            _dungeonType = "Bastion";
            break;
        
        case "prprlg":
            _dungeonType = "Church";
            break;
    }
    
    return [_dungeonType, _currentFloor];
}
