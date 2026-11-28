global.biomeTimer = 0;
global.biomeRemoveTimer = 0;
scr_caravanAppearancesVerify();
scr_caravanLoaderBiomeCollect();
scr_caravanLoaderBiomeRemove("CaravanBase");
scr_locationRoomEntityInitDataSet("static", "Base", "caravan");
room_pack_include_layer("CaravanBase");
room_pack_include_layer("CaravanBase" + biomeKey + scr_caravanAppearanceGetName("base"));
room_pack_include_layer("Grassdecals" + biomeKey);
room_pack_include_layer("Dirt");
room_pack_load_map(caravanMap, caravanX, caravanY);
scr_locationRoomEntityInitDataResetPrevious();
var _campfire = "";

if (scr_caravanUpgradeIsOpen("Firepit"))
    _campfire += "Firepit";

if (scr_caravanUpgradeIsOpen("Pot"))
    _campfire += "Pot";

if (scr_caravanUpgradeIsOpen("Spices"))
    _campfire += "Spices";

if (_campfire != "")
{
    scr_caravanLoaderBiomeRemove("Campfires");
    scr_locationRoomEntityInitDataSet("static", "Campfires", "caravan");
    room_pack_include_layer("Campfires");
    room_pack_include_layer(_campfire + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _firepitDataMap = scr_caravanRoomEntitySaveDataGet("Firepit");
    var _potDataMap = scr_caravanRoomEntitySaveDataGet("Pot");
    
    if (_firepitDataMap != -1 || _potDataMap != -1)
    {
        var _containersInstancesArray = scr_locationRoomEntityContainersInstanceGet("static", "Campfires", "caravan");
        var _containersInstancesArrayLength = array_length(_containersInstancesArray);
        
        for (var _i = 0; _i < _containersInstancesArrayLength; _i++)
        {
            with (_containersInstancesArray[_i])
            {
                if (instance_is(id, 6100))
                {
                    if (_firepitDataMap != -1)
                        scr_locationRoomEntityContainersSaveDataSet(id, _firepitDataMap);
                }
                else if (instance_is(id, 5811))
                {
                    if (_firepitDataMap != -1)
                    {
                        var _firepitLootList = ds_map_find_value_ext(_firepitDataMap, "loot_list", -1);
                        
                        if (_firepitLootList != -1)
                        {
                            loot_list = __dsDebuggerListDestroy(loot_list);
                            loot_list = ds_list_clone(_firepitLootList);
                            scr_loot_drop_saved(true);
                            loot_list = __dsDebuggerListDestroy(loot_list);
                            loot_list = __dsDebuggerListCreate();
                        }
                    }
                    
                    if (_potDataMap != -1)
                        scr_locationRoomEntityContainersSaveDataSet(id, _potDataMap);
                }
                else
                {
                }
            }
        }
    }
}

var _workshop = "";

if (scr_caravanUpgradeIsOpen("Alchemy"))
    _workshop += "Alchemy";

if (scr_caravanUpgradeIsOpen("Workbench"))
    _workshop += "Workbench";

if (_workshop != "")
{
    scr_caravanLoaderBiomeRemove("Workshops");
    scr_locationRoomEntityInitDataSet("static", "Workshops", "caravan");
    room_pack_include_layer("Workshops");
    room_pack_include_layer(_workshop + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _containersInstancesArray = scr_locationRoomEntityContainersInstanceGet("static", "Workshops", "caravan");
    var _containersInstancesArrayLength = array_length(_containersInstancesArray);
    var _workbenchDataMap = scr_caravanRoomEntitySaveDataGet("Workbench");
    var _alchemyDataMap = scr_caravanRoomEntitySaveDataGet("Alchemy");
    
    for (var _i = 0; _i < _containersInstancesArrayLength; _i++)
    {
        with (_containersInstancesArray[_i])
        {
            if (object_index == o_CraftingTable_hl)
            {
                if (_workbenchDataMap != -1)
                    scr_locationRoomEntityContainersSaveDataSet(id, _workbenchDataMap);
            }
            else if (object_index == o_AlchemyTable_hl)
            {
                if (_alchemyDataMap != -1)
                    scr_locationRoomEntityContainersSaveDataSet(id, _alchemyDataMap);
            }
            else
            {
            }
        }
    }
}

var _tent = "";

if (scr_caravanUpgradeIsOpen("Tent3"))
    _tent = "Tent3";
else if (scr_caravanUpgradeIsOpen("Tent2"))
    _tent = "Tent2";
else if (scr_caravanUpgradeIsOpen("Tent1"))
    _tent = "Tent1";

if (_tent != "")
{
    scr_caravanLoaderBiomeRemove("Tents");
    scr_locationRoomEntityInitDataSet("static", "Tents", "caravan");
    room_pack_include_layer("Tents");
    room_pack_include_layer(_tent + biomeKey + scr_caravanAppearanceGetName("tent"));
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
}

var _shrine = "";

if (scr_caravanUpgradeIsOpen("ShrineHuman"))
    _shrine = "ShrineHuman";
else if (scr_caravanUpgradeIsOpen("ShrineDwarf"))
    _shrine = "ShrineDwarf";
else if (scr_caravanUpgradeIsOpen("ShrineElf"))
    _shrine = "ShrineElf";

if (_shrine != "")
{
    scr_caravanLoaderBiomeRemove("Shrines");
    scr_locationRoomEntityInitDataSet("static", "Shrines", "caravan");
    room_pack_include_layer("Shrines");
    
    if (_tent == "Tent1" || _tent == "Tent2")
        room_pack_include_layer("Tent1Tent2" + _shrine + biomeKey);
    else
        room_pack_include_layer("Tent3" + _shrine + biomeKey);
    
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _shrinesDataMap = scr_caravanRoomEntitySaveDataGet("Shrines");
    
    if (_shrinesDataMap != -1)
    {
        var _shrinesInstancesArray = scr_locationRoomEntityStuffInstanceGet("N/A", "Shrines", "caravan");
        var _shrinesInstancesArrayLength = array_length(_shrinesInstancesArray);
        
        for (var _i = 0; _i < _shrinesInstancesArrayLength; _i++)
        {
            with (_shrinesInstancesArray[_i])
            {
                if (object_is(object_index, 8535))
                {
                    is_execute = ds_map_find_value_ext(_shrinesDataMap, "is_execute", is_execute);
                    timestamp = ds_map_find_value_ext(_shrinesDataMap, "timestamp", timestamp);
                }
            }
        }
    }
}

if (scr_caravanUpgradeIsOpen("Incense"))
{
    scr_caravanLoaderBiomeRemove("Incenses");
    scr_locationRoomEntityInitDataSet("static", "Incenses", "caravan");
    room_pack_include_layer("Incenses");
    room_pack_include_layer(_tent + "Incense" + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
}

if (scr_caravanUpgradeIsOpen("Herbs"))
{
    scr_caravanLoaderBiomeRemove("Herbs");
    scr_locationRoomEntityInitDataSet("static", "Herbs", "caravan");
    room_pack_include_layer("Herbs");
    room_pack_include_layer(_tent + "Herbs" + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
}

var _wheels = "";

if (scr_caravanUpgradeIsOpen("Wheels3"))
    _wheels = "Wheels3";
else if (scr_caravanUpgradeIsOpen("Wheels2"))
    _wheels = "Wheels2";
else if (scr_caravanUpgradeIsOpen("Wheels1"))
    _wheels = "Wheels1";

if (_wheels != "")
{
    scr_caravanLoaderBiomeRemove("Wheels");
    scr_locationRoomEntityInitDataSet("static", "Wheels", "caravan");
    room_pack_include_layer("Wheels");
    room_pack_include_layer(_wheels + scr_caravanAppearanceGetName("cart"));
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
}

var _chest = "";

if (scr_caravanUpgradeIsOpen("Chest4"))
    _chest = "Chest4";
else if (scr_caravanUpgradeIsOpen("Chest3"))
    _chest = "Chest3";
else if (scr_caravanUpgradeIsOpen("Chest2"))
    _chest = "Chest2";
else if (scr_caravanUpgradeIsOpen("Chest1"))
    _chest = "Chest1";

if (_chest != "")
{
    scr_caravanLoaderBiomeRemove("Chests");
    scr_locationRoomEntityInitDataSet("static", "Chests", "caravan");
    room_pack_include_layer("Chests");
    room_pack_include_layer(_chest);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
}

var _horses = "";

if (scr_caravanUpgradeIsOpen("Horses3"))
    _horses = "Horses3";
else if (scr_caravanUpgradeIsOpen("Horses2"))
    _horses = "Horses2";
else if (scr_caravanUpgradeIsOpen("Horses1"))
    _horses = "Horses1";

if (_horses != "")
{
    scr_caravanLoaderBiomeRemove("Horses");
    scr_locationRoomEntityInitDataSet("static", _horses, "caravan");
    room_pack_include_layer("Horses");
    room_pack_include_layer(_horses + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _horsesInstancesArray = scr_locationRoomEntityNpcInstanceGet("static", _horses, "caravan");
    var _horsesInstancesArrayLength = array_length(_horsesInstancesArray);
    var _horsesDataMap = scr_caravanRoomEntitySaveDataGet(_horses);
    
    for (var _i = 0; _i < _horsesInstancesArrayLength; _i++)
    {
        with (_horsesInstancesArray[_i])
        {
            id_name = object_get_name(object_index) + "_" + string(x - other.caravanX) + "_" + string(y - other.caravanY);
            var _horseDataMap = (_horsesDataMap == -1) ? -1 : ds_map_find_value_ext(_horsesDataMap, id_name, -1);
            
            if (_horseDataMap != -1)
            {
                var _horseLoadMap = ds_map_find_value(_horseDataMap, "dataMap");
                var _horseX = ds_map_find_value(_horseDataMap, "x") + other.caravanOffsetDeltaX;
                var _horseY = ds_map_find_value(_horseDataMap, "y") + other.caravanOffsetDeltaY;
                ds_map_set(_horseDataMap, "x", _horseX);
                ds_map_set(_horseDataMap, "y", _horseY);
                ds_map_set(_horseLoadMap, "draw_x", _horseX);
                ds_map_set(_horseLoadMap, "draw_y", _horseY);
                ds_map_set(_horseLoadMap, "grid_x", _horseX div 26);
                ds_map_set(_horseLoadMap, "grid_y", _horseY div 26);
                scr_locationRoomEntityNpcSaveDataSet(id, _horseDataMap);
            }
        }
    }
}

if (scr_caravanUpgradeIsOpen("Coop"))
{
    scr_caravanLoaderBiomeRemove("Coops");
    scr_locationRoomEntityInitDataSet("static", "Coops", "caravan");
    room_pack_include_layer("Coops");
    room_pack_include_layer("Coop" + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _coopDataMap = scr_caravanRoomEntitySaveDataGet("Coop");
    var _chickensDataMap = -1;
    var _containerDataMap = -1;
    var _chickensExistList = __dsDebuggerListCreate();
    
    if (_coopDataMap != -1)
    {
        _chickensDataMap = ds_map_find_value_ext(_coopDataMap, "chickensDataMap", -1);
        _containerDataMap = ds_map_find_value_ext(_coopDataMap, "containerDataMap", -1);
    }
    
    if (_chickensDataMap != -1)
    {
        var _chickensKeysArray = ds_map_keys_to_array(_chickensDataMap);
        var _chickensKeysArrayLength = array_length(_chickensKeysArray);
        
        for (var _i = 0; _i < _chickensKeysArrayLength; _i++)
        {
            var _chickenKey = _chickensKeysArray[_i];
            var _chickenDataMap = ds_map_find_value(_chickensDataMap, _chickenKey);
            var _chickenLoadMap = ds_map_find_value(_chickenDataMap, "dataMap");
            var _chickenX = ds_map_find_value(_chickenDataMap, "x") + caravanOffsetDeltaX;
            var _chickenY = ds_map_find_value(_chickenDataMap, "y") + caravanOffsetDeltaY;
            ds_map_set(_chickenDataMap, "x", _chickenX);
            ds_map_set(_chickenDataMap, "y", _chickenY);
            ds_map_set(_chickenLoadMap, "draw_x", _chickenX);
            ds_map_set(_chickenLoadMap, "draw_y", _chickenY);
            ds_map_set(_chickenLoadMap, "grid_x", _chickenX div 26);
            ds_map_set(_chickenLoadMap, "grid_y", _chickenY div 26);
            var _chickenID = scr_locationRoomEntityNpcInstanceCreate(_chickenDataMap);
            
            with (_chickenID)
            {
                scr_locationRoomEntityNpcSaveDataSet(id, _chickenDataMap);
                scr_locationRoomEntityGenerateType(id, "dynamic");
                scr_locationRoomEntityGenerateTag(id, _chickenKey);
                scr_locationRoomEntityGeneratePresetTag(id, "Coop_Chickens");
            }
            
            ds_list_add(_chickensExistList, _chickenKey);
        }
    }
    
    var _chickenTimestampsList = ds_map_find_value_ext(global.caravanDataMap, "chickenTimestampsList", -1);
    var _chickenReviveCount = -1;
    
    if (_chickensDataMap == -1)
    {
        _chickenReviveCount = 2;
    }
    else
    {
        var _chickenTimestampsListSize = ds_list_size(_chickenTimestampsList);
        var _i = 0;
        _chickenReviveCount = 0;
        
        repeat (_chickenTimestampsListSize)
        {
            var _chickenTimestamp = ds_list_find_value(_chickenTimestampsList, _i);
            
            if (scr_timeGetPassed(_chickenTimestamp, 3) >= 7)
            {
                ds_list_delete(_chickenTimestampsList, _i);
                _chickenReviveCount++;
            }
            else
            {
                _i++;
            }
        }
    }
    
    if (_chickenReviveCount > 0)
    {
        var _chickenSpawnersList = __dsDebuggerListCreate();
        scr_locationRoomEntityInitDataSet("dynamic", "Coops", "Coop_Chickens");
        room_pack_include_layer("Coops");
        room_pack_include_layer("Coop_Chickens");
        room_pack_store_instances(_chickenSpawnersList);
        room_pack_load_map(caravanMap, caravanX, caravanY);
        scr_locationRoomEntityInitDataResetPrevious();
        var _chickenSpawnersListSize = ds_list_size(_chickenSpawnersList);
        var _i = 0;
        
        repeat (_chickenSpawnersListSize)
        {
            var _chickenSpawnerID = ds_list_find_value(_chickenSpawnersList, _i);
            var _chickenSpawnerTag = "N/A";
            
            with (_chickenSpawnerID)
            {
                type = "dynamic";
                tag = string(x - other.caravanX) + "_" + string(y - other.caravanY);
                presetTag = "Coop_Chickens";
                _chickenSpawnerTag = tag;
            }
            
            if (ds_list_find_index(_chickensExistList, _chickenSpawnerTag) != -1)
            {
                instance_destroy(_chickenSpawnerID);
                ds_list_delete(_chickenSpawnersList, _i);
            }
            else
            {
                _i++;
            }
        }
        
        _chickenSpawnersListSize = ds_list_size(_chickenSpawnersList);
        
        if (_chickenSpawnersListSize > 0)
        {
            ds_list_shuffle(_chickenSpawnersList);
            
            repeat (_chickenReviveCount)
            {
                var _chickenSpawnerIndex = irandom_range(0, _chickenSpawnersListSize - 1);
                
                with (ds_list_find_value(_chickenSpawnersList, _chickenSpawnerIndex))
                {
                    event_user(0);
                    instance_destroy();
                }
                
                ds_list_delete(_chickenSpawnersList, _chickenSpawnerIndex);
                _chickenSpawnersListSize = ds_list_size(_chickenSpawnersList);
                
                if (_chickenSpawnersListSize == 0)
                    break;
            }
        }
        
        for (_i = 0; _i < _chickenSpawnersListSize; _i++)
            instance_destroy(ds_list_find_value(_chickenSpawnersList, _i));
        
        _chickenSpawnersList = __dsDebuggerListDestroy(_chickenSpawnersList);
    }
    
    var _coopTimestamp = ds_map_find_value_ext(global.caravanDataMap, "coopTimestamp", 0);
    var _coopDaysPassed = -1;
    var _coopChickensCount = -1;
    
    if (_coopTimestamp == 0)
    {
        _coopDaysPassed = 0;
        _coopChickensCount = 0;
        ds_map_set(global.caravanDataMap, "coopTimestamp", scr_timeGetTimestamp());
    }
    else
    {
        _coopDaysPassed = scr_timeGetPassed(_coopTimestamp, 3);
        _coopChickensCount = ds_list_size(_chickensExistList);
        ds_map_set(global.caravanDataMap, "coopTimestamp", scr_timeGetTimestampRewind(_coopTimestamp, _coopDaysPassed, 3));
    }
    
    _chickensExistList = __dsDebuggerListDestroy(_chickensExistList);
    
    if (_containerDataMap != -1)
    {
        var _containersInstancesArray = scr_locationRoomEntityContainersInstanceGet("static", "Coops", "caravan");
        var _containersInstancesArrayLength = array_length(_containersInstancesArray);
        
        for (var _i = 0; _i < _containersInstancesArrayLength; _i++)
        {
            with (_containersInstancesArray[_i])
            {
                if (object_index == o_carvancoop)
                {
                    scr_locationRoomEntityContainersSaveDataSet(id, _containerDataMap);
                    
                    if (_coopDaysPassed > 0 && _coopChickensCount > 0)
                    {
                        var _coopEggsCountMax = _coopDaysPassed * _coopChickensCount;
                        
                        repeat (_coopEggsCountMax)
                            _coopEggsCountMax += irandom_range(0, 1);
                        
                        repeat (_coopEggsCountMax)
                        {
                            if (ds_list_size(loot_list) >= 9)
                                break;
                            
                            scr_container_add_new_item(1667, -4, -4, loot_list);
                        }
                    }
                }
            }
        }
    }
}

if (scr_caravanUpgradeIsOpen("Foraging"))
{
    scr_caravanLoaderBiomeRemove("Foragings");
    scr_locationRoomEntityInitDataSet("static", "Foragings", "caravan");
    room_pack_include_layer("Foragings");
    room_pack_include_layer("Foraging" + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _lootMarkersList = __dsDebuggerListCreate();
    scr_locationRoomEntityInitDataSet("dynamic", "Foragings", "caravan");
    room_pack_include_layer("Foragings");
    room_pack_include_layer("Foraging_LootMarkers");
    room_pack_store_instances(_lootMarkersList);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _lootMarkersListSize = ds_list_size(_lootMarkersList);
    var _foragingDataMap = scr_caravanRoomEntitySaveDataGet("Foraging");
    var _fodderLootMarkerID = -4;
    var _fodderLootID = -4;
    
    for (var _i = 0; _i < _lootMarkersListSize; _i++)
    {
        with (ds_list_find_value(_lootMarkersList, _i))
        {
            if (object_index == o_loot_markerCaravanFodder)
            {
                type = "dynamic";
                tag = "Fodder";
                presetTag = "ForagingLoot";
                _fodderLootMarkerID = id;
            }
        }
        
        if (_fodderLootMarkerID != -4)
        {
            ds_list_delete(_lootMarkersList, _i);
            break;
        }
    }
    
    _lootMarkersListSize = ds_list_size(_lootMarkersList);
    
    if (_foragingDataMap != -1)
    {
        var _i = 0;
        
        repeat (_lootMarkersListSize)
        {
            var _lootMarkerID = ds_list_find_value(_lootMarkersList, _i);
            var _growExists = false;
            
            with (_lootMarkerID)
            {
                type = "dynamic";
                tag = string(x - other.caravanX) + "_" + string(y - other.caravanY);
                presetTag = "ForagingLoot";
                _growExists = ds_map_exists(_foragingDataMap, tag);
            }
            
            if (_growExists)
            {
                instance_destroy(_lootMarkerID);
                ds_list_delete(_lootMarkersList, _i);
            }
            else
            {
                _i++;
            }
        }
        
        _lootMarkersListSize = ds_list_size(_lootMarkersList);
        var _foragingKeysArray = ds_map_keys_to_array(_foragingDataMap);
        var _foragingKeysArrayLength = array_length(_foragingKeysArray);
        
        for (_i = 0; _i < _foragingKeysArrayLength; _i++)
        {
            var _foragingKey = _foragingKeysArray[_i];
            var _foragingLootDataMap = ds_map_find_value(_foragingDataMap, _foragingKey);
            ds_map_set(_foragingLootDataMap, "x", ds_map_find_value(_foragingLootDataMap, "x") + caravanOffsetDeltaX);
            ds_map_set(_foragingLootDataMap, "y", ds_map_find_value(_foragingLootDataMap, "y") + caravanOffsetDeltaY);
            var _foragingLootID = scr_locationRoomEntityLootInstanceCreate(_foragingLootDataMap);
            
            with (_foragingLootID)
            {
                scr_locationRoomEntityGenerateType(id, "dynamic");
                scr_locationRoomEntityGenerateTag(id, _foragingKey);
                scr_locationRoomEntityGeneratePresetTag(id, "ForagingLoot");
                scr_locationRoomEntityLootSaveDataSet(id, _foragingLootDataMap);
                
                if (_foragingKey == "Fodder")
                    _fodderLootID = id;
            }
        }
    }
    
    var _foragingTimestamp = ds_map_find_value_ext(global.caravanDataMap, "foragingTimestamp", 0);
    var _foragingDaysPassed = -1;
    
    if (_foragingTimestamp == 0)
    {
        _foragingDaysPassed = 0;
        ds_map_set(global.caravanDataMap, "foragingTimestamp", scr_timeGetTimestamp());
    }
    else
    {
        _foragingDaysPassed = scr_timeGetPassed(_foragingTimestamp, 3);
        ds_map_set(global.caravanDataMap, "foragingTimestamp", scr_timeGetTimestampRewind(_foragingTimestamp, _foragingDaysPassed, 3));
    }
    
    if (_foragingDaysPassed > 0)
    {
        if (_fodderLootID == -4)
        {
            with (_fodderLootMarkerID)
            {
                event_user(0);
                var _entitiesIDsArrayLength = array_length(entitiesIDsArray);
                
                for (var _e = 0; _e < _entitiesIDsArrayLength; _e++)
                {
                    var _entityID = entitiesIDsArray[_e];
                    
                    with (_entityID)
                        stack = min(100, _foragingDaysPassed * 4);
                }
            }
            
            instance_destroy(_fodderLootMarkerID);
            _fodderLootMarkerID = -4;
        }
        else
        {
            with (_fodderLootID)
                stack = min(100, stack + (_foragingDaysPassed * 4));
        }
        
        repeat (_foragingDaysPassed)
        {
            ds_list_shuffle(_lootMarkersList);
            var _lootMarkerExecuted = false;
            
            for (var _i = 0; _i < _lootMarkersListSize; _i++)
            {
                var _lootMarkerID = ds_list_find_value(_lootMarkersList, _i);
                
                with (_lootMarkerID)
                {
                    event_user(0);
                    var _entitiesIDsArrayLength = array_length(entitiesIDsArray);
                    
                    for (var _e = 0; _e < _entitiesIDsArrayLength; _e++)
                    {
                        var _entityID = entitiesIDsArray[_e];
                        
                        if (_entityID != -4)
                        {
                            _lootMarkerExecuted = true;
                            break;
                        }
                    }
                }
                
                if (_lootMarkerExecuted)
                {
                    instance_destroy(_lootMarkerID);
                    ds_list_delete(_lootMarkersList, _i);
                    break;
                }
            }
            
            _lootMarkersListSize = ds_list_size(_lootMarkersList);
            
            if (_lootMarkersListSize == 0)
                break;
        }
    }
    
    for (var _i = 0; _i < _lootMarkersListSize; _i++)
        instance_destroy(ds_list_find_value(_lootMarkersList, _i));
    
    _lootMarkersList = __dsDebuggerListDestroy(_lootMarkersList);
    
    if (_fodderLootMarkerID != -4)
        instance_destroy(_fodderLootMarkerID);
}

if (scr_caravanUpgradeIsOpen("Pigeon"))
{
    scr_caravanLoaderBiomeRemove("Pigeons");
    scr_locationRoomEntityInitDataSet("static", "Pigeons", "caravan");
    room_pack_include_layer("Pigeons");
    room_pack_include_layer("Pigeon" + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _pigeonDataMap = scr_caravanRoomEntitySaveDataGet("Pigeon");
    var _pigeonTimestamp = ds_map_find_value_ext(global.caravanDataMap, "pigeonTimestamp", 0);
    var _pigeonDaysPassed = -1;
    
    if (_pigeonTimestamp == 0)
    {
        _pigeonDaysPassed = 3;
        ds_map_set(global.caravanDataMap, "pigeonTimestamp", scr_timeGetTimestamp());
    }
    else
    {
        _pigeonDaysPassed = scr_timeGetPassed(_pigeonTimestamp, 3);
        
        if (_pigeonDaysPassed >= 3)
            ds_map_set(global.caravanDataMap, "pigeonTimestamp", scr_timeGetTimestamp());
    }
    
    var _containersInstancesArray = scr_locationRoomEntityContainersInstanceGet("static", "Pigeons", "caravan");
    var _containersInstancesArrayLength = array_length(_containersInstancesArray);
    
    for (var _i = 0; _i < _containersInstancesArrayLength; _i++)
    {
        with (_containersInstancesArray[_i])
        {
            if (instance_is(id, 1112))
            {
                if (_pigeonDataMap != -1)
                    scr_locationRoomEntityContainersSaveDataSet(id, _pigeonDataMap);
                
                if (ds_list_size(loot_list) == 0 && _pigeonDaysPassed >= 3)
                    scr_container_add_new_item(2041, -4, -4, loot_list);
            }
        }
    }
}

if (scr_caravanUpgradeIsOpen("Flagpole"))
{
    scr_caravanLoaderBiomeRemove("Flagpoles");
    scr_locationRoomEntityInitDataSet("static", "Flagpoles", "caravan");
    room_pack_include_layer("Flagpoles");
    room_pack_include_layer("Flagpole" + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _flagpoleDataMap = scr_caravanRoomEntitySaveDataGet("Flagpole");
    
    if (_flagpoleDataMap != -1)
    {
        with (o_caravanflag)
        {
            sprite_index = sprite_get_index(ds_map_find_value_ext(_flagpoleDataMap, "sprite_name", "N/A"), sprite_index);
            image_index = ds_map_find_value_ext(_flagpoleDataMap, "image_index", image_index);
            flag_sprite = sprite_index;
            event_user(15);
        }
    }
}

if (scr_caravanUpgradeIsOpen("Dummy"))
{
    scr_caravanLoaderBiomeRemove("Dummies");
    scr_locationRoomEntityInitDataSet("static", "Dummies", "caravan");
    room_pack_include_layer("Dummies");
    room_pack_include_layer("Dummy" + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _dummiesInstancesArray = scr_locationRoomEntityMobsInstanceGet("static", "Dummies", "caravan");
    var _dummiesInstancesArrayLength = array_length(_dummiesInstancesArray);
    var _dummiesDataMap = scr_caravanRoomEntitySaveDataGet("Dummy");
    
    if (_dummiesDataMap == -1)
    {
        for (var _i = 0; _i < _dummiesInstancesArrayLength; _i++)
        {
            with (_dummiesInstancesArray[_i])
                scr_locationRoomEntityGenerateType(id, "dynamic");
        }
    }
    else
    {
        for (var _i = 0; _i < _dummiesInstancesArrayLength; _i++)
            scr_locationRoomEntityMobsInstanceDestroy(_dummiesInstancesArray[_i]);
        
        var _dummiesKeysArray = ds_map_keys_to_array(_dummiesDataMap);
        var _dummiesKeysArrayLength = array_length(_dummiesKeysArray);
        
        for (var _i = 0; _i < _dummiesKeysArrayLength; _i++)
        {
            var _dummyKey = _dummiesKeysArray[_i];
            var _dummyDataMap = ds_map_find_value(_dummiesDataMap, _dummyKey);
            var _dummyLoadMap = ds_map_find_value(_dummyDataMap, "dataMap");
            var _dummyX = ds_map_find_value(_dummyDataMap, "x") + caravanOffsetDeltaX;
            var _dummyY = ds_map_find_value(_dummyDataMap, "y") + caravanOffsetDeltaY;
            ds_map_set(_dummyDataMap, "x", _dummyX);
            ds_map_set(_dummyDataMap, "y", _dummyY);
            ds_map_set(_dummyLoadMap, "draw_x", _dummyX);
            ds_map_set(_dummyLoadMap, "draw_y", _dummyY);
            ds_map_set(_dummyLoadMap, "grid_x", _dummyX div 26);
            ds_map_set(_dummyLoadMap, "grid_y", _dummyY div 26);
            var _dummyInstanceID = scr_locationRoomEntityMobsInstanceCreate(_dummyDataMap);
            
            with (_dummyInstanceID)
            {
                scr_locationRoomEntityMobsSaveDataSet(id, _dummyDataMap);
                scr_locationRoomEntityGenerateType(id, "dynamic");
                scr_locationRoomEntityGenerateTag(id, "Dummies");
                scr_locationRoomEntityGeneratePresetTag(id, "caravan");
            }
        }
    }
}

var _count = 0;

if (scr_caravanUpgradeIsOpen("Network"))
    _count++;

if (scr_caravanUpgradeIsOpen("Rep"))
    _count++;

if (scr_caravanUpgradeIsOpen("Info"))
    _count++;

if (scr_caravanUpgradeIsOpen("Trade"))
    _count++;

_count = min(_count, 3);

if (_count != 0)
{
    scr_caravanLoaderBiomeRemove("Reputation");
    scr_locationRoomEntityInitDataSet("static", "Reputation", "caravan");
    room_pack_include_layer("Reputation");
    room_pack_include_layer("Reputation" + string(_count) + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
}

scr_locationRoomEntityInitDataSet("static", "Verren", "caravan");
room_pack_include_layer("NPC");
room_pack_include_layer("Verren");
room_pack_load_map(caravanMap, caravanX, caravanY);
scr_locationRoomEntityInitDataResetPrevious();
var _npcVerrenDataMap = scr_caravanRoomEntitySaveDataGet("npcVerrenDataMap");

if (_npcVerrenDataMap != -1)
{
    var _npcVerrenLoadMap = ds_map_find_value(_npcVerrenDataMap, "dataMap");
    var _npcVerrenX = ds_map_find_value(_npcVerrenDataMap, "x") + caravanOffsetDeltaX;
    var _npcVerrenY = ds_map_find_value(_npcVerrenDataMap, "y") + caravanOffsetDeltaY;
    
    with (o_verren_brynn)
    {
        ds_map_set(_npcVerrenDataMap, "x", _npcVerrenX);
        ds_map_set(_npcVerrenDataMap, "y", _npcVerrenY);
        ds_map_set(_npcVerrenLoadMap, "draw_x", _npcVerrenX);
        ds_map_set(_npcVerrenLoadMap, "draw_y", _npcVerrenY);
        ds_map_set(_npcVerrenLoadMap, "grid_x", _npcVerrenX div 26);
        ds_map_set(_npcVerrenLoadMap, "grid_y", _npcVerrenY div 26);
        scr_locationRoomEntityNpcSaveDataSet(id, _npcVerrenDataMap);
    }
}

if (scr_caravanFollowerExists("o_npc_leif_caravan"))
{
    scr_locationRoomEntityInitDataSet("static", "Leif", "caravan");
    room_pack_include_layer("NPC");
    room_pack_include_layer("Leif");
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _npcLeifDataMap = scr_caravanRoomEntitySaveDataGet("npcLeifDataMap");
    
    if (_npcLeifDataMap != -1)
    {
        var _npcLeifLoadMap = ds_map_find_value(_npcLeifDataMap, "dataMap");
        var _npcLeifX = ds_map_find_value(_npcLeifDataMap, "x") + caravanOffsetDeltaX;
        var _npcLeifY = ds_map_find_value(_npcLeifDataMap, "y") + caravanOffsetDeltaY;
        
        with (o_npc_leif_caravan)
        {
            ds_map_set(_npcLeifDataMap, "x", _npcLeifX);
            ds_map_set(_npcLeifDataMap, "y", _npcLeifY);
            ds_map_set(_npcLeifLoadMap, "draw_x", _npcLeifX);
            ds_map_set(_npcLeifLoadMap, "draw_y", _npcLeifY);
            ds_map_set(_npcLeifLoadMap, "grid_x", _npcLeifX div 26);
            ds_map_set(_npcLeifLoadMap, "grid_y", _npcLeifY div 26);
            scr_locationRoomEntityNpcSaveDataSet(id, _npcLeifDataMap);
        }
    }
    
    scr_caravanLoaderBiomeRemove("Follower_Quartermaster");
    scr_locationRoomEntityInitDataSet("static", "Follower_Quartermaster", "caravan");
    room_pack_include_layer("Follower_Quartermaster");
    room_pack_include_layer("Follower_Quartermaster" + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _horsesInstancesArray = scr_locationRoomEntityNpcInstanceGet("static", "Follower_Quartermaster", "caravan");
    var _horsesInstancesArrayLength = array_length(_horsesInstancesArray);
    var _horsesDataMap = scr_caravanRoomEntitySaveDataGet("QuartermasterHorsesDataMap");
    
    for (var _i = 0; _i < _horsesInstancesArrayLength; _i++)
    {
        with (_horsesInstancesArray[_i])
        {
            id_name = object_get_name(object_index) + "_" + string(x - other.caravanX) + "_" + string(y - other.caravanY);
            var _horseDataMap = (_horsesDataMap == -1) ? -1 : ds_map_find_value_ext(_horsesDataMap, id_name, -1);
            
            if (_horseDataMap != -1)
            {
                var _horseLoadMap = ds_map_find_value(_horseDataMap, "dataMap");
                var _horseX = ds_map_find_value(_horseDataMap, "x") + other.caravanOffsetDeltaX;
                var _horseY = ds_map_find_value(_horseDataMap, "y") + other.caravanOffsetDeltaY;
                ds_map_set(_horseDataMap, "x", _horseX);
                ds_map_set(_horseDataMap, "y", _horseY);
                ds_map_set(_horseLoadMap, "draw_x", _horseX);
                ds_map_set(_horseLoadMap, "draw_y", _horseY);
                ds_map_set(_horseLoadMap, "grid_x", _horseX div 26);
                ds_map_set(_horseLoadMap, "grid_y", _horseY div 26);
                scr_locationRoomEntityNpcSaveDataSet(id, _horseDataMap);
            }
        }
    }
}

if (scr_caravanFollowerExists("o_npc_darrel_caravan"))
{
    scr_locationRoomEntityInitDataSet("static", "Darrel", "caravan");
    room_pack_include_layer("NPC");
    room_pack_include_layer("Darrel");
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _npcDarrelDataMap = scr_caravanRoomEntitySaveDataGet("npcDarrelDataMap");
    
    if (_npcDarrelDataMap != -1)
    {
        var _npcDarrelLoadMap = ds_map_find_value(_npcDarrelDataMap, "dataMap");
        var _npcDarrelX = ds_map_find_value(_npcDarrelDataMap, "x") + caravanOffsetDeltaX;
        var _npcDarrelY = ds_map_find_value(_npcDarrelDataMap, "y") + caravanOffsetDeltaY;
        
        with (o_npc_darrel_caravan)
        {
            ds_map_set(_npcDarrelDataMap, "x", _npcDarrelX);
            ds_map_set(_npcDarrelDataMap, "y", _npcDarrelY);
            ds_map_set(_npcDarrelLoadMap, "draw_x", _npcDarrelX);
            ds_map_set(_npcDarrelLoadMap, "draw_y", _npcDarrelY);
            ds_map_set(_npcDarrelLoadMap, "grid_x", _npcDarrelX div 26);
            ds_map_set(_npcDarrelLoadMap, "grid_y", _npcDarrelY div 26);
            scr_locationRoomEntityNpcSaveDataSet(id, _npcDarrelDataMap);
        }
    }
    
    scr_caravanLoaderBiomeRemove("Follower_Master");
    scr_locationRoomEntityInitDataSet("static", "Follower_Master", "caravan");
    room_pack_include_layer("Follower_Master");
    room_pack_include_layer("Follower_Master" + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _horsesInstancesArray = scr_locationRoomEntityNpcInstanceGet("static", "Follower_Master", "caravan");
    var _horsesInstancesArrayLength = array_length(_horsesInstancesArray);
    var _horsesDataMap = scr_caravanRoomEntitySaveDataGet("MasterHorsesDataMap");
    
    for (var _i = 0; _i < _horsesInstancesArrayLength; _i++)
    {
        with (_horsesInstancesArray[_i])
        {
            id_name = object_get_name(object_index) + "_" + string(x - other.caravanX) + "_" + string(y - other.caravanY);
            var _horseDataMap = (_horsesDataMap == -1) ? -1 : ds_map_find_value_ext(_horsesDataMap, id_name, -1);
            
            if (_horseDataMap != -1)
            {
                var _horseLoadMap = ds_map_find_value(_horseDataMap, "dataMap");
                var _horseX = ds_map_find_value(_horseDataMap, "x") + other.caravanOffsetDeltaX;
                var _horseY = ds_map_find_value(_horseDataMap, "y") + other.caravanOffsetDeltaY;
                ds_map_set(_horseDataMap, "x", _horseX);
                ds_map_set(_horseDataMap, "y", _horseY);
                ds_map_set(_horseLoadMap, "draw_x", _horseX);
                ds_map_set(_horseLoadMap, "draw_y", _horseY);
                ds_map_set(_horseLoadMap, "grid_x", _horseX div 26);
                ds_map_set(_horseLoadMap, "grid_y", _horseY div 26);
                scr_locationRoomEntityNpcSaveDataSet(id, _horseDataMap);
            }
        }
    }
}

if (scr_caravanFollowerExists("o_npc_alda_caravan"))
{
    scr_locationRoomEntityInitDataSet("static", "Alda", "caravan");
    room_pack_include_layer("NPC");
    room_pack_include_layer("Alda");
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
    var _npcAldaDataMap = scr_caravanRoomEntitySaveDataGet("npcAldaDataMap");
    
    if (_npcAldaDataMap != -1)
    {
        var _npcAldaLoadMap = ds_map_find_value(_npcAldaDataMap, "dataMap");
        var _npcAldaX = ds_map_find_value(_npcAldaDataMap, "x") + caravanOffsetDeltaX;
        var _npcAldaY = ds_map_find_value(_npcAldaDataMap, "y") + caravanOffsetDeltaY;
        
        with (o_npc_alda_caravan)
        {
            ds_map_set(_npcAldaDataMap, "x", _npcAldaX);
            ds_map_set(_npcAldaDataMap, "y", _npcAldaY);
            ds_map_set(_npcAldaLoadMap, "draw_x", _npcAldaX);
            ds_map_set(_npcAldaLoadMap, "draw_y", _npcAldaY);
            ds_map_set(_npcAldaLoadMap, "grid_x", _npcAldaX div 26);
            ds_map_set(_npcAldaLoadMap, "grid_y", _npcAldaY div 26);
            scr_locationRoomEntityNpcSaveDataSet(id, _npcAldaDataMap);
        }
    }
    
    scr_caravanLoaderBiomeRemove("Follower_Huntress");
    scr_locationRoomEntityInitDataSet("static", "Follower_Huntress", "caravan");
    room_pack_include_layer("Follower_Huntress");
    room_pack_include_layer("Follower_Huntress" + biomeKey);
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataResetPrevious();
}

var _deliveryLocationKey = ds_map_find_value_ext(global.caravanDataMap, "deliveryLocationKey", "N/A");

if (_deliveryLocationKey != "N/A")
{
    var _timestamp = ds_map_find_value_ext(global.caravanDataMap, "deliveryTimestamp", 0);
    var _daysPassed = scr_timeGetPassed(_timestamp, 3);
    
    if (_daysPassed >= 1)
    {
        scr_caravanDeliveryReset();
    }
    else
    {
        var _deliveryKey = "Delivery_" + _deliveryLocationKey;
        scr_caravanLoaderBiomeRemove("Delivery");
        scr_locationRoomEntityInitDataSet("static", _deliveryKey, "caravan");
        room_pack_include_layer("Delivery");
        room_pack_include_layer(_deliveryKey);
        room_pack_load_map(caravanMap, caravanX, caravanY);
        scr_locationRoomEntityInitDataResetPrevious();
        var _npcDeliveryDataMap = scr_caravanRoomEntitySaveDataGet("npcDeliveryDataMap");
        
        if (_npcDeliveryDataMap != -1)
        {
            var _npcDeliveryLoadMap = ds_map_find_value(_npcDeliveryDataMap, "dataMap");
            var _npcDeliveryX = ds_map_find_value(_npcDeliveryDataMap, "x") + caravanOffsetDeltaX;
            var _npcDeliveryY = ds_map_find_value(_npcDeliveryDataMap, "y") + caravanOffsetDeltaY;
            
            with (o_npc_delivery)
            {
                ds_map_set(_npcDeliveryDataMap, "x", _npcDeliveryX);
                ds_map_set(_npcDeliveryDataMap, "y", _npcDeliveryY);
                ds_map_set(_npcDeliveryLoadMap, "draw_x", _npcDeliveryX);
                ds_map_set(_npcDeliveryLoadMap, "draw_y", _npcDeliveryY);
                ds_map_set(_npcDeliveryLoadMap, "grid_x", _npcDeliveryX div 26);
                ds_map_set(_npcDeliveryLoadMap, "grid_y", _npcDeliveryY div 26);
                scr_locationRoomEntityNpcSaveDataSet(id, _npcDeliveryDataMap);
            }
        }
    }
}

if (scr_caravanEventPostponedExists() && !scr_caravanEventExists())
{
    scr_caravanEventRestorePostponed();
}
else
{
    var _eventActivatedJustNow = scr_caravanEventChooseDependent();
    
    if (!scr_caravanEventExists())
    {
        if (scr_caravanEventPostponedExists())
            scr_caravanEventRestorePostponed();
        else
            scr_caravanEventChooseRandom();
    }
    else if (!_eventActivatedJustNow)
    {
        scr_caravanEventCheckCurrentSceneConditions();
    }
}

scr_caravanEventCheckTimePassed();

if (scr_caravanFollowerExists("o_npc_leif_caravan"))
{
    var _need_restock = false;
    
    if (scr_caravanFollowerPerksGetValue("Foray", "is_activated"))
    {
        if (!scr_caravanFollowerPerksGetValue("Foray", "exploring_time") > 0)
        {
            scr_caravanFollowerPerkForayEnd();
            _need_restock = true;
        }
    }
    
    if (_need_restock)
    {
        with (o_npc_caravan_follower)
            scr_npc_restock(true);
    }
}

instance_create_depth(-50, -50, 0, o_caravanSaver);
