event_inherited();
depth = -12500;
rightContainerX = adaptiveOffsetX + 110;
rightContainerY = adaptiveOffsetY;
rightContainerWidth = 310;
rightContainerHeight = 247;

with (o_mainMenuNavContainer)
    active = false;

scr_escapeButtonListAdd();
scr_guiSizeUpdate(id, sprite_width, sprite_height);
scr_adaptiveMenusPositionUpdate();
mask = scr_guiCreateSimple(id, 6777, depth - 10);

with (mask)
{
    title = ds_list_find_value(global.button_hover, 14);
    titleOffsetX = other.adaptiveTitleOffsetX;
    titleOffsetY = other.adaptiveTitleOffsetY;
    sprite_index = other.sprite_index;
}

background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);
scrollbarContainer = scr_guiCreateContainer(id, 85, depth, rightContainerX + rightContainerWidth + 2, rightContainerY + 13);
scrollbarMask = scr_guiCreateSimple(id, 6836, depth, rightContainerX, rightContainerY);
scrollbar = scr_guiCreateInteractive(scrollbarContainer, 2963, depth - 11);
scrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 11, rightContainerX + rightContainerWidth + 3, rightContainerY + 2);
scrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 11, rightContainerX + rightContainerWidth + 3, rightContainerY + 236);

with (scrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 221;
}

with (scrollbarMask)
{
    image_xscale = 324;
    image_yscale = 247;
    scr_guiSizeUpdate(id, image_xscale, image_yscale);
}

with (scrollbar)
{
    areaHeight = 247;
    trackHeight = 219;
    mask = other.scrollbarMask;
    scrollbarUP = other.scrollbarUP;
    scrollbarDOWN = other.scrollbarDOWN;
}

with (scrollbarUP)
    scrollbar = other.scrollbar;

with (scrollbarDOWN)
    scrollbar = other.scrollbar;

rightContainer = scr_guiCreateContainer(id, 85, depth, rightContainerX, rightContainerY, 2, -4, scrollbar);
scr_guiContainerVisibleAreaUpdate(rightContainer, rightContainerWidth, rightContainerHeight);
scr_guiNameUpdate(rightContainer, "settingsRightContainer");
var _tabButtonsArray = [6790, 6792, 6791, 6793, 9669];
array_push(_tabButtonsArray, 9692);
var _tabButtonsArrayLength = array_length(_tabButtonsArray);
var _tabButtonsOffsetY = 26;

for (var _i = 0; _i < _tabButtonsArrayLength; _i++)
{
    var _objectIndex = _tabButtonsArray[_i];
    var _tab = scr_guiCreateInteractive(id, _objectIndex, depth - 11, adaptiveOffsetX + 50, adaptiveOffsetY + 13 + (_tabButtonsOffsetY * _i));
    
    if (_objectIndex == global.settingsMenuTab)
    {
        with (_tab)
            event_user(0);
    }
}

scr_guiCreateInteractive(id, 6798, depth - 11, adaptiveOffsetX + 50, adaptiveOffsetY + 270);
scr_guiCreateInteractive(id, 6794, depth - 11, adaptiveOffsetX + 183, adaptiveOffsetY + 270);
scr_guiCreateInteractive(id, 6795, depth - 11, adaptiveOffsetX + 285, adaptiveOffsetY + 270);
scr_guiCreateInteractive(id, 6796, depth - 11, adaptiveOffsetX + 387, adaptiveOffsetY + 270);
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 11, 479, 3);
