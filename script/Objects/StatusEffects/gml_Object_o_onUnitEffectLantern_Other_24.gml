event_inherited();
var _ownerX = x;
var _ownerY = y;
var _ownerScaleX = 0;
var _ownerScaleY = 0;
var _ownerAngle = image_angle;
var _scaleX = scaleX;
var _scaleY = scaleY;
var _offsetX = -1;
var _offsetY = 5;
var _highlightVisible = true;

with (owner)
{
    _ownerScaleX = stScaleX;
    _ownerScaleY = stScaleY;
    _ownerAngle += image_angle;
    _ownerAngle *= stScaleX;
}

if (useMask)
{
    var _idName = "N/A";
    
    with (scr_player_equipped_get("N/A", 4780))
        _idName = ds_map_find_value_ext(data, "idName", "N/A");
    
    if (_idName != "N/A" && ds_list_find_index(useMaskExceptionsList, _idName) != -1)
        _highlightVisible = false;
}

with (light)
{
    highlight_visible = _highlightVisible;
    x = rotate_x(_ownerX, _offsetX, _offsetY, _ownerScaleX, _ownerScaleY, _ownerAngle);
    y = rotate_y(_ownerY, _offsetX, _offsetY, _ownerScaleX, _ownerScaleY, _ownerAngle);
    image_xscale = abs(image_xscale) * sign(_scaleX * _ownerScaleX);
    image_yscale = abs(image_yscale) * sign(_scaleY * _ownerScaleY);
}
