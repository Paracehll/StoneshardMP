event_inherited();
depth = -12400;
leftContainerX = adaptiveOffsetX;
leftContainerY = adaptiveOffsetY;
leftContainerWidth = 135;
leftContainerHeight = 266;
rightContainerX = 159 + adaptiveOffsetX;
rightContainerY = 87 + adaptiveOffsetY;
rightContainerWidth = 261;
rightContainerHeight = 179;
scr_guiSizeUpdate(id, sprite_width, sprite_height);
scr_adaptiveMenusPositionUpdate();
mask = scr_guiCreateSimple(id, 5858, depth - 3);

with (mask)
{
    title = ds_list_find_value(global.button_hover, 76);
    titleOffsetX = other.adaptiveTitleOffsetX + 2;
    titleOffsetY = other.adaptiveTitleOffsetY;
    sprite_index = other.sprite_index;
}

background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);
leftScrollbarContainer = scr_guiCreateContainer(id, 85, depth, 137 + leftContainerX, 13 + leftContainerY);
leftScrollbarMask = scr_guiCreateSimple(id, 6836, depth, leftContainerX, leftContainerY);
leftScrollbar = scr_guiCreateInteractive(leftScrollbarContainer, 2963, depth - 4);
leftScrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 4, 138 + leftContainerX, 2 + leftContainerY);
leftScrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 4, 138 + leftContainerX, 255 + leftContainerY);

with (leftScrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 240;
}

with (leftScrollbarMask)
{
    image_xscale = 149;
    image_yscale = 266;
}

with (leftScrollbar)
{
    areaHeight = 266;
    trackHeight = 238;
    scrollbarUP = other.leftScrollbarUP;
    scrollbarDOWN = other.leftScrollbarDOWN;
    mask = other.leftScrollbarMask;
}

with (leftScrollbarUP)
    scrollbar = other.leftScrollbar;

with (leftScrollbarDOWN)
    scrollbar = other.leftScrollbar;

rightScrollbarContainer = scr_guiCreateContainer(id, 85, depth, 263 + rightContainerX, 13 + rightContainerY);
rightScrollbarMask = scr_guiCreateSimple(id, 6836, depth, rightContainerX, rightContainerY);
rightScrollbar = scr_guiCreateInteractive(rightScrollbarContainer, 2963, depth - 4);
rightScrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 4, 264 + rightContainerX, 2 + rightContainerY);
rightScrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 4, 264 + rightContainerX, 168 + rightContainerY);

with (rightScrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 154;
}

with (rightScrollbarMask)
{
    image_xscale = 275;
    image_yscale = 179;
}

with (rightScrollbar)
{
    areaHeight = 179;
    trackHeight = 151;
    scrollbarUP = other.rightScrollbarUP;
    scrollbarDOWN = other.rightScrollbarDOWN;
    mask = other.rightScrollbarMask;
}

with (rightScrollbarUP)
    scrollbar = other.rightScrollbar;

with (rightScrollbarDOWN)
    scrollbar = other.rightScrollbar;

if (global.resolution == "1280x720" || global.resolution == "1280x800")
{
    buttonDLC = scr_guiCreateInteractive(id, 991, depth - 4, 299, 319);
    buttonAccept = scr_guiCreateInteractive(id, 5862, depth - 4, 415, 319);
}
else
{
    buttonDLC = scr_guiCreateInteractive(id, 991, depth - 4, 315, 331);
    buttonAccept = scr_guiCreateInteractive(id, 5862, depth - 4, 431, 331);
}

perk = scr_guiCreateInteractive(id, 5877, depth - 4, 161 + adaptiveOffsetX, 69 + adaptiveOffsetY);
rightContainer = scr_guiCreateContainer(id, 85, depth, rightContainerX, rightContainerY, 2, -4, rightScrollbar);
scr_guiContainerVisibleAreaUpdate(rightContainer, rightContainerWidth, rightContainerHeight);
descriptionRender = scr_guiCreateContainer(rightContainer, 5863, depth - 1);

with (descriptionRender)
{
    contentSpaceX = 4;
    contentSpaceY = 2;
    drawAreaWidth = other.rightContainerWidth;
    drawAreaHeight = other.rightContainerHeight;
}

leftContainer = scr_guiCreateContainer(id, 85, depth, leftContainerX, leftContainerY, 2, -4, leftScrollbar);
scr_guiContainerSpaceUpdate(leftContainer, 1, 1, 1, 1);
scr_guiContainerChildrenSpaceUpdate(leftContainer, 0, 1);
scr_guiContainerVisibleAreaUpdate(leftContainer, leftContainerWidth, leftContainerHeight);
var _orderArray = ds_map_find_value(global.classesMap, "orderArray");
var _orderArrayLength = array_length(_orderArray) + 1;
var _cardWidth = sprite_get_width(s_charSelectionCard);
var _cardHeight = sprite_get_height(s_charSelectionCard);

for (var _i = 0; _i < _orderArrayLength; _i++)
{
    var _objectKey = "";
    var _disabled = false;
    var _cardFirst = instance_number(o_charSelectionCard) == 0;
    
    if ((_i + 1) != _orderArrayLength)
    {
        _objectKey = _orderArray[_i];
        
        if (_objectKey == "o_verren")
            continue;
    }
    else
    {
        _disabled = true;
    }
    
    var _container = scr_guiCreateContainer(leftContainer, 85, depth);
    scr_guiSizeUpdate(_container, _cardWidth, _cardHeight);
    
    with (scr_guiCreateInteractive(_container, 5860, depth - 1))
    {
        objectKey = _objectKey;
        disabled = _disabled;
        
        if (!disabled)
            scr_guiInteractiveEventUpdate(id, 1);
        
        event_user(15);
        
        if (_cardFirst)
        {
            selected = true;
            event_user(0);
        }
    }
}
