var _timer = get_timer();
var _borderLeft = borderLeft;
var _borderTop = borderTop;
var _borderRight = borderRight;
var _borderBottom = borderBottom;
var _deactivatedInstancesList = deactivatedInstancesList;
var _hiddenInstancesList = hiddenInstancesList;

if (checkCullableExists)
{
    with (o_cullingParent)
    {
        if (!variable_instance_exists(id, "culling"))
        {
            culling = 1;
            show_error_message("CULLING VARIABLE NOT FOUND", "OBJECT " + object_get_name(object_index));
        }
    }
    
    checkCullableExists = false;
}

var _i = 0;

repeat (deactivatedInstancesListSize)
{
    var _instance = ds_list_find_value(_deactivatedInstancesList, _i);
    var _isInBounds = _instance.spriteBBoxLeft <= _borderRight && _instance.spriteBBoxTop <= _borderBottom && _instance.spriteBBoxRight >= _borderLeft && _instance.spriteBBoxBottom >= _borderTop;
    
    if (_isInBounds)
    {
        instance_activate_object(_instance);
        ds_list_delete(_deactivatedInstancesList, _i);
    }
    else
    {
        _i++;
    }
}

_i = 0;

repeat (hiddenInstancesListSize)
{
    var _instance = ds_list_find_value(_hiddenInstancesList, _i);
    
    if (!instance_exists(_instance))
    {
        ds_list_delete(_hiddenInstancesList, _i);
    }
    else
    {
        var _isInBounds = _instance.spriteBBoxLeft <= _borderRight && _instance.spriteBBoxTop <= _borderBottom && _instance.spriteBBoxRight >= _borderLeft && _instance.spriteBBoxBottom >= _borderTop;
        
        if (_isInBounds)
        {
            _instance.visible = true;
            ds_list_delete(_hiddenInstancesList, _i);
        }
        else
        {
            _i++;
        }
    }
}

with (o_cullingParent)
{
    if (culling == 0)
        continue;
    
    var _spriteWidth = sprite_width;
    var _spriteHeight = sprite_height;
    var _spriteOffsetX = sprite_xoffset;
    var _spriteOffsetY = sprite_yoffset;
    
    if (image_xscale < 0)
    {
        _spriteWidth *= -1;
        _spriteOffsetX = _spriteWidth + _spriteOffsetX;
    }
    
    if (image_yscale < 0)
    {
        _spriteHeight *= -1;
        _spriteOffsetY = _spriteHeight + _spriteOffsetY;
    }
    
    var _BBoxLeft = x - _spriteOffsetX;
    var _BBoxTop = y - _spriteOffsetY;
    var _BBoxRight = _BBoxLeft + _spriteWidth;
    var _BBoxBottom = _BBoxTop + _spriteHeight;
    var _isInBounds = _BBoxLeft <= _borderRight && _BBoxTop <= _borderBottom && _BBoxRight >= _borderLeft && _BBoxBottom >= _borderTop;
    
    if (!_isInBounds)
    {
        spriteBBoxLeft = _BBoxLeft;
        spriteBBoxTop = _BBoxTop;
        spriteBBoxRight = _BBoxRight;
        spriteBBoxBottom = _BBoxBottom;
        
        if (culling == 1)
        {
            ds_list_add(_deactivatedInstancesList, id);
            instance_deactivate_object_hook(id);
        }
        else
        {
            visible = false;
            ds_list_add(_hiddenInstancesList, id);
        }
    }
}

deactivatedInstancesListSize = ds_list_size(deactivatedInstancesList);
hiddenInstancesListSize = ds_list_size(hiddenInstancesList);
