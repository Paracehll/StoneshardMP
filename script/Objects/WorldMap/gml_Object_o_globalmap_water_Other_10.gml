scr_glmap_addSprite(x, y, sprite_index, UnknownEnum.Value_3, image_index, image_xscale, image_yscale, depth);
var _x = x div 52;
var _y = y div 52;
var _imageIndex = scr_normalizeImageIndex(sprite_index, image_index);
var waterTile;

switch (_imageIndex)
{
    case 0:
    case 3:
    case 9:
    case 13:
        waterTile = ["River", false, true];
        break;
    
    case 1:
    case 4:
    case 7:
    case 11:
        waterTile = ["River", true, false];
        break;
    
    case 5:
        waterTile = ["River", true, true];
        break;
    
    case 2:
    case 6:
    case 8:
    case 10:
    case 12:
    default:
        waterTile = ["River", false, false];
        break;
}

ds_map_set(ds_grid_get(global.terrainGrid, _x, _y), "Water", waterTile);
event_inherited();

enum UnknownEnum
{
    Value_3 = 3
}
