var _floorTargetCursor = -4;
var _floorTargetCursorIndex = 0;
var _floorTargetCursorFeather = -4;

with (o_floor_target)
{
    var _floorCursorIndex = floor(cursorIndex);
    
    if (_floorCursorIndex >= sprite_get_number(cursor))
    {
        _floorCursorIndex = 0;
        cursorIndex = 0;
    }
    
    if (draw_cursor)
    {
        _floorTargetCursor = cursor;
        _floorTargetCursorIndex = _floorCursorIndex;
        _floorTargetCursorFeather = cursorFeather;
    }
    else
    {
        _floorTargetCursor = 2123;
        _floorTargetCursorIndex = 0;
    }
}

var _blackOverlayExists = false;

with (o_black_overlay)
{
    if (image_alpha == 1)
        _blackOverlayExists = true;
}

if (_blackOverlayExists)
{
    scr_cursorUpdate(2123);
}
else if (_floorTargetCursorFeather == -4)
{
    if (_floorTargetCursor != -4)
        scr_cursorUpdate(_floorTargetCursor, _floorTargetCursorIndex);
    else if (global.cursor == 2123)
        scr_cursorUpdate(2136);
    
    if (!global.nativeCursor)
        draw_cursor_on_gui();
}
else
{
    scr_cursorUpdate(2123);
    draw_cursor_on_gui(_floorTargetCursor, _floorTargetCursorIndex);
    
    if (_floorTargetCursorFeather != 2123)
        scr_cursorFeather(_floorTargetCursorFeather);
}
