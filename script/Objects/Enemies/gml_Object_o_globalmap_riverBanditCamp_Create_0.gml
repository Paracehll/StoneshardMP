tileType = "PointOfInterest";
tileSubtype = "Camp";
tileClass = "RiverBanditcamp";
canRepeat = false;
arrayName = -4;
locationName = -4;
preset = -4;
gridX = (x div 52) - global.border_tl.x;
gridY = (y div 52) - global.border_tl.y;
var riverIndex = scr_glmap_findRiverTile(gridX, gridY);

switch (riverIndex)
{
    case 0:
        locationName = "RiverBanditcampCamp01";
        preset = 395;
        break;
    
    case 3:
        locationName = "RiverBanditcampCamp02";
        preset = 404;
        break;
    
    case 4:
        locationName = "RiverBanditcampCamp03";
        preset = 403;
        break;
}

npcBoost = -4;
event_inherited();
