var _offsetX = floor(global.cameraX + (global.cameraWidth / 2));
var _offsetY = floor((global.cameraY + global.cameraHeight) - position);
var _borderSpace = 20;
var _borderTop = global.cameraY + _borderSpace;
var _borderBottom = (global.cameraY + global.cameraHeight) - _borderSpace;

for (var _i = 0; _i < creditsPartsListSize; _i++)
{
    var _creditsPartMap = ds_list_find_value(creditsPartsList, _i);
    var _creditsPartHeight = ds_map_find_value(_creditsPartMap, "height");
    var _creditsPartSpaceHeight = ds_map_find_value(_creditsPartMap, "spaceHeight");
    var _creditsPartAlpha = scr_inBoundsPercentY(_offsetY, _creditsPartHeight, _borderTop, _borderBottom);
    
    if (_creditsPartAlpha > 0)
        scr_creditsDrawPart(_creditsPartMap, _offsetX, _offsetY, _creditsPartAlpha);
    
    _offsetY += (_creditsPartHeight + _creditsPartSpaceHeight);
    
    if (_offsetY > (global.cameraY + global.cameraHeight))
        break;
}

position = scr_approach(position, height + global.cameraHeight, positionSpeed);

if (position >= (height + global.cameraHeight))
{
    visible = false;
    event_user(0);
}
