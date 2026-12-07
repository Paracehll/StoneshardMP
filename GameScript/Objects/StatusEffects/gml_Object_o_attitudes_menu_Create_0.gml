event_inherited();
active = false;
alarm[0] = 5;
var _attitudesArray = [6387, 6388, 6392, 6393, 2834];
var _attitudesArrayLength = array_length(_attitudesArray);
var _startX = 19;
var _startY = 19;
var _offsetX = 0;
var _offsetY = 0;
var _count = 0;

for (var _i = 0; _i < _attitudesArrayLength; _i++)
{
    var _attitude = _attitudesArray[_i];
    _offsetX = 30 * _i;
    scr_guiCreateInteractive(id, _attitude, depth - 1, _startX + _offsetX, _startY + _offsetY);
}

event_user(2);
