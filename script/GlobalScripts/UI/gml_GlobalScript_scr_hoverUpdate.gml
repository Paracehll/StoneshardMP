function scr_hoverUpdate(arg0, arg1)
{
    with (arg0)
    {
        var _placementsArrayLength = array_length(arg1);
        var _x = -15000;
        var _y = -15000;
        var _sideX = -4;
        var _sideY = -4;
        var _overflowWidth = 999999;
        var _overflowHeight = 999999;
        var _parentX = scr_guiScreenInstanceX(parent, 0, false);
        var _parentY = scr_guiScreenInstanceY(parent, 0, false);
        var _parentWidth = parent.sprite_width;
        var _parentHeight = parent.sprite_height;
        var _tierWidth = tierWidth / surfaceScale;
        var _tierHeight = tierHeight / surfaceScale;
        var _headerWidth = headerWidth / surfaceScale;
        var _headerHeight = headerHeight / surfaceScale;
        var _tierOffsetX = 0;
        var _tierOffsetY = (_headerHeight > 0) ? 0 : (_tierHeight * -1);
        var _contentWidth = contentRender.guiWidth;
        var _contentHeight = contentRender.guiHeight + _headerHeight;
        
        for (var _i = 0; _i < _placementsArrayLength; _i += 4)
        {
            var _targetSideX = arg1[_i];
            var _targetSideY = arg1[_i + 1];
            var _targetOffsetX = arg1[_i + 2];
            var _targetOffsetY = arg1[_i + 3];
            var _targetX = scr_hoverCalculateOffsetX(id, _parentX, _parentWidth, _contentWidth, _targetSideX, _targetOffsetX);
            var _targetY = scr_hoverCalculateOffsetY(id, _parentY, _parentHeight, _contentHeight, _targetSideY, _targetOffsetY);
            var _targetOverflowWidth = scr_hoverCalculateOverflowWidth(_parentX, _targetX, _contentWidth, _targetSideX, _targetOffsetX);
            var _targetOverflowHeight = scr_hoverCalculateOverflowHeight(_parentY, _targetY, _contentHeight, _targetSideY, _targetOffsetY);
            
            if (_targetOverflowWidth < _overflowWidth || _targetOverflowHeight < _overflowHeight)
            {
                _sideX = _targetSideX;
                _sideY = _targetSideY;
                _x = _targetX;
                _y = _targetY;
                _overflowWidth = _targetOverflowWidth;
                _overflowHeight = _targetOverflowHeight;
                
                if (_overflowWidth == 0 && _overflowHeight == 0)
                    break;
            }
        }
        
        x = scr_guiPositionNormalize(-5000 + _x + _tierOffsetX, guiPositionPrecision);
        y = scr_guiPositionNormalize(-5000 + _y + _tierOffsetY, guiPositionPrecision);
        
        if (overflowWidth != _overflowWidth || overflowHeight != _overflowHeight)
        {
            overflowWidth = _overflowWidth;
            overflowHeight = _overflowHeight;
            overflowWidthOffset = 0;
            overflowWidthOffsetMax = overflowWidth;
            overflowHeightOffset = 0;
            overflowHeightOffsetMax = overflowHeight;
            alarm[1] = room_speed;
            alarm[2] = room_speed;
            event_user(0);
        }
    }
}
