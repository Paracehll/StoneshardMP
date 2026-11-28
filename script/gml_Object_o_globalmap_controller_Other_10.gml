chanceToStartAlive = 0.14;
deathLimit = 3;
birthLimit = 4;
numberOfSteps = 3;
step = 3;
width = global.worldWidth;
height = global.worldHeight;
spawnChance = __dsDebuggerGridCreate(width, height);
forestClaster = 20;
var ch = 0;
var localStep = 0;
var _y = height - 7;

while (_y > 0)
{
    if (localStep == step)
    {
        localStep = 0;
        ch += 0.04;
    }
    else
    {
        localStep++;
    }
    
    for (var _x = 0; _x < width; _x++)
        ds_grid_set(spawnChance, _x, _y, ch);
    
    _y--;
}

forestGrid = generateForestMap();

repeat (forestClaster)
{
    var _width = ds_grid_width(global.terrainGrid);
    var _height = ds_grid_height(global.terrainGrid);
    var _size = 3;
    var _border = 2;
    var badTry = 0;
    var _clasterX = irandom_range(_size + 1 + _border, _width - _size - 1 - _border);
    var _clasterY = irandom_range(_size + 1 + _border, _height - _size - 1 - _border);
    
    while (ds_grid_get_disk_max(forestGrid, _clasterX, _clasterY, _size + _border) != 0)
    {
        _clasterX = irandom_range(_size + 1 + _border, _width - _size - 1 - _border);
        _clasterY = irandom_range(_size + 1 + _border, _height - _size - 1 - _border);
        
        if (badTry > 3)
        {
            if (_size > 1)
            {
                _size -= 1;
                badTry = 0;
            }
            else if (badTry > 20)
            {
                _size = 0;
                break;
            }
        }
        
        badTry++;
    }
    
    if (_size > 0)
        ds_grid_set_disk(forestGrid, _clasterX, _clasterY, _size, 1);
}

BypassTheMap(function(arg0, arg1)
{
    var customWeight = ds_grid_get(customTreeWeight, arg0, arg1);
    
    if (customWeight == 3)
        ds_grid_set(forestGrid, arg0, arg1, false);
    
    if (customWeight == 6)
        ds_grid_set(forestGrid, arg0, arg1, true);
    
    if (ds_grid_get(forestGrid, arg0, arg1) && CanSetForest(arg0, arg1))
        ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest", UnknownEnum.Value_3);
    else
        ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest", UnknownEnum.Value_0);
});
ds_grid_clear(forestGrid, 0);
BypassTheMap(function(arg0, arg1)
{
    var trueWeight = scr_glmap_getRawIndex(arg0, arg1, "Forest", UnknownEnum.Value_3);
    
    if (trueWeight != 15)
        SetWeightOffset(arg0, arg1);
});
BypassTheMap(function(arg0, arg1)
{
    var customWeight = ds_grid_get(customTreeWeight, arg0, arg1);
    var weightOffset;
    
    switch (customWeight)
    {
        case 1:
            weightOffset = -1;
            break;
        
        case 2:
            weightOffset = -2;
            break;
        
        case 4:
            weightOffset = 1;
            break;
        
        case 5:
            weightOffset = 2;
            break;
        
        default:
            weightOffset = 0;
            break;
    }
    
    ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest", ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest") + (ds_grid_get(forestGrid, arg0, arg1) + weightOffset));
    
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest") < UnknownEnum.Value_0)
        ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest", UnknownEnum.Value_0);
    
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest") > UnknownEnum.Value_3)
        ds_map_set(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest", UnknownEnum.Value_3);
});
weightCount = 0;
BypassTheMap(function(arg0, arg1)
{
    if (ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest") > UnknownEnum.Value_0)
        weightCount++;
});
forestGrid = __dsDebuggerGridDestroy(forestGrid);
spawnChance = __dsDebuggerGridDestroy(spawnChance);
__show_debug_message("Forest Weight: " + string(weightCount));

if (weightCount >= 200)
{
    validForest = true;
    var showTime = (current_time - countTime) / 1000;
    countTime = current_time;
    __show_debug_message("Генерация леса:" + string(showTime));
}
else
{
    event_user(0);
}

enum UnknownEnum
{
    Value_0,
    Value_3 = 3
}
