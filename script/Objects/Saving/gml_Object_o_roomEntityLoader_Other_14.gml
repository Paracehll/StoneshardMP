event_inherited();
var _staticExcludedTagsArray = [];
var _dynamicExcludedTagsArray = [];

if (scr_locationRoomPresetFlagGet(locationTag, roomTag, presetTag, 2))
{
    array_push(_staticExcludedTagsArray, "room");
    array_push(_dynamicExcludedTagsArray, "room");
    scr_locationRoomPresetFlagUnset(locationTag, roomTag, presetTag, 2);
}

var _idNameDeleteList = scr_globaltile_get("idNameDeleteList", global.locationX, global.locationY, -1);

if (_idNameDeleteList != -1)
{
    with (o_NPC)
    {
        if (isStaticSave && ds_list_find_index(_idNameDeleteList, id_name) != -1)
            instance_destroy_enemy_not_execute();
    }
}

if (array_length(_staticExcludedTagsArray) == 0)
{
    var _staticNpcRoomTagList = ds_map_find_value_ext(entityStaticDataMap, "room", -1);
    
    if (_staticNpcRoomTagList != -1)
    {
        var _staticNpcRoomTagListSize = ds_list_size(_staticNpcRoomTagList);
        
        for (var _i = 0; _i < _staticNpcRoomTagListSize; _i++)
        {
            var _staticNpcDataMap = ds_list_find_value(_staticNpcRoomTagList, _i);
            var _objectName = ds_map_find_value_ext(_staticNpcDataMap, "object_name", "N/A");
            var _objectIndex = __asset_get_index(_objectName);
            var _dataMap = ds_map_find_value_ext(_staticNpcDataMap, "dataMap", -1);
            
            if (_objectIndex == -1 || _dataMap == -1)
                continue;
            
            var _idName = ds_map_find_value_ext(_dataMap, "id_name", "N/A");
            
            with (o_NPC)
            {
                if (object_index == _objectIndex && id_name == _idName)
                    scr_locationRoomEntityNpcSaveDataSet(id, _staticNpcDataMap);
            }
        }
    }
}

scr_locationRoomEntityDynamicLoad("npcMap", entityDynamicDataMap, presetTag, _dynamicExcludedTagsArray);
