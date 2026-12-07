__dsDebuggerMapClear(global.caravanRoomMap);

if (instance_exists(o_caravan_firepit))
{
    var _firepitDataMap = scr_locationRoomEntityContainersSaveDataGet(6100);
    ds_map_delete(_firepitDataMap, "sprite_name");
    ds_map_delete(_firepitDataMap, "image_index");
    scr_caravanRoomEntitySaveDataSet("Firepit", _firepitDataMap);
}

if (instance_exists(o_caravan_pot))
{
    var _potDataMap = scr_locationRoomEntityContainersSaveDataGet(5811);
    ds_map_delete(_potDataMap, "sprite_name");
    ds_map_delete(_potDataMap, "image_index");
    scr_caravanRoomEntitySaveDataSet("Pot", _potDataMap);
}

if (instance_exists(o_CraftingTable_hl))
{
    var _workbenchDataMap = scr_locationRoomEntityContainersSaveDataGet(3052);
    ds_map_delete(_workbenchDataMap, "sprite_name");
    ds_map_delete(_workbenchDataMap, "image_index");
    scr_caravanRoomEntitySaveDataSet("Workbench", _workbenchDataMap);
}

if (instance_exists(o_AlchemyTable_hl))
{
    var _alchemyDataMap = scr_locationRoomEntityContainersSaveDataGet(5167);
    ds_map_delete(_alchemyDataMap, "sprite_name");
    ds_map_delete(_alchemyDataMap, "image_index");
    scr_caravanRoomEntitySaveDataSet("Alchemy", _alchemyDataMap);
}

var _shrinesInstancesArray = scr_locationRoomEntityStuffInstanceGet("N/A", "Shrines", "caravan");
var _shrinesInstancesArrayLength = array_length(_shrinesInstancesArray);

for (var _i = 0; _i < _shrinesInstancesArrayLength; _i++)
{
    with (_shrinesInstancesArray[_i])
    {
        if (object_is(object_index, 8535))
        {
            var _shrinesDataMap = __dsDebuggerMapCreate();
            ds_map_add(_shrinesDataMap, "is_execute", is_execute);
            ds_map_add(_shrinesDataMap, "timestamp", timestamp);
            scr_caravanRoomEntitySaveDataSet("Shrines", _shrinesDataMap);
        }
    }
}

var _horses1InstancesArray = scr_locationRoomEntityNpcInstanceGet("static", "Horses1", "caravan");
var _horses1InstancesArrayLength = array_length(_horses1InstancesArray);

if (_horses1InstancesArrayLength > 0)
{
    var _horses1DataMap = __dsDebuggerMapCreate();
    
    for (var _i = 0; _i < _horses1InstancesArrayLength; _i++)
    {
        with (_horses1InstancesArray[_i])
            ds_map_add_map(_horses1DataMap, id_name, scr_locationRoomEntityNpcSaveDataGet(id));
    }
    
    scr_caravanRoomEntitySaveDataSet("Horses1", _horses1DataMap);
}

var _horses2InstancesArray = scr_locationRoomEntityNpcInstanceGet("static", "Horses2", "caravan");
var _horses2InstancesArrayLength = array_length(_horses2InstancesArray);

if (_horses2InstancesArrayLength > 0)
{
    var _horses2DataMap = __dsDebuggerMapCreate();
    
    for (var _i = 0; _i < _horses2InstancesArrayLength; _i++)
    {
        with (_horses2InstancesArray[_i])
            ds_map_add_map(_horses2DataMap, id_name, scr_locationRoomEntityNpcSaveDataGet(id));
    }
    
    scr_caravanRoomEntitySaveDataSet("Horses2", _horses2DataMap);
}

var _horses3InstancesArray = scr_locationRoomEntityNpcInstanceGet("static", "Horses3", "caravan");
var _horses3InstancesArrayLength = array_length(_horses3InstancesArray);

if (_horses3InstancesArrayLength > 0)
{
    var _horses3DataMap = __dsDebuggerMapCreate();
    
    for (var _i = 0; _i < _horses3InstancesArrayLength; _i++)
    {
        with (_horses3InstancesArray[_i])
            ds_map_add_map(_horses3DataMap, id_name, scr_locationRoomEntityNpcSaveDataGet(id));
    }
    
    scr_caravanRoomEntitySaveDataSet("Horses3", _horses3DataMap);
}

if (instance_exists(o_carvancoop))
{
    var _coopDataMap = __dsDebuggerMapCreate();
    var _chickensInstancesArray = scr_locationRoomEntityNpcInstanceGet("dynamic", "N/A", "Coop_Chickens");
    var _chickensInstancesArrayLength = array_length(_chickensInstancesArray);
    var _chickensDataMap = __dsDebuggerMapCreate();
    
    for (var _i = 0; _i < _chickensInstancesArrayLength; _i++)
    {
        with (_chickensInstancesArray[_i])
            ds_map_add_map(_chickensDataMap, roomEntityTag, scr_locationRoomEntityNpcSaveDataGet(id));
    }
    
    ds_map_add_map(_coopDataMap, "chickensDataMap", _chickensDataMap);
    var _chickenTimestampsList = ds_map_find_value(global.caravanDataMap, "chickenTimestampsList");
    var _chickenTimestampsListSize = ds_list_size(_chickenTimestampsList);
    var _chickensCount = max(0, 2 - _chickensInstancesArrayLength - _chickenTimestampsListSize);
    
    repeat (_chickensCount)
        ds_list_add(_chickenTimestampsList, scr_timeGetTimestamp());
    
    var _containerDataMap = scr_locationRoomEntityContainersSaveDataGet(538);
    ds_map_delete(_containerDataMap, "sprite_name");
    ds_map_delete(_containerDataMap, "image_index");
    ds_map_add_map(_coopDataMap, "containerDataMap", _containerDataMap);
    scr_caravanRoomEntitySaveDataSet("Coop", _coopDataMap);
}

if (scr_caravanUpgradeIsOpen("Foraging"))
{
    var _foragingDataMap = __dsDebuggerMapCreate();
    var _foragingLootInstancesArray = scr_locationRoomEntityLootInstanceGet("dynamic", "N/A", "ForagingLoot");
    var _foragingLootInstancesArrayLength = array_length(_foragingLootInstancesArray);
    
    for (var _i = 0; _i < _foragingLootInstancesArrayLength; _i++)
    {
        var _foragingLootID = _foragingLootInstancesArray[_i];
        
        with (_foragingLootInstancesArray[_i])
            ds_map_add_map(_foragingDataMap, roomEntityTag, scr_locationRoomEntityLootSaveDataGet(id));
    }
    
    scr_caravanRoomEntitySaveDataSet("Foraging", _foragingDataMap);
}

if (instance_exists(o_CaravanPigeonCage))
{
    var _pigeonDataMap = scr_locationRoomEntityContainersSaveDataGet(1112);
    ds_map_delete(_pigeonDataMap, "sprite_name");
    ds_map_delete(_pigeonDataMap, "image_index");
    scr_caravanRoomEntitySaveDataSet("Pigeon", _pigeonDataMap);
}

if (instance_exists(o_caravanflag))
{
    with (o_caravanflag)
    {
        var _flagpoleDataMap = __dsDebuggerMapCreate();
        ds_map_add(_flagpoleDataMap, "sprite_name", sprite_get_name(flag_sprite));
        ds_map_add(_flagpoleDataMap, "image_index", image_index);
        scr_caravanRoomEntitySaveDataSet("Flagpole", _flagpoleDataMap);
    }
}

var _dummiesInstancesArray = scr_locationRoomEntityMobsInstanceGet("dynamic", "Dummies", "caravan");
var _dummiesInstancesArrayLength = array_length(_dummiesInstancesArray);

if (_dummiesInstancesArrayLength > 0)
{
    var _dummiesDataMap = __dsDebuggerMapCreate();
    
    for (var _i = 0; _i < _dummiesInstancesArrayLength; _i++)
    {
        with (_dummiesInstancesArray[_i])
            ds_map_add_map(_dummiesDataMap, "dummy_" + string(_i), scr_locationRoomEntityMobsSaveDataGet(id));
    }
    
    scr_caravanRoomEntitySaveDataSet("Dummy", _dummiesDataMap);
}

if (instance_exists(o_verren_brynn))
{
    var _npcVerrenDataMap = scr_locationRoomEntityNpcSaveDataGet(7072);
    scr_caravanRoomEntitySaveDataSet("npcVerrenDataMap", _npcVerrenDataMap);
}

if (instance_exists(o_npc_leif_caravan))
{
    var _npcleifDataMap = scr_locationRoomEntityNpcSaveDataGet(4764);
    var _horsesInstancesArray = scr_locationRoomEntityNpcInstanceGet("static", "Follower_Quartermaster", "caravan");
    var _horsesInstancesArrayLength = array_length(_horsesInstancesArray);
    var _horsesDataMap = __dsDebuggerMapCreate();
    
    for (var _i = 0; _i < _horsesInstancesArrayLength; _i++)
    {
        with (_horsesInstancesArray[_i])
        {
            var _horseDataMap = scr_locationRoomEntityNpcSaveDataGet(id);
            ds_map_add_map(_horsesDataMap, id_name, _horseDataMap);
        }
    }
    
    scr_caravanRoomEntitySaveDataSet("npcLeifDataMap", _npcleifDataMap);
    scr_caravanRoomEntitySaveDataSet("QuartermasterHorsesDataMap", _horsesDataMap);
}

if (instance_exists(o_npc_darrel_caravan))
{
    var _npcDarrelDataMap = scr_locationRoomEntityNpcSaveDataGet(1116);
    var _horsesInstancesArray = scr_locationRoomEntityNpcInstanceGet("static", "Follower_Master", "caravan");
    var _horsesInstancesArrayLength = array_length(_horsesInstancesArray);
    var _horsesDataMap = __dsDebuggerMapCreate();
    
    for (var _i = 0; _i < _horsesInstancesArrayLength; _i++)
    {
        with (_horsesInstancesArray[_i])
        {
            var _horseDataMap = scr_locationRoomEntityNpcSaveDataGet(id);
            ds_map_add_map(_horsesDataMap, id_name, _horseDataMap);
        }
    }
    
    scr_caravanRoomEntitySaveDataSet("npcDarrelDataMap", _npcDarrelDataMap);
    scr_caravanRoomEntitySaveDataSet("MasterHorsesDataMap", _horsesDataMap);
}

if (instance_exists(o_npc_alda_caravan))
{
    var _npcAldaDataMap = scr_locationRoomEntityNpcSaveDataGet(1339);
    scr_caravanRoomEntitySaveDataSet("npcAldaDataMap", _npcAldaDataMap);
}

var _deliveryLocationKey = ds_map_find_value_ext(global.caravanDataMap, "deliveryLocationKey", "N/A");

if (_deliveryLocationKey != "N/A")
{
    if (instance_exists(o_npc_delivery))
    {
        var _npcDeliveryDataMap = scr_locationRoomEntityNpcSaveDataGet(2252);
        scr_caravanRoomEntitySaveDataSet("npcDeliveryDataMap", _npcDeliveryDataMap);
    }
}
