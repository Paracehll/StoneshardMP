with (o_floor_target)
    can_move = false;

scr_guiCreateInteractive(id, 2830, depth - 1);
size = ds_list_size(context_name) / 2;
image_yscale = size + 1;
var j = 0;

for (var i = 0; i < size; i++)
{
    with (scr_guiCreateInteractive(id, 6740, depth - 1, -38, 12 + (yy * i)))
    {
        interact_id = other.interact_id;
        func = ds_list_find_value(other.context_name, j);
        name = ds_list_find_value(other.context_name, j + 1);
        is_activate = ds_list_find_value(other.context_desc, j);
        simpleHoverText = ds_list_find_value(other.context_desc, j + 1);
        parent = other.id;
        position = i;
        scr_guiSizeUpdate(id, other.width + 5, sprite_height);
        image_xscale = 0;
        image_yscale = 0;
    }
    
    j += 2;
}

var _width = width + 27;
var _height = (size * yy) + 22;
var _borderSpace = 12;
var _mouseOffsetX = -_borderSpace;
var _mouseOffsetY = -_borderSpace;
var _borderLeft = _borderSpace;
var _borderRight = global.cameraWidth - _width - _borderSpace;
var _borderTop = _borderSpace;
var _borderBottom = global.cameraHeight - _borderSpace - _height;
var _rightPosition = startScreenMouseX + _mouseOffsetX;
var _leftPosition = startScreenMouseX - _mouseOffsetX - _width;
var _offsetLeft = (_rightPosition > _borderRight) ? _leftPosition : _rightPosition;
var _offsetTop = clamp(startScreenMouseY + _mouseOffsetY, _borderTop, _borderBottom);
scr_guiLayoutOffsetUpdate(id, _offsetLeft + 49, _offsetTop);
