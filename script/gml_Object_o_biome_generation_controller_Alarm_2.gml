__show_debug_message(object_get_name(object_index) + " - generation start");
scr_locationRoomEntityInitDataSet("static", "room", "default");
var _locationTag = scr_locationGenerateTag();
var _roomTag = scr_locationRoomGenerateTag();
var _presetTag = "default";
event_user(7);
scr_biome_placelists_update();
scr_locationRoomEntityInitDataSet("static", "biome", "default");
scr_biome_snapshot_start("roads");
random_set_seed(scr_globaltile_seed_get("seed"));
event_user(1);
scr_biome_placelists_update();
scr_biome_snapshot_end();
scr_locationRoomEntityInitDataResetPrevious();
scr_biome_snapshot_start("preset");
random_set_seed(scr_globaltile_seed_get("presetSeed"));
event_user(8);
scr_biome_placelists_update();
scr_biome_snapshot_end();
scr_locationRoomEntityInitDataSet("static", "biome", "default");
scr_biome_snapshot_start("default");
random_set_seed(scr_globaltile_seed_get("seed"));
event_user(9);
event_user(10);
scr_biome_placelists_update();
scr_biome_connect_check();
scr_biome_placelists_update();
scr_biome_snapshot_end();
scr_locationRoomEntityInitDataResetPrevious();
scr_locationRoomEntityInitDataSet("static", "biome", "default");
random_set_seed(scr_globaltile_seed_get("seed"));

with (o_drytree_01)
{
    if (scr_chance_value(10))
    {
        with (instance_create_depth(x + 21, y - 7, 0, o_nest01))
        {
            depth = other.depth - 1;
            other.nest_id = id;
            placelist = [0, 1];
        }
    }
}

with (o_drytree_02)
{
    if (scr_chance_value(10))
    {
        with (instance_create_depth(x + 5, y - 16, 0, o_nest02))
        {
            depth = other.depth - 1;
            other.nest_id = id;
            placelist = [0, 1];
        }
    }
}

with (o_oak_dry_16)
{
    if (image_index != 4 && scr_chance_value(5))
    {
        with (instance_create_depth(x + 12, y - 25, 0, o_nest02))
        {
            depth = other.depth - 1;
            other.nest_id = id;
        }
    }
}

with (o_oak_dry_14)
{
    if (image_index != 2 && scr_chance_value(5))
    {
        with (instance_create_depth(x - 5, y - 22, 0, o_nest02))
        {
            depth = other.depth - 1;
            other.nest_id = id;
        }
    }
}

with (o_oak_dry_11)
{
    if (image_index != 2 && scr_chance_value(5))
    {
        with (instance_create_depth(x + 35, y - 17, 0, o_nest01))
        {
            depth = other.depth - 1;
            other.nest_id = id;
        }
    }
}

with (o_oak_dry_9)
{
    if (image_index != 2 && scr_chance_value(5))
    {
        with (instance_create_depth(x - 14, y - 11, 0, o_nest02))
        {
            depth = other.depth - 1;
            other.nest_id = id;
        }
    }
}

with (o_oak_dry_15)
{
    if (scr_chance_value(5))
    {
        with (instance_create_depth(x + 28, y - 10, 0, o_nest01))
        {
            depth = other.depth - 1;
            other.nest_id = id;
        }
    }
}

with (o_nest03)
{
    if (scr_chance_value(90))
        instance_destroy();
}

with (o_nest04)
{
    if (scr_chance_value(90))
        instance_destroy();
}

scr_locationRoomEntityInitDataResetPrevious();
scr_locationRoomEntityInitDataSet("static", "biome", "default");
scr_biome_snapshot_start("grow");
random_set_seed(scr_globaltile_seed_get("growSeed"));
event_user(11);

with (o_water_deep)
    event_user(0);

with (o_coast_marker)
    event_user(0);

with (o_loot_seaweed)
{
    if (scr_chance_value(75))
        instance_destroy();
}

scr_biome_placelists_update();
scr_biome_snapshot_end();
scr_locationRoomEntityInitDataResetPrevious();
fillSurfaceMobs = scr_globaltile_get("fillSurfaceMobs", global.playerGridX, global.playerGridY, fillSurfaceMobs);
fillSurfaceBirds = scr_globaltile_get("fillSurfaceBirds", global.playerGridX, global.playerGridY, fillSurfaceBirds);

if (!(0 || global.playerGridX == -4))
{
    var _caravanGridX = scr_caravanPositionGetX();
    var _caravanGridY = scr_caravanPositionGetY();
    
    if (_caravanGridX != -1 && _caravanGridY != -1 && _caravanGridX == global.playerGridX && _caravanGridY == global.playerGridY)
        fillSurfaceMobs = false;
}

if (scr_locationRoomPresetFlagGet(_locationTag, _roomTag, _presetTag, 1, true))
{
    scr_locationRoomEntityInitDataSet("dynamic", "room", "default");
    scr_biome_snapshot_start("mobs");
    random_set_seed(scr_globaltile_seed_get("mobsSeed"));
    event_user(12);
    scr_biome_snapshot_end();
    scr_locationRoomEntityInitDataResetPrevious();
}
else
{
    var _instancesArray = scr_locationRoomEntityMobsInstanceGet("N/A", "room", "default");
    var _instancesArrayLength = array_length(_instancesArray);
    
    for (var _i = 0; _i < _instancesArrayLength; _i++)
        scr_locationRoomEntityMobsInstanceDestroy(_instancesArray[_i]);
    
    scr_locationRoomPresetSpawnersDestroy(1332, _presetTag);
}

random_set_seed(scr_globaltile_seed_get("seed"));
scr_locationRoomPresetLootChanceExecute("static", "room", "default");
random_set_seed(scr_globaltile_seed_get("growSeed"));
scr_locationRoomPresetLootChanceExecute("static", "biome", "default", 1 / growSpawnMod);
randomize();
event_user(15);
