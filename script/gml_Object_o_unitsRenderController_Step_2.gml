var _borderLeft = global.cameraX;
var _borderTop = global.cameraY;
var _borderRight = _borderLeft + global.cameraWidth;
var _borderBottom = _borderTop + global.cameraHeight;

for (var _i = 0; _i < objectsArrayLength; _i++)
    scr_unitRenderVisibleUpdate(objectsArray[_i], _borderLeft, _borderTop, _borderRight, _borderBottom);
