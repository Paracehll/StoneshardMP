gridX = (x div 52) - global.border_tl.x;
gridY = (y div 52) - global.border_tl.y;

if (arrayName != -4)
{
    obj = ds_unique_object_get(arrayName, canRepeat);
    
    if (!__is_undefined(obj))
    {
        locationName = obj[UnknownEnum.Value_0];
        preset = obj[UnknownEnum.Value_1];
    }
}

if (__is_undefined(locationName))
{
    instance_destroy();
    exit;
}

var glTile = ds_grid_get(global.terrainGrid, gridX, gridY);
ds_map_set(glTile, "Type", tileType);
ds_map_set(glTile, "Subtype", tileSubtype);
ds_map_set(glTile, "Class", tileClass);
ds_map_set(glTile, "Location", locationName);

if (preset != -4)
    ds_map_set(glTile, "Preset", room_get_name(preset));

scr_glmap_addLocation(gridX, gridY, tileType, tileSubtype, tileClass, locationName);
event_inherited();

enum UnknownEnum
{
    Value_0,
    Value_1
}
