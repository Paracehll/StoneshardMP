scr_dungeonGetStatic(floorGraph);
statstic = ["Seed: " + settings.Seed, "Contract: " + settings.QuestType, "Modification: " + ((settings.Modification != "N/A") ? settings.Modification : "N/A"), "Tier: " + string(settings.Tier), "Has loop: " + (settings.HasLoop ? "true" : "false"), "Time: " + string(generationTime) + "s", "Current floor: " + string(settings.CurrentFloor), "All floor: " + string(settings.FloorNumber)];

with (o_door_parent)
    scr_collision_clear(o_controller.newgrid, gridX, gridY);

if (instance_exists(o_secret_door))
{
    with (o_secret_door)
    {
        switch (image_index)
        {
            case 0:
                secretType = "SecretNorthExit";
                break;
            
            case 1:
                secretType = "SecretSouthExit";
                scr_collision_clear(o_controller.newgrid, grid_x, grid_y);
                scr_collision_clear(o_controller.newgrid, grid_x, grid_y - 1);
                break;
            
            case 2:
                secretType = "SecretEastExit";
                scr_collision_clear(o_controller.newgrid, grid_x, grid_y);
                scr_collision_clear(o_controller.newgrid, grid_x + 1, grid_y);
                break;
            
            case 3:
                secretType = "SecretEastExit";
                scr_collision_clear(o_controller.newgrid, grid_x, grid_y);
                scr_collision_clear(o_controller.newgrid, grid_x - 1, grid_y);
                break;
        }
    }
}

var _br = "\n";
var _roomArray = scr_list_copy_to_array(floorRoomsList);
logArray = ["===============Statistic=================" + _br];
array_push(logArray, "Date: " + string(current_day) + "/" + string(current_month) + "/" + string(current_year) + " (" + string(current_hour) + ":" + string(current_minute) + ")" + _br);
array_push(logArray, settings.DungeonType + " (x:" + string(global.playerGridX) + " y:" + string(global.playerGridY) + ") | seed: " + string(settings.Seed) + _br);
array_push(logArray, "Modification: " + ((settings.Modification != "N/A") ? settings.Modification : "N/A") + " | floor: " + string(settings.CurrentFloor) + _br);
array_push(logArray, _br);
var size = ds_map_size(staticMap);
var key = ds_map_find_first(staticMap);

for (var i = 0; i < size; i++)
{
    var have = ds_map_find_value(staticMap, key);
    var need = 0;
    
    switch (key)
    {
        case "Entrance":
            need = roomsNumberReadOnly.entranceRoom;
            break;
        
        case "Boss":
            need = roomsNumberReadOnly.bossRoom;
            break;
        
        case "Descent":
            need = roomsNumberReadOnly.descentRoom;
            break;
        
        case "Ascent":
            need = roomsNumberReadOnly.ascentRoom;
            break;
        
        case "Hub":
            need = roomsNumberReadOnly.hubRoom;
            break;
        
        case "SmallHub":
            need = roomsNumberReadOnly.smallHubRoom;
            break;
        
        case "SmallRoom":
        case "StoreRoom":
            need = roomsNumberReadOnly.smallRoom;
            break;
        
        case "UtilityRoom":
            need = roomsNumberReadOnly.utilityRoom;
            break;
        
        case "Loop":
            need = roomsNumberReadOnly.loopRoom;
            break;
        
        case "KitchenRoom":
            need = roomsNumberReadOnly.kitchenRoom;
            break;
        
        case "LibraryRoom":
            need = roomsNumberReadOnly.libraryRoom;
            break;
        
        case "AlchemyRoom":
            need = roomsNumberReadOnly.alchemyRoom;
            break;
        
        case "Secret":
            need = roomsNumberReadOnly.secretRoom;
            break;
        
        case "Kennel":
            need = roomsNumberReadOnly.kennelRoom;
            break;
        
        case "Armory":
            need = roomsNumberReadOnly.armoryRoom;
            break;
        
        case "catacombs_Relic_v1":
        case "catacombs_Relic_v2":
        case "catacombs_Relic_v3":
            need = roomsNumberReadOnly.questRoom;
            break;
        
        case "crypt_Lever":
        case "bastion_Lever":
        case "catacombs_Lever":
            need = 1;
            break;
    }
    
    var warning = "OK: ";
    
    if (have != need)
        warning = "FAIL: ";
    
    array_push(logArray, warning + key + ": " + string(have) + "/" + string(need) + _br);
    key = ds_map_find_next(staticMap, key);
}

array_push(logArray, _br);

with (o_broken_stuff)
    scr_mp_clear_tiles(id);

with (o_tomb)
    scr_mp_clear_tiles(id);

with (c_broken)
    scr_mp_clear_tiles(id);

var _checkRoomWithoutCollision = scr_dungeonCheckRoomsPassability(_roomArray);

with (o_broken_stuff)
    event_user(10);

with (o_tomb)
    event_user(10);

with (c_broken)
    event_user(10);

var _checkRoomWithCollision = scr_dungeonCheckRoomsPassability(_roomArray);
var _size = array_length(_roomArray);

for (var i = 0; i < _size; i++)
{
    var _room = _roomArray[i];
    array_push(logArray, _checkRoomWithoutCollision[0][i] + ":" + _checkRoomWithCollision[0][i] + " > " + _room.Name + " (x:" + string(_room.X) + " y:" + string(_room.Y) + ") " + _br);
}

generationTime = -((o_dungeon_observer.startTime - get_timer()) / 10000) / 60;

var _vaildTxt = function(arg0)
{
    return arg0 ? "OK" : "FAIL";
};

var _exitEnter = scr_dungeonGetEnterExit(settings);
var _enter = _exitEnter[0];
var _exit = _exitEnter[1];
var hasExit = scrIsPossiblePath(_enter.x, _enter.y, _exit.x, _exit.y);
var _result = hasExit && (_checkRoomWithCollision[1] || _checkRoomWithoutCollision[1]);
array_push(logArray, _br);
array_push(logArray, "Main Path: " + _vaildTxt(hasExit) + _br);
array_push(logArray, "Pass without broken staff collision: " + _vaildTxt(_checkRoomWithoutCollision[1]) + _br);
array_push(logArray, "Pass with broken staff collision: " + _vaildTxt(_checkRoomWithCollision[1]) + _br);
array_push(logArray, "Result: " + _vaildTxt(_result) + _br);
array_push(logArray, "=========================================" + _br);

if (collectionOfStatisticsMode)
{
    RestartStatistic(generationTime);
    exit;
}
else
{
    canManualRestart = true;
}

var _maxWidthArrayString = function(arg0)
{
    var _size = array_length(arg0);
    var _maxStringLenght = string_width(arg0[0]);
    
    for (var i = 0; i < _size; i++)
    {
        var _strLeng = string_width(arg0[i]);
        _maxStringLenght = (_strLeng > _maxStringLenght) ? _strLeng : _maxStringLenght;
    }
    
    return _maxStringLenght;
};

if (global.isStressTest)
{
    gc_collect();
    
    if (!_result)
    {
        _size = array_length(logArray);
        var _logTxt = "";
        
        for (var i = 0; i < _size; i++)
            _logTxt += logArray[i];
    }
}
