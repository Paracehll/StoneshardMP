alarm[2] = 8;
alarm[0] = 1;
target = -4;
targetX = -4;
targetY = -4;
targetObject = 7036;
isTargetFromCollision = false;
placelist = [0, 0];
scr_normalizeTileObject();
var _x1 = x div 26;
var _y1 = y div 26;
var _x2 = _x1 + (sprite_width div 26);
var _y2 = _y1 + (sprite_height div 26);
var _width = room_width div 26;
var _height = room_height div 26;
_x1 = clamp(_x1, 0, _width - 1);
_y1 = clamp(_y1, 0, _height - 1);
_x2 = clamp(_x2, 0, _width - 1);
_y2 = clamp(_y2, 0, _height - 1);

for (var i = _x1; i < _x2; i++)
{
    for (var j = _y1; j < _y2; j++)
    {
        if (i == _x1 && j == _y1)
            continue;
        
        array_push(placelist, i - _x1, j - _y1);
    }
}
