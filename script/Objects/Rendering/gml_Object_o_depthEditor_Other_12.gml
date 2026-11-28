var _instancesArrayLength = array_length(instancesArray);

if (_instancesArrayLength > 0)
{
    var _offsetY = 0;
    var _alpha = (sin(current_time / 250) + 1) * 0.5;
    
    with (instancesArray[currentIndex])
    {
        scr_drawSpriteSolid(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, make_colour_rgb(114, 222, 142), 1 * _alpha, 0.3 * _alpha);
        scr_drawBG(x - 1, y - 1, 3, 3, 0);
        scr_drawBG(x, y, 1, 1, 255);
    }
    
    var _text = "";
    
    for (var _i = 0; _i < _instancesArrayLength; _i++)
    {
        with (instancesArray[_i])
        {
            var _objectName = object_get_name(object_index);
            
            if (_i != 0)
                _text += "\n";
            
            if (_i == other.currentIndex)
                _text += _objectName;
            else
                _text += ("~grs~" + _objectName + "~/~");
        }
    }
    
    __dsDebuggerMapClear(textMap);
    scr_colorTextCreate(textMap, _text, 16777215, 999999);
    var _textWidth = ds_map_find_value(textMap, "width");
    var _textHeight = ds_map_find_value(textMap, "height");
    var _mouseX = mouse_x + 25;
    var _mouseY = mouse_y - (_textHeight / 2);
    scr_drawBG(_mouseX - 1, _mouseY - 1, _textWidth + 2, _textHeight + 2, 0, 0.5);
    scr_colorTextDraw(textMap, _mouseX, _mouseY);
}
