function scr_camera_drag_get()
{
    var _cameraDrag = false;
    var _globalmapDrag = false;
    
    with (oCamera)
        _cameraDrag = drag || edge;
    
    with (o_globalmap)
        _globalmapDrag = drag || edge;
    
    return _cameraDrag || _globalmapDrag;
}
