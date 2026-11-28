BypassTheMap(function(arg0, arg1)
{
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var mountWeight = scr_glmap_getRawIndex(arg0, arg1, "Biome", "Mount", true);
    
    if (mountWeight > 0)
    {
        var biome = ds_map_find_value(glTile, "Biome");
        var class = "";
        
        switch (mountWeight)
        {
            case 16:
            case 20:
            case 144:
            case 148:
                switch (biome)
                {
                    case "Steppe":
                        class = "East_Steppe";
                        break;
                    
                    default:
                        class = "East_Mid";
                        break;
                }
                
                break;
            
            case 2:
            case 3:
            case 6:
            case 7:
                switch (biome)
                {
                    case "Steppe":
                        class = "North_Steppe";
                        break;
                    
                    default:
                        class = "North_Mid";
                        break;
                }
                
                break;
            
            case 22:
            case 23:
            case 151:
            case 150:
                switch (biome)
                {
                    case "Steppe":
                        class = "NorthEast_Steppe";
                        break;
                    
                    default:
                        class = "NorthEast_Mid";
                        break;
                }
                
                break;
                break;
            
            case 4:
                switch (biome)
                {
                    case "Steppe":
                        class = "NorthEastOutside_Steppe";
                        break;
                    
                    default:
                        class = "NorthEastOutside_Mid";
                        break;
                }
                
                break;
            
            case 11:
            case 15:
            case 43:
            case 47:
                switch (biome)
                {
                    case "Steppe":
                        class = "NorthWest_Steppe";
                        break;
                    
                    default:
                        class = "NorthWest_Mid";
                        break;
                }
                
                break;
            
            case 1:
                switch (biome)
                {
                    case "Steppe":
                        class = "NorthWestOutside_Steppe";
                        break;
                    
                    default:
                        class = "NorthWestOutside_Mid";
                        break;
                }
                
                break;
            
            case 64:
            case 96:
            case 192:
            case 224:
                switch (biome)
                {
                    case "Steppe":
                        class = "South_Steppe";
                        break;
                    
                    default:
                        class = "South_Mid";
                        break;
                }
                
                break;
            
            case 208:
            case 212:
            case 240:
            case 244:
                switch (biome)
                {
                    case "Steppe":
                        class = "SouthEast_Steppe";
                        break;
                    
                    default:
                        class = "SouthEast_Mid";
                        break;
                }
                
                break;
            
            case 128:
                switch (biome)
                {
                    case "Steppe":
                        class = "SouthEastOutside_Steppe";
                        break;
                    
                    default:
                        class = "SouthEastOutside_Mid";
                        break;
                }
                
                break;
            
            case 104:
            case 105:
            case 232:
            case 233:
                switch (biome)
                {
                    case "Steppe":
                        class = "SouthWest_Steppe";
                        break;
                    
                    default:
                        class = "SouthWest_Mid";
                        break;
                }
                
                break;
            
            case 32:
                switch (biome)
                {
                    case "Steppe":
                        class = "SouthWestOutside_Steppe";
                        break;
                    
                    default:
                        class = "SouthWestOutside_Mid";
                        break;
                }
                
                break;
            
            case 8:
            case 9:
            case 40:
            case 41:
                switch (biome)
                {
                    case "Steppe":
                        class = "West_Steppe";
                        break;
                    
                    default:
                        class = "West_Mid";
                        break;
                }
                
                break;
        }
        
        ds_map_set(glTile, "MountDirection", class);
    }
    
    var _exception = false;
    
    if (ds_map_find_value(glTile, "Location") == "BridgeCamp" || ds_map_find_value(glTile, "Location") == "CoalBurners")
        _exception = true;
    
    if (scr_glmap_hasWater(arg0, arg1))
    {
        if (array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_0) == "River" && ds_map_find_value(glTile, "Type") == "Wild" && !_exception)
        {
            var riverIndex = scr_glmap_findRiverTile(arg0, arg1);
            var _room;
            
            switch (riverIndex)
            {
                case 0:
                    _room = 185;
                    break;
                
                case 1:
                    _room = 293;
                    break;
                
                case 2:
                    _room = 298;
                    break;
                
                case 3:
                    _room = 296;
                    break;
                
                case 4:
                    _room = 294;
                    break;
                
                case 5:
                    _room = 295;
                    break;
                
                default:
                    _room = 293;
                    break;
            }
            
            if (arg0 == 22 && arg1 == 31)
                _room = 296;
            
            if (arg0 == 22 && arg1 == 32)
                _room = 354;
            
            if (arg0 == 10 && arg1 == 40)
                _room = 845;
            
            ds_map_set(glTile, "room_type", room_get_name(_room));
        }
    }
});
var showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Реки/горы/зоны:" + string(showTime));
var osbrook = scr_glmap_getLocation("Osbrook");
var mannshire = scr_glmap_getLocation("Mannshire");
var ralph = scr_glmap_getLocation("RoadsideInn");
var willow = scr_glmap_getLocation("RottenWillow");
var brynn = scr_glmap_getLocation("Brynn");
var abadoneSteppe = scr_glmap_getLocation("PlagueVillage");
var abadone = scr_glmap_getLocation("AbandonedHomestead");
var homestead = scr_glmap_getLocation("Homestead");
var lootedHomestead = scr_glmap_getLocation("LootedHomestead");
var vinery = scr_glmap_getLocation("Winery");
var mill = scr_glmap_getLocation("Mill");
var theDrunkenWoodsmanTavern = scr_glmap_getLocation("TheDrunkenWoodsmanTavern");
var brewery = scr_glmap_getLocation("OsbrookBrewery");
var abey = scr_glmap_getLocation("Abbey");
var stables = scr_glmap_getLocation("BrynnSuburbs");
var oldBridge = scr_glmap_getLocation("ruinedbrige01Steppe");
var roadsideTower = scr_glmap_getLocation("RoadsideTower");
var roadsideCemetery = scr_glmap_getLocation("RoadsideCemetery");
var southernOutpost = scr_glmap_getLocation("SouthernOutpost");
var newOrchard = scr_glmap_getLocation("NewOrchard");
var oakenGrove = scr_glmap_getLocation("OakenGrove");
var kendricksHomestead = scr_glmap_getLocation("KendricksHomestead");
var denbrie = scr_glmap_getLocation("Denbrie");
var coalBurners = scr_glmap_getLocation("CoalBurners");
var bridgeCamp = 
{
    x: 10,
    y: 38
};
var middleRoad = 
{
    x: 18,
    y: 12
};
var middleRoadBottom = 
{
    x: 18,
    y: 29
};
var objArray = [7392, 1007, 2454, 3405, 2743, 1130];

for (var i = 0; i < array_length(objArray); i++)
{
    with (objArray[i])
        event_user(1);
}

CreateCollisionRoadTemplate();
BuildRoad(roadsideTower.x, roadsideTower.y + 1, mill.x + 1, mill.y, false, false, true);
BuildRoad(osbrook.x, osbrook.y + 1, theDrunkenWoodsmanTavern.x, theDrunkenWoodsmanTavern.y - 1, false, false, true);
BuildRoad(osbrook.x + 1, osbrook.y, brewery.x - 1, brewery.y, false, false, true);
BuildRoad(osbrook.x - 1, osbrook.y, mill.x, mill.y + 1, false, false, true);
BuildRoad(ralph.x + 1, ralph.y, theDrunkenWoodsmanTavern.x, theDrunkenWoodsmanTavern.y + 1);
BuildRoad(abey.x, abey.y + 1, theDrunkenWoodsmanTavern.x, theDrunkenWoodsmanTavern.y + 1);
BuildRoad(southernOutpost.x, southernOutpost.y - 1, abey.x, abey.y + 1);
BuildRoad(homestead.x, homestead.y - 1, coalBurners.x, coalBurners.y + 1);
BuildRoad(coalBurners.x, coalBurners.y - 1, willow.x + 1, willow.y);
BuildRoad(ralph.x - 1, ralph.y, coalBurners.x, coalBurners.y - 1);
BuildRoad(oakenGrove.x, oakenGrove.y + 1, willow.x - 1, willow.y);
BuildRoad(irandom_range(4, 6), 0, oakenGrove.x - 1, oakenGrove.y);
BuildRoad(abadone.x - 1, abadone.y, oakenGrove.x - 1, oakenGrove.y);
BuildRoad(0, irandom_range(12, 14), abadone.x - 1, abadone.y);
BuildRoad(homestead.x - 1, homestead.y, abadone.x + 1, abadone.y, 8);
BuildRoad(roadsideCemetery.x - 1, roadsideCemetery.y, abadone.x + 1, abadone.y);
BuildRoad(roadsideCemetery.x, roadsideCemetery.y + 1, lootedHomestead.x, lootedHomestead.y - 1);
BuildRoad(homestead.x, homestead.y + 1, lootedHomestead.x, lootedHomestead.y - 1);
BuildRoad(lootedHomestead.x, lootedHomestead.y + 1, abadoneSteppe.x, abadoneSteppe.y - 1);
BuildRoad(homestead.x + 1, homestead.y, abey.x, abey.y + 1);
BuildRoad(middleRoadBottom.x, middleRoadBottom.y, middleRoad.x, middleRoad.y);
BuildRoad(brynn.x - 1, brynn.y, middleRoadBottom.x, middleRoadBottom.y);
BuildRoad(kendricksHomestead.x, kendricksHomestead.y - 1, brynn.x - 1, brynn.y);
BuildRoad(mannshire.x, mannshire.y + 1, vinery.x, vinery.y - 1);
BuildRoad(mannshire.x + 1, mannshire.y, newOrchard.x - 1, newOrchard.y);
BuildRoad(vinery.x, vinery.y + 1, stables.x, stables.y - 1);
BuildRoad(abadoneSteppe.x, abadoneSteppe.y + 1, denbrie.x, denbrie.y - 1);
BuildRoad(denbrie.x, denbrie.y - 1, kendricksHomestead.x, kendricksHomestead.y + 1);
BuildRoad(denbrie.x, denbrie.y - 1, bridgeCamp.x + 1, bridgeCamp.y);
BuildRoad(bridgeCamp.x - 1, bridgeCamp.y, 0, 36);
BuildRoad(brynn.x + 2, brynn.y, oldBridge.x - 1, oldBridge.y);
BuildRoad(oldBridge.x + 1, oldBridge.y, global.worldWidth - 1, irandom_range(37, 38));
BuildRoad(brewery.x + 1, brewery.y, global.worldWidth - 1, 7);
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Дороги:" + string(showTime));
var widthSize = 6;
var heightSize = 6;
zoneWidthMod = ceil(global.worldWidth / widthSize);
zoneHeightMod = ceil(global.worldHeight / heightSize);
var modWidth = widthSize;
var modHeight = heightSize;
global.encounterZone = array_create(zoneWidthMod * zoneHeightMod);
var count = 0;

for (var i = 0; i < zoneWidthMod; i++)
{
    for (var j = 0; j < zoneHeightMod; j++)
    {
        var newX = modWidth * i;
        var newY = modHeight * j;
        var zone = 
        {
            rangeX: new Range(newX, clamp(newX + modWidth, 0, global.worldWidth)),
            rangeY: new Range(newY, clamp(newY + modHeight, 0, global.worldHeight)),
            color: make_color_rgb(irandom(255), irandom(255), irandom(255)),
            number: count,
            road: false,
            river: false,
            forest: UnknownEnum.Value_0,
            biomes: [],
            poi: 0,
            classes: []
        };
        global.encounterZone[count] = zone;
        count++;
    }
}

for (var i = 0; i < array_length(global.encounterZone); i++)
{
    var zone = global.encounterZone[i];
    var minX = zone.rangeX.Min;
    var maxX = zone.rangeX.Max;
    var minY = zone.rangeY.Min;
    var maxY = zone.rangeY.Max;
    
    for (var _zx = minX; _zx < clamp(maxX, 0, global.worldWidth - 1); _zx++)
    {
        for (var _zy = minY; _zy < clamp(maxY, 0, global.worldHeight - 1); _zy++)
        {
            var glTile = ds_grid_get(global.terrainGrid, _zx, _zy);
            
            if (zone.river == false)
            {
                if (array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_0) == "River")
                    zone.river = true;
            }
            
            if (zone.road == false)
            {
                if (array_get(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_0) != "None")
                    zone.road = true;
            }
            
            if (zone.forest < ds_map_find_value(glTile, "Forest"))
                zone.forest = ds_map_find_value(glTile, "Forest");
            
            var _biome = ds_map_find_value(glTile, "Biome");
            var _arrayLen = array_length(zone.biomes);
            
            if (_arrayLen > 0)
            {
                for (var _al = 0; _al < _arrayLen; _al++)
                {
                    if (zone.biomes[_al] == _biome)
                        break;
                    
                    if (_al == (_arrayLen - 1))
                        zone.biomes[_arrayLen] = _biome;
                }
            }
            else
            {
                zone.biomes[_arrayLen] = _biome;
            }
        }
    }
}

tempZoneList = scr_glmap_createChunkArray();
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Генерация зон:" + string(showTime));

if (!AddDungeonInZone("CoalBurners", Bastion07, scr_glmap_createFilter(-3, 0, 0, 0, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("RoadsideTower", ds_unique_object_get("osbrookDungeon", false), scr_glmap_createFilter(-3, 0, 0, 0, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("Mill", Bastion02, scr_glmap_createFilter(-3, 0, 0, 1, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("TheDrunkenWoodsmanTavern", ds_unique_object_get("osbrookDungeon", false), scr_glmap_createFilter(-3, 0, 0, 1, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("OakenGrove", Catacombs05, scr_glmap_createFilter([["Middle", -3], ["Pine", -3]], 0, 0, 1, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("Denbrie", Catacombs04, scr_glmap_createFilter([["Steppe", -3]], 0, 0, 1, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("Denbrie", Bastion04, scr_glmap_createFilter([["Steppe", -3]], 0, 0, 1, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("Winery", Catacombs03, scr_glmap_createFilter([["Steppe", -3]], 0, 0, 1, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("RottenWillow", Crypt03, scr_glmap_createFilter([["Middle", -3], ["Pine", -3]], 0, 0, 1, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("KendricksHomestead", Crypt04, scr_glmap_createFilter([["Steppe", -3]], 0, 0, 1, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("Mannshire", Crypt06, scr_glmap_createFilter([["Steppe", -3]], 0, 0, 1, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("RoadsideCemetery", Crypt07, scr_glmap_createFilter([["Middle", -3], ["Pine", -3]], 0, 0, 1, 0, 0, 0)))
    exit;

if (!AddDungeonInZone("NewOrchard", Bastion03, scr_glmap_createFilter([["Middle", -3], ["Pine", -3]], 0, 0, 1, 0, 0, 0)))
    exit;

BuildRoad(27, 0, roadsideTower.x, roadsideTower.y - 1);
BuildRoad(southernOutpost.x, southernOutpost.y + 1, mannshire.x, mannshire.y - 1);
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("DungeonsInZone:" + string(showTime));
feralDungeonZoneList = scr_glmap_createChunkArray();
RemoveZone(feralDungeonZoneList, osbrook.x, osbrook.y);
RemoveZone(feralDungeonZoneList, mannshire.x, mannshire.y);
RemoveZone(feralDungeonZoneList, brynn.x, brynn.y);

if (!SpawnFerralDungeon())
    exit;

showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("FeralDungeons:" + string(showTime));

if (!SpawnQuestPOI())
    exit;

showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("QuestPOI:" + string(showTime));
ds_map_set(ds_grid_get(global.terrainGrid, 28, 32), "Type", "PointOfInterest");

if (!SpawnPOI())
    exit;

showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("SpawnPOI:" + string(showTime));

for (var _x = 0; _x < (global.worldWidth - 2); _x++)
{
    for (var _y = 0; _y < (global.worldHeight - 2); _y++)
    {
        if (scr_glmap_hasRoad(_x, _y) && ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Type") == "Wild")
        {
            var hasKnot = scr_glmap_hasRoad(_x + 1, _y) && ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y), "Type") == "Wild" && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y), "Road"), UnknownEnum.Value_2) && scr_glmap_hasRoad(_x, _y + 1) && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y + 1), "Road"), UnknownEnum.Value_1) && ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y + 1), "Type") == "Wild" && scr_glmap_hasRoad(_x + 1, _y + 1) && ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y + 1), "Type") == "Wild" && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y + 1), "Road"), UnknownEnum.Value_2) && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y + 1), "Road"), UnknownEnum.Value_1);
            
            if (hasKnot)
            {
                var sw = (scr_glmap_hasRoad(_x - 1, _y) && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_2)) || (scr_glmap_hasRoad(_x, _y - 1) && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_1));
                var se = (scr_glmap_hasRoad(_x + 2, _y) && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 2, _y), "Road"), UnknownEnum.Value_2)) || (scr_glmap_hasRoad(_x + 1, _y - 1) && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y), "Road"), UnknownEnum.Value_1));
                var nw = (scr_glmap_hasRoad(_x - 1, _y + 1) && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y + 1), "Road"), UnknownEnum.Value_2)) || (scr_glmap_hasRoad(_x, _y + 2) && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y + 2), "Road"), UnknownEnum.Value_1));
                var ne = (scr_glmap_hasRoad(_x + 2, _y + 1) && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 2, _y + 1), "Road"), UnknownEnum.Value_2)) || (scr_glmap_hasRoad(_x + 1, _y + 2) && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y + 2), "Road"), UnknownEnum.Value_1));
                
                if (!sw)
                {
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_0, "None");
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_2, false);
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_1, false);
                }
                
                if (!se)
                {
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y), "Road"), UnknownEnum.Value_0, "None");
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y), "Road"), UnknownEnum.Value_2, false);
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y), "Road"), UnknownEnum.Value_1, false);
                }
                
                if (!nw && se)
                {
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y + 1), "Road"), UnknownEnum.Value_0, "None");
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y + 1), "Road"), UnknownEnum.Value_2, false);
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y + 1), "Road"), UnknownEnum.Value_1, false);
                }
                
                if (!ne && sw)
                {
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y + 1), "Road"), UnknownEnum.Value_0, "None");
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y + 1), "Road"), UnknownEnum.Value_2, false);
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y + 1), "Road"), UnknownEnum.Value_1, false);
                }
                
                if (sw && se && nw && ne)
                    array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y + 1), "Road"), UnknownEnum.Value_1, false);
            }
        }
    }
}

for (var _x = 2; _x < (global.worldWidth - 2); _x++)
{
    for (var _y = 2; _y < (global.worldHeight - 2); _y++)
    {
        if (scr_glmap_hasRoad(_x, _y) && ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Type") == "Wild")
        {
            var _roadDestroy = false;
            var _directions = 0;
            _directions = array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_1) + array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_2) + array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y + 1), "Road"), UnknownEnum.Value_1) + array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _x + 1, _y), "Road"), UnknownEnum.Value_2);
            
            if (_directions == 1)
            {
                array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_0, "None");
                array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_1, false);
                array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, _x, _y), "Road"), UnknownEnum.Value_2, false);
            }
        }
    }
}

SpawnRoadEncounter();
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("SpawnRoadEncounter:" + string(showTime));

with (o_globalmap_dungeon)
    event_user(2);

with (o_globalmap_settlement)
    event_user(2);

with (o_globalmap_sattelite)
    event_user(2);

var _riverBandits = [["RiverBanditcamp", array_length(riverBanditcamp)], ["RiverBanditcampSteppe", array_length(riverBanditcampSteppe)]];

if (!SpawnEnemyCamp(_riverBandits))
    exit;

var _monstersAndAnimals = [["GulonDen", 3], ["HarpyNest", 3], ["HornetHive", 3], ["CrawlerBurrow", 3], ["GhoulDen", 3], ["TrollDen", 3], ["BisonHuntingGrounds", 3], ["SaigaHuntingGrounds", 3], ["DeerHuntingGrounds", 3], ["BoarHuntingGrounds", 3], ["BearHuntingGrounds", 3], ["WolfHuntingGrounds", 3], ["MooseHuntingGrounds", 3]];

if (!SpawnEnemyCamp(_monstersAndAnimals))
    exit;

showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("SpawnEnemyCamp(Animals, monsters):" + string(showTime));
SpawnDungeonCamp();
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("SpawnDungeonCamp:" + string(showTime));
var _banditCamps = [["CrawlerBanditcamp", array_length(CrawlerBanditcamp)], ["HiveBanditcamp", array_length(HiveBanditcamp)], ["CommonBanditcamp", 35 - array_length(CrawlerBanditcamp) - array_length(HiveBanditcamp) - array_length(riverBanditcamp) - array_length(riverBanditcampSteppe)]];

if (!SpawnEnemyCamp(_banditCamps))
    exit;

showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("SpawnEnemyCamp(Bandits):" + string(showTime));
SpawnDecorationPOI();
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("SpawnDecorationPOI:" + string(showTime));
BypassTheMap(function(arg0, arg1)
{
    if (scr_glmap_hasRoad(arg0, arg1))
        DrawRoad(arg0, arg1);
});
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Рисуем Дороги:" + string(showTime));
bridgeIndex = -1;
BypassTheMap(function(arg0, arg1)
{
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var _exception = false;
    
    if (ds_map_find_value(glTile, "Location") == "BridgeCamp" || ds_map_find_value(glTile, "Location") == "CoalBurners")
        _exception = true;
    
    if (array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_0) == "River" && scr_glmap_hasRoad(arg0, arg1) && !_exception)
    {
        var riverIndex = scr_glmap_findRiverTile(arg0, arg1);
        var _bridgeArray = ds_map_find_value(global.uniqueElement, "bridges");
        var _bridgeArrayLen = array_length(_bridgeArray);
        var _obj = -4;
        
        do
        {
            if (bridgeIndex < (_bridgeArrayLen - 1))
                bridgeIndex++;
            else
                bridgeIndex = 0;
            
            var _target = _bridgeArray[bridgeIndex];
            
            switch (riverIndex)
            {
                case 14:
                    if (_target[0] != -4 && _target[0].defaultFilter != -4)
                    {
                        if (!IsFreeTile(arg0, arg1, _target[0].defaultFilter))
                            continue;
                    }
                    
                    _obj = _target[0];
                    break;
                
                case 15:
                default:
                    if (_target[1] != -4 && _target[1].defaultFilter != -4)
                    {
                        if (!IsFreeTile(arg0, arg1, _target[1].defaultFilter))
                            continue;
                    }
                    
                    _obj = _target[1];
                    break;
            }
        }
        until (_obj != -4);
        
        var _spriteIndex = _obj.spriteIndex;
        var _room = _obj._room;
        var _imageIndex = _obj.imageIndex;
        var _type = _obj.type;
        var _subtype = _obj.subtype;
        var _class = _obj.class;
        var _location = _obj.location;
        var bridgeType = "Crossing";
        
        if (string_pos("BridgeStone", _location))
            bridgeType = "StoneBridge";
        
        if (string_pos("BridgeWood", _location))
            bridgeType = "WoodBridge";
        
        array_set(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_0, bridgeType);
        ds_map_set(glTile, "Type", _type);
        ds_map_set(glTile, "Subtype", _subtype);
        ds_map_set(glTile, "Class", _class);
        ds_map_set(glTile, "Location", _location);
        ds_map_set(glTile, "room_type", room_get_name(_room));
        scr_glmap_addSprite(arg0 * 52, arg1 * 52, _spriteIndex, UnknownEnum.Value_5, _imageIndex);
    }
});
bridgeIndex = undefined;
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Рисуем Мосты:" + string(showTime));
ds_map_set(ds_grid_get(global.terrainGrid, 28, 32), "Type", "Wild");
array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, 22, 32), "Water"), UnknownEnum.Value_0, "Sea");
ds_map_set(ds_grid_get(global.terrainGrid, 26, 35), "room_type", room_get_name(r_SeaShore_WestBrynn));
event_user(3);

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_5 = 5
}
