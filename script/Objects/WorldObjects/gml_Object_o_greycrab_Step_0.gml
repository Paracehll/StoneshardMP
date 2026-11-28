var _speed = 1;
var _isMoving = false;

if (tX != x)
{
    x = scr_approach(x, tX, _speed);
    _isMoving = true;
}

if (tY != y)
{
    y = scr_approach(y, tY, _speed);
    _isMoving = true;
}

depth = -y + 10;
image_speed = _isMoving;
