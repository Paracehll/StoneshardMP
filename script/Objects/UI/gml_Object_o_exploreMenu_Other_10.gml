var _scrollable = false;
var _contentWidth = 169;
var _contentHeight = 0;
render = scr_guiCreateContainer(container, 292, depth - 1);

with (render)
{
    unit = other.unit;
    contentSpaceX = 5;
    contentSpaceY = 2;
    drawAreaWidth = _contentWidth;
    event_user(0);
    _contentHeight = height / surfaceScale;
    
    if (_contentHeight > 303)
    {
        _scrollable = true;
        _contentHeight = 303;
    }
    
    drawAreaHeight = _contentHeight;
}

scr_guiContainerVisibleAreaUpdate(container, _contentWidth, _contentHeight);
var _topPartSprite = -4;
var _middlePartSprite = -4;
var _bottomPartSprite = -4;

if (_scrollable)
{
    _topPartSprite = scr_adaptiveMenusGetSprite(16175);
    _middlePartSprite = scr_adaptiveMenusGetSprite(10887);
    _bottomPartSprite = scr_adaptiveMenusGetSprite(13711);
}
else
{
    _topPartSprite = scr_adaptiveMenusGetSprite(7089);
    _middlePartSprite = scr_adaptiveMenusGetSprite(16494);
    _bottomPartSprite = scr_adaptiveMenusGetSprite(16160);
}

var _topPartSpriteWidth = sprite_get_width(_topPartSprite);
var _middlePartSpriteWidth = sprite_get_width(_middlePartSprite);
var _bottomPartSpriteWidth = sprite_get_width(_bottomPartSprite);
var _topPartSpriteHeight = sprite_get_height(_topPartSprite);
var _middlePartSpriteHeight = max(0, _contentHeight - 70);
var _bottomPartSpriteHeight = sprite_get_height(_bottomPartSprite);

with (mask)
{
    topPartSprite = _topPartSprite;
    topPartSpriteWidth = _topPartSpriteWidth;
    topPartSpriteHeight = _topPartSpriteHeight;
    middlePartSprite = _middlePartSprite;
    middlePartSpriteWidth = _middlePartSpriteWidth;
    middlePartSpriteHeight = _middlePartSpriteHeight;
    bottomPartSprite = _bottomPartSprite;
    bottomPartSpriteWidth = _bottomPartSpriteWidth;
    bottomPartSpriteHeight = _bottomPartSpriteHeight;
}

image_xscale = _topPartSpriteWidth;
image_yscale = _topPartSpriteHeight + _middlePartSpriteHeight + _bottomPartSpriteHeight;
scr_guiSizeUpdate(id, image_xscale, image_yscale);
scr_adaptiveMenusPositionUpdate();

with (scrollbarMask)
{
    image_xscale = _contentWidth + (18 * _scrollable);
    image_yscale = 70 + _middlePartSpriteHeight;
}

with (scrollbar)
{
    areaHeight = _contentHeight;
    trackHeight = 38 + _middlePartSpriteHeight;
}

with (scrollbarContainer)
{
    image_xscale = 11;
    image_yscale = 40 + _middlePartSpriteHeight;
}

scr_guiLayoutOffsetUpdate(scrollbarDOWN, adaptiveOffsetX + 174, adaptiveOffsetY + _middlePartSpriteHeight + 57);
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 4, 192 + (18 * _scrollable), 3);
