var _text = "";
var _depthEquation = instanceDepthGetString(currentInstance);

with (currentInstance)
{
    draw_bbox();
    scr_drawBG(x - 1, y - 1, 3, 3, 0);
    scr_drawBG(x, y, 1, 1, 255);
    _text += (object_get_name(object_index) + "\n");
    _text += _depthEquation;
}

__dsDebuggerMapClear(textMap);
scr_colorTextCreate(textMap, _text, 16777215, 999999);
var _textWidth = ds_map_find_value(textMap, "width");
var _textHeight = ds_map_find_value(textMap, "height");
var _mouseX = mouse_x + 25;
var _mouseY = mouse_y - (_textHeight / 2);
scr_drawBG(_mouseX - 1, _mouseY - 1, _textWidth + 2, _textHeight + 2, 0, 0.5);
scr_colorTextDraw(textMap, _mouseX, _mouseY);
