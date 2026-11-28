HostileSlots = floor(2 * (Wilderness / 100));
NeutralSlots = floor(5 * (Wilderness / 100)) + spawnUnitsMod + irandom_range(0, 1);
var _mobsInstancesArray = scr_locationRoomEntityMobsInstanceGet("N/A", "room", "default");
var _mobsInstancesArrayLength = array_length(_mobsInstancesArray);

for (var _i = 0; _i < _mobsInstancesArrayLength; _i++)
    scr_locationRoomEntityGenerateType(_mobsInstancesArray[_i], "dynamic");

scr_locationRoomPresetSpawnersExecute(1332, "dynamic", "room", "default");

if (!scr_isSafeLocation())
{
    if (scr_chance_value(AmbushChance))
    {
        var _randomRoadList = __dsDebuggerListCreate();
        ds_list_copy(_randomRoadList, randomRoadList);
        ds_list_shuffle(_randomRoadList);
        
        if (ds_list_size(_randomRoadList) > 0)
        {
            with (ds_list_find_value(_randomRoadList, 0))
            {
                with (instance_create_depth(bbox_left, bbox_top, 0, o_ambush_trigger))
                {
                    image_xscale = 5;
                    image_yscale = 5;
                    scr_locationRoomEntityGenerateTag(id, "ambush");
                }
            }
        }
        
        _randomRoadList = __dsDebuggerListDestroy(_randomRoadList);
    }
}

if (fillSurfaceMobs)
{
    repeat (HostileSlots)
        scr_surfaceSpawnSlotCreate("Hostile", biome);
    
    repeat (NeutralSlots)
        scr_surfaceSpawnSlotCreate("Neutral", biome);
}

with (o_water_shallow)
    event_user(0);
