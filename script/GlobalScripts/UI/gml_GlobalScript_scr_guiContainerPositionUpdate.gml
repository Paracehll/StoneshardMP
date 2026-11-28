function scr_guiContainerPositionUpdate(arg0)
{
    with (arg0)
    {
        var _containerX = x + guiChildrenOffsetLeft;
        var _containerY = y + guiChildrenOffsetTop;
        
        for (var _i = 0; _i < guiChildrenCount; _i++)
        {
            with (ds_list_find_value(guiChildrenList, _i))
            {
                var _precision = guiPositionPrecision * global.cameraScale;
                var _x = (_containerX + guiLayoutOffsetX + guiPositionOffsetLeft) * _precision;
                var _y = (_containerY + guiLayoutOffsetY + guiPositionOffsetTop) * _precision;
                x = (sign(_x) * floor(abs(_x) + 0.5)) / _precision;
                y = (sign(_y) * floor(abs(_y) + 0.5)) / _precision;
                
                if (guiVisible)
                {
                    scr_guiVisibleAreaBordersUpdate(id);
                    visible = scr_isInBoundsBBox(guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom);
                }
                
                if (guiType == 0)
                {
                    if (guiChildrenCount)
                        scr_guiContainerPositionUpdate(id);
                }
            }
        }
        
        guiPositionUpdate = false;
    }
}
