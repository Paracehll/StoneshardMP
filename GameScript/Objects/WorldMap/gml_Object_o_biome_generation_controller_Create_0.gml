startTime = current_time;
endTime = undefined;
countTime = startTime;
event_inherited();
scr_biome_snapshots_init();
biome = "Forest";
var _mapZone = scr_globaltile_get("MapZone");
var _tierRange = scr_globalmapGetMobTierRangeByMapZone(_mapZone);
var _spawnTier = irandom_range(_tierRange.Min, _tierRange.Max);
var _spawnTierCache = scr_globaltile_generation_get("spawnTier");

if (__is_undefined(_spawnTierCache))
    scr_globaltile_generation_set("spawnTier", _spawnTier);
else
    _spawnTier = _spawnTierCache;

spawnTier = _spawnTier;
spawnTierMin = _tierRange.Min;
spawnTierMax = _tierRange.Max;
growSpawnMod = 1;

if (global.playerGridX != -4 && global.playerGridY != -4)
{
    var _growSpawnMod = 100 + scr_globaltile_modifier_get("Grow_Spawn");
    var _growSpawnModCache = scr_globaltile_generation_get("growSpawnModifier");
    
    if (__is_undefined(_growSpawnModCache))
        scr_globaltile_generation_set("growSpawnModifier", _growSpawnMod);
    else
        _growSpawnMod = _growSpawnModCache;
    
    growSpawnMod = _growSpawnMod / 100;
}

Wilderness = 100;
AmbushChance = 100;

if (global.playerGridX != -4 && global.playerGridY != -4)
{
    var _spawnerSettings = scr_globaltile_get("SpawnerSettings");
    var _wilderness = ds_map_find_value(_spawnerSettings, "Wilderness") + scr_globaltile_modifier_get("Area_Wilderness");
    var _wildernessCache = scr_globaltile_generation_get("Wilderness");
    var _ambushChance = ds_map_find_value(_spawnerSettings, "AmbushChance") + scr_globaltile_modifier_get("Ambush_Chance");
    var _ambushChanceCache = scr_globaltile_generation_get("AmbushChance");
    
    if (__is_undefined(_wildernessCache))
        scr_globaltile_generation_set("Wilderness", _wilderness);
    else
        _wilderness = _wildernessCache;
    
    Wilderness = _wilderness;
    
    if (__is_undefined(_ambushChanceCache))
        scr_globaltile_generation_set("AmbushChance", _ambushChance);
    else
        _ambushChance = _ambushChanceCache;
    
    AmbushChance = _ambushChance;
}

spawnUnitsMod = 0;

if (global.playerGridX != -4 && global.playerGridY != -4)
{
    var _spawnUnitsMod = scr_globaltile_modifier_get("Spawn_Units");
    var _spawnUnitsModCache = scr_globaltile_generation_get("spawnUnitsModifier");
    
    if (__is_undefined(_spawnUnitsModCache))
        scr_globaltile_generation_set("spawnUnitsModifier", _spawnUnitsMod);
    else
        _spawnUnitsMod = _spawnUnitsModCache;
    
    spawnUnitsMod = _spawnUnitsMod;
}

ambushCreateMob = function(arg0, arg1)
{
    repeat (100)
    {
        with (o_player)
        {
            with (scr_enemy_create(x + (irandom_range(4, 6) * choose(26, -26)), y + (irandom_range(4, 6) * choose(26, -26)), arg0, true))
            {
                scr_agred(120);
                arg1--;
            }
        }
        
        if (arg1 <= 0)
            break;
    }
};

sleepAmbush = function(arg0 = 3892, arg1 = 2)
{
    ambushCreateMob(scr_ambush_bandit_pool(arg0), arg1);
};

fillSurfaceMobs = true;
fillSurfaceBirds = true;
var _mobSpawnMap = scr_globaltile_get("NpcSpawnChance");
WolfSpawnMod = 1;
BoarSpawnMod = 1;
DeerSpawnMod = 1;
BisonSpawnMod = 1;
SaigaSpawnMod = 1;
BearSpawnMod = 1;
MooseSpawnMod = 1;
BanditSpawnMod = 1;

if (_mobSpawnMap)
{
    WolfSpawnMod = ds_map_find_value(_mobSpawnMap, "o_wolf");
    BoarSpawnMod = ds_map_find_value(_mobSpawnMap, "o_boar");
    DeerSpawnMod = ds_map_find_value(_mobSpawnMap, "o_deer_w");
    BisonSpawnMod = ds_map_find_value(_mobSpawnMap, "o_bison");
    SaigaSpawnMod = ds_map_find_value(_mobSpawnMap, "o_saiga_w");
    BearSpawnMod = ds_map_find_value(_mobSpawnMap, "o_bear");
    MooseSpawnMod = ds_map_find_value(_mobSpawnMap, "o_moose");
    BanditSpawnMod = ds_map_find_value(_mobSpawnMap, "o_Bandit");
}

Wolf3SpawnChance = 0;
Wolf45SpawnChance = 0;
Bandit23SpawnChance = 0;
Bandit45SpawnChance = 0;
BearSpawnChance = 0;
SquirrelSpawnChance = 0;
HedgehogSpawnChance = 0;
RabbitSpawnChance = 0;
FoxSpawnChance = 0;
Deer13SpawnChance = 0 * DeerSpawnMod;
MooseSpawnChance = 0 * MooseSpawnMod;
BoarSpawnChance = 0 * BoarSpawnMod;
Bison36SpawnChance = 0 * BisonSpawnMod;
SaigaSpawnChance = 0 * SaigaSpawnMod;
Gulon2SpawnChance = 0;
Gulon34SpawnChance = 0;
TrollSpawnChance = 0;
Troll2SpawnChance = 0;

if (global.playerGridX == -4)
    fillSurfaceMobs = false;

needBorderTransition = true;
var _cellsX = room_width div 26;
var _cellsY = room_height div 26;
var _offset = 15;
var _i = -_offset;

while (_i < (_cellsX + _offset))
{
    var _j = -_offset;
    
    while (_j < (_cellsY + _offset))
    {
        if (_i < 0 || _j < 0 || _i >= _cellsX || _j >= _cellsY)
            tile_add(2098, 0, 0, 26, 26, _i * 26, _j * 26, 5);
        
        _j++;
    }
    
    _i++;
}

isPersistent = false;
placelist = __dsDebuggerListCreate();
decallist = __dsDebuggerListCreate();
dominate_biomes_list = __dsDebuggerListCreate();
alarm[6] = 6;
alarm[2] = 2;
alarm[0] = 10;
markerCollisionGrid = __dsDebuggerGridCreate(_cellsX, _cellsY);
randomRoadList = __dsDebuggerListCreate();
randomRoadOutRangeList = __dsDebuggerListCreate();
