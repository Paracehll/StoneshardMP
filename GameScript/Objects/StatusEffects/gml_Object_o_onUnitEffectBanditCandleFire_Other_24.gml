event_inherited();
var _ownerIsGround = 1;
var _ownerX = 0;
var _ownerY = 0;
var _ownerScaleX = 1;
var _ownerScaleY = 1;
var _ownerAngle = 0;
var _scaleX = scaleX;
var _scaleY = scaleY;
var _offsetX = 0;
var _offsetY = 0;

with (owner)
{
    _ownerIsGround = isGround;
    _ownerX = stX;
    _ownerY = stY;
    _ownerScaleX = stScaleX;
    _ownerScaleY = stScaleY;
    _ownerAngle = image_angle;
}

_offsetX = (_ownerIsGround == -1) ? 1 : 0;
_offsetY = (_ownerIsGround == -1) ? -19 : -32;

with (light)
{
    x = rotate_x(_ownerX, _offsetX, _offsetY, _ownerScaleX, _ownerScaleY, _ownerAngle);
    y = rotate_y(_ownerY, _offsetX, _offsetY, _ownerScaleX, _ownerScaleY, _ownerAngle);
    image_xscale = abs(image_xscale) * sign(_scaleX * _ownerScaleX);
    image_yscale = abs(image_yscale) * sign(_scaleY * _ownerScaleY);
    image_angle = _ownerAngle;
}
