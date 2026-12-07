var _locationTag = scr_locationGenerateTag();
var _roomTag = scr_locationRoomGenerateTag();
var _presetTag = "default";
var _floors = scr_globaltile_dungeon_get("dungeon_amountFloors");
scr_locationRoomPresetFlagsResetersExecute(_presetTag);

if (scr_contract_exists("catacombs_Scouts"))
{
    var _bodiesArray = [];
    
    with (o_contract_magistrateguard_corpse)
        array_push(_bodiesArray, id);
    
    array_shuffle(_bodiesArray);
    var _count = 4;
    
    if (scr_globaltile_dungeon_get("NPC_Type") != -4)
        _count = 3;
    
    if (global.floor_counter == 2)
        _count = ceil(_count / _floors);
    else
        _count = floor(_count / _floors);
    
    var i = array_length(_bodiesArray) - 1;
    
    while (i >= _count)
    {
        instance_destroy(_bodiesArray[i], false);
        i--;
    }
}
else
{
    instance_destroy(o_contract_magistrateguard_corpse, false);
}

if (instance_exists(o_NPC_injector))
{
    var _injector_array = [];
    
    with (o_NPC_injector)
        array_push(_injector_array, id);
    
    var _injector_array_length = array_length(_injector_array);
    _injector_array = array_shuffle(_injector_array);
    
    for (var i = 1; i < _injector_array_length; i++)
    {
        with (_injector_array[i])
            instance_destroy();
    }
    
    with (_injector_array[0])
    {
        with (instance_nearest(x, y, o_door_parent))
        {
            if (instance_is(id, 9441))
            {
                isQuest = true;
                LVL = 100;
            }
        }
    }
}

scr_locationRoomPresetSpawnersExecute(1333, "static", "room", "default");
scr_locationRoomPresetSpawnersExecute(637, "static", "room", "default");
scr_locationRoomPresetSpawnersExecute(7462, "static", "room", "default");
var _lootInstancesArray = scr_locationRoomEntityLootInstanceGet("N/A", "N/A", _presetTag);
var _lootInstancesArrayLength = array_length(_lootInstancesArray);

if (scr_locationRoomPresetFlagGet(_locationTag, _roomTag, _presetTag, 8, true))
{
    if (scr_contract_exists("catacombs_Posters"))
    {
        var _postersArray = [];
        
        with (o_loot_markerContractPoster)
            array_push(_postersArray, id);
        
        array_shuffle(_postersArray);
        var _count = clamp(6 - instance_number(o_loot_contract_poster), 0, 6);
        
        if (global.floor_counter == 2)
            _count = ceil(_count / _floors);
        else
            _count = floor(_count / _floors);
        
        var i = array_length(_postersArray) - 1;
        
        while (i >= _count)
        {
            instance_destroy(_postersArray[i], false);
            i--;
        }
    }
    else
    {
        scr_locationRoomPresetSpawnersDestroy(6443, _presetTag);
    }
    
    for (var _i = 0; _i < _lootInstancesArrayLength; _i++)
        scr_locationRoomEntityGenerateType(_lootInstancesArray[_i], "dynamic");
    
    scr_locationRoomEntityInitDataSet("dynamic", "room", _presetTag);
    scr_locationRoomPresetSpawnersExecute(3970, "dynamic", "room", _presetTag);
    scr_locationRoomEntityInitDataResetPrevious();
    scr_locationRoomPresetLootChanceExecute("dynamic", "room", _presetTag);
    _lootInstancesArray = scr_locationRoomEntityLootInstanceGet("dynamic", "room", _presetTag);
    _lootInstancesArrayLength = array_length(_lootInstancesArray);
    var _lootRareGrowInstancesArray = [];
    var _lootRareGrowInstancesArrayLength = 0;
    var _lootRareGrowLimit = scr_rarePlantLimit();
    
    for (var _i = 0; _i < _lootInstancesArrayLength; _i++)
    {
        var _lootID = _lootInstancesArray[_i];
        
        if (instance_is(_lootID, 4717))
            array_push(_lootRareGrowInstancesArray, _lootID);
    }
    
    _lootRareGrowInstancesArrayLength = array_length(_lootRareGrowInstancesArray);
    
    if (_lootRareGrowInstancesArrayLength > _lootRareGrowLimit)
    {
        _lootRareGrowInstancesArray = array_shuffle(_lootRareGrowInstancesArray);
        _lootRareGrowInstancesArrayLength = _lootRareGrowInstancesArrayLength - _lootRareGrowLimit;
        
        for (var _i = 0; _i < _lootRareGrowInstancesArrayLength; _i++)
            instance_destroy(_lootRareGrowInstancesArray[_i]);
        
        _lootRareGrowInstancesArrayLength = array_length(_lootRareGrowInstancesArray);
    }
}
else
{
    for (var _i = 0; _i < _lootInstancesArrayLength; _i++)
        scr_locationRoomEntityLootInstanceDestroy(_lootInstancesArray[_i]);
    
    scr_locationRoomPresetSpawnersDestroy(3970, _presetTag);
}

if (scr_locationRoomPresetFlagGet(_locationTag, _roomTag, _presetTag, 1, true))
{
    scr_locationRoomEntityInitDataSet("dynamic", "room", _presetTag);
    scr_locationRoomPresetSpawnersExecute(1332, "dynamic", "room", _presetTag);
    scr_locationRoomEntityInitDataResetPrevious();
    
    if (scr_contract_exists("crypt_UnholyAltar"))
    {
        var _corpse_count = 0;
        
        with (o_corpse)
        {
            if (is_quest_corpse)
                _corpse_count++;
        }
        
        var contract = scr_globaltile_dungeon_get("contract_map");
        
        if (contract >= 0)
            contract = scr_contract_get_map(contract);
        
        if (contract)
        {
            _corpse_count = min(3, _corpse_count);
            scr_contract_set_target(contract, "enemy", _corpse_count, 2);
            
            if (!ds_map_find_value(contract, "isComplete") && scr_contract_get_target(contract, "enemy", 1) == _corpse_count)
            {
                scr_contract_set_target(contract, "enemy", true, 4);
                
                with (o_time_controller)
                {
                    change_contract_map = contract;
                    event_user(2);
                }
            }
        }
    }
}
else
{
    scr_locationRoomPresetSpawnersDestroy(1332, _presetTag);
}

if (settings.DungeonType == "Cave" && (settings.QuestType == "Boss" || settings.HasSecretRoom))
    instance_create_depth(-50, -50, 0, o_preset_clear_cave_trigger);

if (!isCustomLoad)
{
    scr_locationRoomPresetLoaderCreate(_locationTag, _roomTag, _presetTag);
    scr_locationRoomPresetSaverCreate(_locationTag, _roomTag, _presetTag);
    
    if ((0 || global.playerGridX == -4) || global.floor_counter == 1)
        scr_guiCreateSimple(global.guiBaseContainerVisible, 6765);
}

scr_locationRoomEntityInitDataReset();
var _currentFloor = scr_dungeonGetCurrentFloorNumber();

if (settings.DungeonType == "Crypt" && _currentFloor > 1)
{
    with (instance_create_depth(-50, -50, 0, o_smoke))
    {
        force = true;
        maxParticlesMultiplier = 0.1;
    }
}

with (o_dungeon_observer)
    persistent = false;

var _save_exists = scr_locationRoomHasSaveData(scr_locationGenerateTag(), scr_locationRoomGenerateTag());

if (!_save_exists)
{
    scr_npc_lines_generic_hostage_reset_lines();
    
    if (scr_globaltile_dungeon_get("dungeon_type") == "Catacombs")
        scr_dialogue_complete("__hiringmaster_catacombs_visited_flag", true);
    
    if (scr_quest_get_progress("BlackTablet", "BlackTablet_ReachCrypt") == 0)
    {
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReachCrypt", 1);
        scr_quest_set_progress("BlackTablet", "BlackTablet_FindRelic", 0);
    }
}

with (o_spotlight)
{
    if (!object_is(object_index, 7931))
    {
        grid_x = x div 26;
        grid_y = y div 26;
        var _radius = 3;
        
        if (variable_instance_exists(id, "light_radius"))
            _radius = light_radius;
        
        scr_light_grid_set(grid_x, grid_y, _radius);
    }
}
