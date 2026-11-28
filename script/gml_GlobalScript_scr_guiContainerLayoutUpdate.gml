function scr_guiContainerLayoutUpdate(arg0)
{
    with (arg0)
    {
        var _parentWidth = guiWidth;
        var _parentHeight = guiHeight;
        
        switch (guiLayoutType)
        {
            case 0:
                for (var _i = 0; _i < guiChildrenCount; _i++)
                {
                    with (ds_list_find_value(guiChildrenList, _i))
                    {
                        if (guiType == 0)
                            scr_guiContainerLayoutUpdate(id);
                        
                        guiLayoutOffsetX = guiLayoutOffsetLeft;
                        guiLayoutOffsetY = guiLayoutOffsetTop;
                    }
                }
                
                break;
            
            case 1:
                var _parentSpaceLeft = guiSpaceLeft;
                var _parentSpaceTop = guiSpaceTop;
                var _parentSpaceRight = guiSpaceRight;
                var _parentSpaceBottom = guiSpaceBottom;
                var _parentChildrenSpaceLeft = guiChildrenSpaceLeft;
                var _parentChildrenSpaceTop = guiChildrenSpaceTop;
                var _partWidth = 0;
                var _partHeight = 0;
                var _parentWidthMax = guiWidthMax;
                _parentWidth = 0;
                _parentHeight = 0;
                
                for (var _i = 0; _i < guiChildrenCount; _i++)
                {
                    with (ds_list_find_value(guiChildrenList, _i))
                    {
                        if (guiType == 0)
                            scr_guiContainerLayoutUpdate(id);
                        
                        var _childSpaceLeft = (_partWidth != 0 && guiWidth != 0 && guiHeight != 0) * _parentChildrenSpaceLeft;
                        
                        if ((_partWidth + _childSpaceLeft + guiWidth) > _parentWidthMax)
                        {
                            _parentWidth = max(_parentWidth, _partWidth);
                            _partWidth = 0;
                            _parentHeight += (_partHeight + _parentChildrenSpaceTop);
                            _partHeight = 0;
                            _childSpaceLeft = 0;
                        }
                        
                        _partWidth += _childSpaceLeft;
                        guiLayoutOffsetX = guiLayoutOffsetLeft + _parentSpaceLeft + _partWidth;
                        guiLayoutOffsetY = guiLayoutOffsetTop + _parentSpaceTop + _parentHeight;
                        _partWidth += guiWidth;
                        _partHeight = max(_partHeight, guiHeight);
                    }
                }
                
                _parentWidth = max(_parentWidth, _partWidth);
                _parentHeight += _partHeight;
                _parentWidth += (_parentSpaceLeft + _parentSpaceRight);
                _parentHeight += (_parentSpaceTop + _parentSpaceBottom);
                break;
            
            case 2:
                var _parentSpaceLeft = guiSpaceLeft;
                var _parentSpaceTop = guiSpaceTop;
                var _parentSpaceRight = guiSpaceRight;
                var _parentSpaceBottom = guiSpaceBottom;
                var _parentChildrenSpaceLeft = guiChildrenSpaceLeft;
                var _parentChildrenSpaceTop = guiChildrenSpaceTop;
                var _partWidth = 0;
                var _partHeight = 0;
                var _parentHeightMax = guiHeightMax;
                _parentWidth = 0;
                _parentHeight = 0;
                
                for (var _i = 0; _i < guiChildrenCount; _i++)
                {
                    with (ds_list_find_value(guiChildrenList, _i))
                    {
                        if (guiType == 0)
                            scr_guiContainerLayoutUpdate(id);
                        
                        var _childSpaceTop = (_partHeight != 0 && guiWidth != 0 && guiHeight != 0) * _parentChildrenSpaceTop;
                        
                        if ((_partHeight + _childSpaceTop + guiHeight) > _parentHeightMax)
                        {
                            _parentWidth += (_partWidth + _parentChildrenSpaceLeft);
                            _partWidth = 0;
                            _parentHeight = max(_parentHeight, _partHeight);
                            _partHeight = 0;
                            _childSpaceTop = 0;
                        }
                        
                        _partHeight += _childSpaceTop;
                        guiLayoutOffsetX = guiLayoutOffsetLeft + _parentSpaceLeft + _parentWidth;
                        guiLayoutOffsetY = guiLayoutOffsetTop + _parentSpaceTop + _partHeight;
                        _partWidth = max(_partWidth, guiWidth);
                        _partHeight += guiHeight;
                    }
                }
                
                _parentWidth += _partWidth;
                _parentHeight = max(_parentHeight, _partHeight);
                _parentWidth += (_parentSpaceLeft + _parentSpaceRight);
                _parentHeight += (_parentSpaceTop + _parentSpaceBottom);
                break;
        }
        
        scr_guiSizeUpdate(id, _parentWidth, _parentHeight, false);
        
        with (guiScrollbarHorizontal)
        {
            contentWidth = _parentWidth;
            event_user(0);
        }
        
        with (guiScrollbarVertical)
        {
            contentHeight = _parentHeight;
            event_user(0);
        }
        
        guiLayoutUpdate = false;
    }
}
