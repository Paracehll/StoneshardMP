function scr_globalmapMarkCreate(arg0, arg1, arg2, arg3, arg4, arg5 = 0, arg6 = 0)
{
    var _mark = -4;
    
    with (o_globalmap)
    {
        var _offsetLeft = ((arg3 * 52) + arg5) * global.glmapScale;
        var _offsetTop = ((arg4 * 52) + arg6) * global.glmapScale;
        _mark = scr_guiCreateSimple(marksContainer, arg0, 0, _offsetLeft, _offsetTop);
        
        with (_mark)
        {
            sprite_index = arg1;
            image_index = arg2;
            gridX = arg3;
            gridY = arg4;
            scr_guiSizeUpdate(id, sprite_width, sprite_height);
        }
    }
    
    return _mark;
}
