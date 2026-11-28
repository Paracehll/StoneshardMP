image_speed = 0;
var _direct = "";
offsetX = [3, -1];
offsetY = [1, 1];

if (image_index == 0)
{
    var _floorGraph = (instance_exists(o_dungeon_controller) && !o_dungeon_controller.isCustomLoad) ? o_dungeon_controller.floorGraph : undefined;
    
    if (!__is_undefined(_floorGraph))
    {
        var _room = scr_dungeonGetNodeByName(o_dungeon_controller.floorGraph, "Descent");
        var _closeConnects = scr_dungeonGetNotFreeConnector(_room);
        var _size = array_length(_closeConnects);
        
        for (var i = 0; i < _size; i++)
        {
            var connect = _closeConnects[i];
            var connectRoomRole = ds_map_find_value(ds_map_find_value(o_dungeon_controller.floorGraph, ds_map_find_value(_room, connect)), "role");
            
            if (connectRoomRole == "Hub" || connectRoomRole == "SmallHub")
                _direct = connect;
        }
    }
}

if (image_index == 1)
    _direct = "west";

if (image_index == 2)
    _direct = "east";

switch (_direct)
{
    case "west":
        exit_direction = UnknownEnum.Value_0;
        break;
    
    case "east":
        exit_direction = UnknownEnum.Value_1;
        break;
    
    default:
        exit_direction = irandom(UnknownEnum.Value_1);
        break;
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
