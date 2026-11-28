for (var _x = 0; _x < ds_grid_width(global.terrainGrid); _x++)
{
    for (var _y = 0; _y < ds_grid_height(global.terrainGrid); _y++)
    {
        var glTile = ds_grid_get(global.terrainGrid, _x, _y);
        var list = ds_map_find_value(glTile, "SpriteLayers");
        
        if (!__is_undefined(list))
            scr_spriteList_sort(list[UnknownEnum.Value_7], 0, ds_list_size(list[UnknownEnum.Value_7]) - 1);
    }
}

var _dungeonsArray = scr_glmap_getLocationByType("Dungeon");
var _dungeonsArraySize = array_length(_dungeonsArray);

for (var _i = 0; _i < _dungeonsArraySize; _i++)
{
    var _dungeonData = _dungeonsArray[_i];
    var _dungeonX = _dungeonData.x;
    var _dungeonY = _dungeonData.y;
    var _dungeonKey = scr_globaltile_get("Location", _dungeonX, _dungeonY);
    var _dungeonName = ds_map_find_value_ext(global.location_titles, _dungeonKey, _dungeonKey);
    scr_globaltile_dungeon_set("dungeon_key", _dungeonKey, _dungeonX, _dungeonY);
    scr_globaltile_dungeon_set("dungeon_name", _dungeonName, _dungeonX, _dungeonY);
    __show_debug_message("[" + string(_dungeonX) + ", " + string(_dungeonY) + "]: " + "key: " + string(_dungeonKey) + " | " + "data: " + string(_dungeonData) + " | " + "old: " + string(scr_dungeon_generate_name(_dungeonData.subtype, _dungeonX, _dungeonY)) + " | " + "new: " + string(_dungeonName));
}

var _randomVerify = true;

if (global.is_load_game)
{
    _randomVerify = scr_glmap_randomSequenceVerify();
}
else
{
    scr_glmap_randomSequenceInit();
    event_user(8);
}

visible = true;
var showTime = (current_time - countTime) / 1000;
countTime = current_time;

if (global.globalmaptest > 0)
{
    with (roomChangerOverlay)
        roomStartEvent = true;
    
    if (_randomVerify)
    {
        with (scr_smoothRoomChange(-4, global.is_load_game ? [2] : [1], -1, false))
            overlay = other.roomChangerOverlay;
        
        event_user(9);
        __show_debug_message("Передаем карту в глобалку:" + string(showTime));
    }
    else
    {
        with (scr_smoothRoomChange(-4, [9], -1, false))
            overlay = other.roomChangerOverlay;
        
        __show_debug_message("Неверная сиквенция рандомов:" + string(showTime));
    }
}

enum UnknownEnum
{
    Value_7 = 7
}
