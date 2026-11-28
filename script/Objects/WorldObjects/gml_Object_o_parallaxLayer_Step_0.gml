var _initHeight = 384;
var _offsetY = global.cameraHeight - _initHeight;
x = lerp(x, global.cameraX + xstart + (mouse_x * multiplier), 0.1);
y = lerp(y, global.cameraY + ystart + _offsetY + (mouse_y * multiplier), 0.1);
