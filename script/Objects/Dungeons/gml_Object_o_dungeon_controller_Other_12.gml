if (isCustomLoad)
{
    event_user(14);
}
else
{
    var _saveGraph = scr_dungeonGetSaveGraph();
    var _floormap = ds_map_find_value(_saveGraph, "Floor" + string(settings.CurrentFloor));
    
    if (__is_undefined(_floormap) || ds_map_size(_floormap) == 0)
        event_user(15);
    else
        scr_dungeonLoadGraph(_saveGraph);
}

if (isRestart)
{
    o_dungeon_observer.numberOfBadRestart++;
    exit;
}

var _size = ds_map_size(floorGraph);
var _key = ds_map_find_first(floorGraph);
var _roomArray = array_create(0);

for (var i = 0; i < _size; i++)
{
    array_push(_roomArray, [ds_map_find_value(ds_map_find_value(floorGraph, _key), "id"), ds_map_find_value(ds_map_find_value(floorGraph, _key), "struct")]);
    _key = ds_map_find_next(floorGraph, _key);
}

array_sort(_roomArray, function(arg0, arg1)
{
    return arg0[0] - arg1[0];
});
var _roomArraySize = array_length(_roomArray);
__dsDebuggerListClear(floorRoomsList);

for (var i = 0; i < _roomArraySize; i++)
    ds_list_add(floorRoomsList, _roomArray[i][1]);

scr_dungeonFloorSeedSet();
scr_dungeonCanvasResize();
scr_dungeonConnectAllRoomInGraph();
scr_dungeonFloorSeedSet();
scr_dungeonSpawnDebris(settings);
var _roomsSize = ds_list_size(floorRoomsList);

for (var i = 0; i < _roomsSize; i++)
{
    var _room = ds_list_find_value(floorRoomsList, i);
    var _roomX = _room.X;
    var _roomY = _room.Y;
    scr_dungeonRoomDraw(_room);
}

with (o_hut_wall)
    event_perform(ev_alarm, 0);

with (o_free_place)
    event_user(0);

alarm[0] = 1;
var _assets = tag_get_asset_ids("hasCollision", 0);
var _assetsSize = array_length(_assets);

for (var i = 0; i < _assetsSize; i++)
{
    if (object_is_ancestor(o_door_parent, _assets[i]))
        continue;
    
    with (_assets[i])
        event_user(10);
}

with (o_objectDestroyer)
    event_user(1);

var _sprite = object_get_index(scr_dungeonGetWallsPreset("sprite"));
var roomWidth = room_width div 26;
var roomHeight = room_height div 26;
var _list = __dsDebuggerListCreate();
var _fogDepth = -room_height;
var _collisionGrid = o_controller.newgrid;
_fogDepth = (_fogDepth <= -10025) ? -10024 : _fogDepth;

for (var _x = 0; _x < roomWidth; _x++)
{
    for (var _y = 0; _y < roomHeight; _y++)
    {
        var _tile = scr_dungeonGetTile(_x, _y);
        var _globalX = _x * 26;
        var _globalY = _y * 26;
        
        if (astar_get_cell(_collisionGrid, _x, _y) == 0)
        {
            if (_tile.Type == "Null")
            {
                scr_collision_add(_collisionGrid, _x, _y);
                wallgrid_add(_x, _y, 5);
                tile_add(_sprite, 0, 0, 26, 26, _globalX, _globalY, _fogDepth);
            }
        }
        
        if (settings.DungeonType != "Cave")
        {
            if (ds_grid_get(blackWall, _x, _y) == 1 && astar_get_cell(_collisionGrid, _x, _y) != 0 && !__is_undefined(_tile) && _tile.Type == "Collision")
            {
                __dsDebuggerListClear(_list);
                var _num = collision_rectangle_list(_globalX + 1, _globalY + 1, (_globalX + 26) - 1, (_globalY + 26) - 1, o_barrier, false, true, _list, false);
                _num += collision_rectangle_list(_globalX + 1, _globalY + 1, (_globalX + 26) - 1, (_globalY + 26) - 1, c_wall_bottom, false, true, _list, false);
                var _obj = __asset_get_index(scr_dungeonGetWallsPreset("wall"));
                
                if (_num == 0)
                {
                    instance_create_depth(_globalX, _globalY, 0, _obj, 
                    {
                        image_index: 0
                    });
                }
            }
        }
    }
}

_list = __dsDebuggerListDestroy(_list);

if (!isRestart && !isCustomLoad && !scr_locationRoomHasSaveData(scr_locationGenerateTag(), scr_locationRoomGenerateTag()))
{
    var _roomsNamesMap = scr_dungeonGetRoomsDropCurrentMap();
    var _roomsNamesMapSize = ds_map_size(_roomsNamesMap);
    var _sizeRoomsList = ds_list_size(floorRoomsList);
    
    for (var i = 0; i < _sizeRoomsList; i++)
    {
        var _room = ds_list_find_value(floorRoomsList, i);
        var _roleKey = _room.Type;
        var _roomNameKey = _room.Name;
        
        if (!ds_map_exists(_roomsNamesMap, _roleKey))
        {
            var _roomsCounterMap = __dsDebuggerMapCreate();
            ds_map_set(_roomsCounterMap, _roomNameKey, 1);
            ds_map_add_map(_roomsNamesMap, _roleKey, _roomsCounterMap);
        }
        else
        {
            var _roomsCounterMap = ds_map_find_value(_roomsNamesMap, _roleKey);
            
            if (!ds_map_exists(_roomsCounterMap, _roomNameKey))
                ds_map_set(_roomsCounterMap, _roomNameKey, 1);
            else
                ds_map_set(_roomsCounterMap, _roomNameKey, ds_map_find_value(_roomsCounterMap, _roomNameKey) + 1);
        }
    }
}

if (isRestart)
{
    o_dungeon_observer.numberOfBadRestart++;
    exit;
}

with (o_door_parent)
    event_user(10);

with (o_secret_door)
    event_user(10);

var _playerX = 39;
var _playerY = 13;

with (o_position_starter)
{
    if (position_tag == global.position_tag || position_tag == "dungeonEnter")
    {
        _playerX = x;
        _playerY = y;
    }
}

var _playerXGrid = _playerX div 26;
var _playerYGrid = _playerY div 26;
var _isCollisionRight = astar_get_cell(_collisionGrid, _playerXGrid + 1, _playerYGrid) != 0;
var _viewDirection = _isCollisionRight ? 1 : -1;

with (instance_create_depth(_playerX, _playerY, 0, o_abstract_player))
    scr_atr_set_simple("image_xscale", _viewDirection);

scr_dungeonFloorSeedSet();
event_user(7);
randomize();
