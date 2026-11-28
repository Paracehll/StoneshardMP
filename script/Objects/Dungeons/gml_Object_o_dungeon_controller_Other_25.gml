var _currentFloor = scr_dungeonGetCurrentFloorNumber();
var _enterRole = (0 || global.playerGridX == -4) ? "Entrance" : ((_currentFloor > 1) ? "Ascent" : "Entrance");
var _exitRole = (0 || global.playerGridX == -4) ? "Descent" : ((_currentFloor == settings.FloorNumber) ? "Boss" : "Descent");
var _roomNumbers = settings.RoomsNumbers;
var _questName = settings.QuestType;
scr_dungeonChangeNodeRole(floorGraph, "0", _enterRole);

if (settings.HasLoop)
    scr_dungeonChangeNodeRole(floorGraph, "2", "Loop");

if (_questName == "crypt_SoulWells" || _questName == "catacombs_DeadBodies")
{
    var _typeQuest = "";
    var _invalideConnect = -4;
    
    switch (_questName)
    {
        case "crypt_SoulWells":
            _typeQuest = "crypt_SoulWells";
            _invalideConnect = "north";
            break;
        
        case "catacombs_DeadBodies":
            _typeQuest = "catacombs_DeadBodies";
            break;
    }
    
    var _questRoomNumber = scr_dungeonGetQuestRoomNumber();
    _roomNumbers.questRoom -= _questRoomNumber;
    
    for (var i = 0; i < _questRoomNumber; i++)
    {
        var _room = scr_dungeonGetRandomRoomNodeByRole(floorGraph, "None", _typeQuest, _invalideConnect);
        
        if (__is_undefined(_room))
        {
            scr_dungeonRestartDungeon("Квестовые комнаты");
            exit;
        }
        
        scr_dungeonChangeNodeRole(floorGraph, ds_map_find_value(_room, "name"), _questName);
    }
}

var _hub = _roomNumbers.hubRoom;

if (_hub > 0)
{
    if (_roomNumbers.questRoom <= 0 && settings.DungeonType == "Bastion" && settings.HasKennel)
    {
        _hub -= 1;
        var _randomRoom = scr_dungeonGetRandomRoomNodeByRole(floorGraph, "None", "None", "west");
        var _randomRoomName = ds_map_find_value(_randomRoom, "name");
        scr_dungeonChangeNodeRole(floorGraph, _randomRoomName, "Kennel");
        
        if (__is_undefined(_randomRoom))
        {
            scr_dungeonRestartDungeon("Псарня");
            exit;
        }
    }
    
    for (var i = 0; i < _hub; i++)
    {
        var _randomRoom = scr_dungeonGetRandomRoomNodeByRole(floorGraph, "None");
        var _randomRoomName = ds_map_find_value(_randomRoom, "name");
        scr_dungeonChangeNodeRole(floorGraph, _randomRoomName, "Hub");
    }
}

var _smallHub = _roomNumbers.smallHubRoom;

if (_smallHub > 0)
{
    for (var i = 0; i < _smallHub; i++)
    {
        var _randomRoom = scr_dungeonGetRandomRoomNodeByRole(floorGraph, "None");
        var _randomRoomName = ds_map_find_value(_randomRoom, "name");
        scr_dungeonChangeNodeRole(floorGraph, _randomRoomName, "SmallHub");
    }
}

var _blankRoom = scr_dungeonGetAllRoomNodeByRole(floorGraph, "None");
var _blankRoomNumbers = array_length(_blankRoom);

if (_blankRoomNumbers > 0)
{
    for (var i = 0; i < _blankRoomNumbers; i++)
        scr_dungeonChangeNodeRole(floorGraph, ds_map_find_value(_blankRoom[i], "name"), "Hub");
}

if (!scr_dungeonConnectMainRooms(settings))
{
    scr_dungeonRestartDungeon("Основные румы");
    exit;
}

var _bossRoom = _roomNumbers.bossRoom;
var _descent = _roomNumbers.descentRoom;

if (_bossRoom > 0 || _descent > 0)
{
    var _farthestRoomName = scr_dungeonGetFarthestRoom(floorGraph);
    var _farthestRoomNode = ds_map_find_value(floorGraph, _farthestRoomName);
    var _freeConectors = scr_dungeonGetFreeConnector(_farthestRoomNode);
    var _freeConectorsSize = array_length(_freeConectors);
    var _roomName = _exitRole;
    var _exitNode = scr_dungeonCreateRoomNode(floorGraph, _roomName, _exitRole);
    var _tryWelding = false;
    var _try = 0;
    var _direction;
    
    do
    {
        _direction = _freeConectors[_try];
        _tryWelding = scr_dungeonWeldingTwoRooms(_farthestRoomNode, _direction, _exitNode, true);
        _try++;
    }
    until (_tryWelding || _try >= _freeConectorsSize);
    
    if (_tryWelding)
    {
        scr_dungeonAddRoomEdge(floorGraph, ds_map_find_value(_farthestRoomNode, "name"), _direction, _roomName, true);
    }
    else
    {
        scr_dungeonRestartDungeon("Выход или босс");
        exit;
    }
}

if (_questName == "catacombs_Relic" || _questName == "catacombs_Scouts" || _questName == "bastion_Workshops" || _questName == "bastion_StolenGoods")
{
    if (_roomNumbers.utilityRoom > 0)
        _roomNumbers.utilityRoom -= scr_dungeonGetQuestRoomNumber();
}

var _utilityRoom = _roomNumbers.utilityRoom;

if (_utilityRoom > 0)
{
    if (settings.HasArmory)
    {
        _roomNumbers.utilityRoom -= 1;
        
        if (!scr_dungeonCreateEdgeRoom(1, "Armory", ["Hub", "Descent", "Loop"], "Armory"))
        {
            scr_dungeonRestartDungeon("Оружейка");
            exit;
        }
    }
    
    if (settings.HasLibrary)
    {
        _roomNumbers.utilityRoom -= 1;
        
        if (!scr_dungeonCreateEdgeRoom(1, "LibraryRoom", ["Hub", "Descent", "Loop"], "libraryRoom"))
        {
            scr_dungeonRestartDungeon("Библиотека");
            exit;
        }
    }
    
    if (settings.HasKitchen)
    {
        _roomNumbers.utilityRoom -= 1;
        
        if (!scr_dungeonCreateEdgeRoom(1, "KitchenRoom", ["Hub", "Descent", "Loop"], "kitchenRoom"))
        {
            scr_dungeonRestartDungeon("Кухня");
            exit;
        }
    }
    
    if (!scr_dungeonCreateEdgeRoom(_roomNumbers.utilityRoom, "UtilityRoom", ["Hub", "Descent", "Loop"], "utilityRoom"))
    {
        scr_dungeonRestartDungeon("UtilityRoom");
        exit;
    }
}

var _questRoom = _roomNumbers.questRoom;

if (_questRoom > 0)
{
    switch (_questName)
    {
        case "crypt_Manuscripts":
        case "crypt_UnholyAltar":
        case "crypt_Grimoire":
        case "catacombs_Scouts":
        case "bastion_StolenGoods":
            if (_questName == "catacombs_Scouts" && settings.NPCType == -4)
                break;
            
            var _hasdoor = true;
            var _questRoomCount = scr_dungeonGetQuestRoomNumber();
            _roomNumbers.questRoom -= _questRoomCount;
            var _hasQuestRoom = false;
            var _contractFilterRooms = ["Hub", "Descent", "Loop", "SmallHub"];
            
            if (_questName != "crypt_UnholyAltar")
                array_push(_contractFilterRooms, "Ascent");
            
            var _role = _questName;
            
            if (settings.DungeonType == "Crypt")
                _hasdoor = false;
            
            if (_questName == "crypt_Manuscripts")
                _roomNumbers.smallRoom -= _questRoomCount;
            
            if (!scr_dungeonCreateEdgeRoom(_questRoomCount, _role, _contractFilterRooms, "questRoom", _hasdoor, true))
            {
                scr_dungeonRestartDungeon("Квестовые комнаты");
                exit;
            }
            
            break;
    }
    
    if (_questName == "bastion_Workshops" || _questName == "catacombs_Relic")
    {
        _currentFloor = scr_dungeonGetCurrentFloorNumber();
        var _questRoomCount = scr_dungeonGetQuestRoomNumber();
        _roomNumbers.questRoom -= _questRoomCount;
        _questRoom = scr_globaltile_dungeon_get("dungeon_questFloor");
        var _questArray = string_split(_questRoom, "<", false, 100);
        var _roomCount = 0;
        _size = array_length(_questArray);
        var _roomsArray;
        
        switch (_questName)
        {
            case "bastion_Workshops":
                _roomsArray = ["bastion_Workshops_v1", "bastion_Workshops_v2", "bastion_Workshops_v3"];
                break;
            
            case "catacombs_Relic":
                _roomsArray = ["catacombs_Relic_v1", "catacombs_Relic_v2", "catacombs_Relic_v3"];
                break;
        }
        
        for (var _i = 0; _i < _size; _i++)
        {
            if (_questArray[_i] == _currentFloor)
            {
                var _spawn = scr_dungeonCreateEdgeRoom(1, _roomsArray[_i], ["Hub", "Descent", "Loop", "SmallHub", "Ascent"], "questGroupRoom" + string(_i), true);
                
                if (!_spawn)
                {
                    scr_dungeonRestartDungeon("Комнаты questgroup " + string(_i));
                    exit;
                }
            }
        }
    }
    
    if (_questName == "bastion_HostageOsbrook" || _questName == "bastion_HostageMannshire" || _questName == "bastion_HostageDenbrie" || _questName == "bastion_HostageEmissar" || _questName == "bastion_HostageRottenWillow")
    {
        _roomNumbers.questRoom -= 1;
        var _questRoomCount = scr_dungeonGetQuestRoomNumber();
        
        if (!scr_dungeonCreateEdgeRoom(_questRoomCount, "bastion_Hostage", ["Hub", "Descent", "Loop", "SmallHub"], "BastionHostage,", true))
        {
            scr_dungeonRestartDungeon("Комнаты BastionHostage");
            exit;
        }
    }
}

var _modificationRoom = _roomNumbers.modificationRoom;

if (_modificationRoom > 0)
{
    if (scr_globaltile_dungeon_get("dungeon_modificationFloor") == _currentFloor)
    {
        if (settings.Modification == "ascension")
        {
            _roomNumbers.modificationRoom -= 1;
            
            if (!scr_dungeonCreateEdgeRoom(1, "catacombs_Ascension", ["Hub", "Descent", "Loop", "SmallHub"], "AscensionRoom", true, true))
            {
                scr_dungeonRestartDungeon("Комнаты AscensionRoom");
                exit;
            }
        }
        
        if (settings.Modification == "trapgate")
        {
            _roomNumbers.modificationRoom -= 1;
            var _levelType = "";
            
            switch (settings.DungeonType)
            {
                case "Catacombs":
                    _levelType = "catacombs_Lever";
                    break;
                
                case "Bastion":
                    _levelType = "bastion_Lever";
                    break;
                
                case "Crypt":
                    _levelType = "crypt_Lever";
                    break;
            }
            
            if (!scr_dungeonCreateEdgeRoom(1, _levelType, ["Hub", "Descent", "Loop", "SmallHub", "UtilityRoom"], "levelRoom", false, true))
            {
                scr_dungeonRestartDungeon("Комнаты Dungeon_Modification_Trapgate");
                exit;
            }
        }
    }
}

var _smallRoom = _roomNumbers.smallRoom;

if (_smallRoom > 0)
{
    if (settings.DungeonType == "Crypt")
    {
        if (!scr_dungeonCreateEdgeRoom(_roomNumbers.smallRoom, "SmallRoom", ["Hub", "SmallHub", "Entrance", "Loop"], "smallRoom", _currentFloor == 1))
        {
            scr_dungeonRestartDungeon("Обычные комнаты");
            exit;
        }
    }
    
    if (settings.DungeonType == "Catacombs")
    {
        if (settings.HasAlchemy)
        {
            _roomNumbers.smallRoom -= 1;
            
            if (!scr_dungeonCreateEdgeRoom(1, "AlchemyRoom", ["LibraryRoom", "UtilityRoom", "catacombs_Relic_v1", "catacombs_Relic_v2", "catacombs_Relic_v3"], "alchemyRoom"))
            {
                scr_dungeonRestartDungeon("Комната алхимика");
                exit;
            }
        }
        
        if (!scr_dungeonCreateEdgeRoom(_roomNumbers.smallRoom, "StoreRoom", ["LibraryRoom", "UtilityRoom", "catacombs_Relic_v1", "catacombs_Relic_v2", "catacombs_Relic_v3"], "storageRoom"))
        {
            scr_dungeonRestartDungeon("Cклад с лутом ");
            exit;
        }
    }
    
    if (settings.DungeonType == "Cave")
    {
        if (!scr_dungeonCreateEdgeRoom(_roomNumbers.smallRoom, "SmallRoom", ["Hub", "Entrance"], "smallRoom", _currentFloor == 1))
        {
            scr_dungeonRestartDungeon("Обычные комнаты");
            exit;
        }
    }
}

if (settings.HasSecretRoom && scr_globaltile_dungeon_get("dungeon_secretFloor") == _currentFloor)
{
    var _posibleRoom = ["Hub", "Descent", "Loop", "SmallHub"];
    
    if (_questName == "bastion_Workshops")
        array_push(_posibleRoom, "UtilityRoom");
    
    if (!scr_dungeonCreateEdgeRoom(1, "Secret", _posibleRoom, "secretRoom"))
    {
        scr_dungeonRestartDungeon("Секретки");
        exit;
    }
}

var _size = ds_map_size(floorGraph);
var _key = ds_map_find_first(floorGraph);

for (var i = 0; i < _size; i++)
{
    ds_list_add(floorRoomsList, ds_map_find_value(ds_map_find_value(floorGraph, _key), "struct"));
    _key = ds_map_find_next(floorGraph, _key);
}

if (settings.DungeonType != "Cave")
{
    var _crushRoom = scr_dungeonGetRoomsByRole(floorGraph, ["Hub", "SmallHub", "Ascent", "Entrance", "Loop", "Descent", "crypt_SoulWells", "crypt_UnholyAltar"]);
    var _chance = global.forceDebris ? 100 : 10;
    scr_dungeonSetDebris(_crushRoom, settings, _chance);
}

scr_dungeonSaveGraph();
