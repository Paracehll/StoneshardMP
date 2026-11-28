var _scrolledWidth = clamp(guiVisibleAreaBorderLeft - x, 0, guiWidth);
var _surfaceBorderLeft = surfaceOffsetX;
var _surfaceBorderRight = (_surfaceBorderLeft + (surfaceWidth * drawScale)) - drawAreaWidth;

if (_scrolledWidth <= _surfaceBorderLeft || _scrolledWidth >= _surfaceBorderRight)
{
    var _gapWidth = max(0, ((surfaceWidth * drawScale) - drawAreaWidth) / 2);
    var _surfaceOffsetPreviousX = surfaceOffsetX;
    surfaceOffsetX = clamp(_scrolledWidth - _gapWidth, 0, (width - surfaceWidth) * drawScale);
    
    if (surfaceOffsetX != _surfaceOffsetPreviousX)
    {
        contentX = (contentSpaceX * surfaceScale) - (surfaceOffsetX / drawScale);
        surfaceRedraw = true;
        __show_debug_message("CONTENT X: " + string(contentX) + " OFFSET SCALED: " + string(surfaceOffsetX / drawScale) + " GAP: " + string(_gapWidth) + " SURFACE BORDER LEFT: " + string(surfaceOffsetX) + " SURFACE BORDER RIGHT: " + string(surfaceOffsetX + (surfaceWidth * drawScale)));
    }
}

var _scrolledHeight = clamp(guiVisibleAreaBorderTop - y, 0, guiHeight);
var _surfaceBorderTop = surfaceOffsetY;
var _surfaceBorderBottom = (_surfaceBorderTop + (surfaceHeight * drawScale)) - drawAreaHeight;

if (_scrolledHeight <= _surfaceBorderTop || _scrolledHeight >= _surfaceBorderBottom)
{
    var _gapHeight = max(0, ((surfaceHeight * drawScale) - drawAreaHeight) / 2);
    var _surfaceOffsetPreviousY = surfaceOffsetY;
    surfaceOffsetY = clamp(_scrolledHeight - _gapHeight, 0, (height - surfaceHeight) * drawScale);
    
    if (surfaceOffsetY != _surfaceOffsetPreviousY)
    {
        contentY = (contentSpaceY * surfaceScale) - (surfaceOffsetY / drawScale);
        __show_debug_message("CONTENT Y: " + string(contentY) + " GAP: " + string(_gapHeight) + " SURFACE BORDER TOP: " + string(surfaceOffsetY) + " SURFACE BORDER BOTTOM: " + string(surfaceOffsetY + (surfaceHeight * drawScale)));
        surfaceRedraw = true;
    }
}
