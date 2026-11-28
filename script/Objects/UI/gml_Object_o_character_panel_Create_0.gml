event_inherited();
active = false;
depth = -12100;
scr_character_attributes_create(132 + adaptiveOffsetX, adaptiveOffsetY, 153, depth - 4);
ap = scr_guiCreateInteractive(id, 5873, depth - 50, 38 + adaptiveOffsetX, 34 + adaptiveOffsetY);
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 3, 317, 3);
bottomContainerX = adaptiveOffsetX;
bottomContainerY = 111 + adaptiveOffsetY;
bottomContainerWidth = 269;
bottomContainerHeight = 176;
mask = scr_guiCreateSimple(id, 5865, depth - 2);

with (mask)
{
    title = ds_list_find_value(global.char_text, 1);
    titleOffsetX = other.adaptiveTitleOffsetX;
    titleOffsetY = other.adaptiveTitleOffsetY;
    sprite_index = other.sprite_index;
}

if (global.resolution == "2560x1440")
{
    var _extraSize = 10;
    
    with (scr_guiCreateSimple(id, 931, depth + 1, -_extraSize, -_extraSize))
    {
        sprite_index = s_point;
        image_xscale = 357 + (_extraSize * 2);
        image_yscale = 720 + (_extraSize * 2);
    }
}

scrollbarContainer = scr_guiCreateContainer(id, 85, depth, 273 + adaptiveOffsetX, 122 + adaptiveOffsetY);
scrollbarMask = scr_guiCreateSimple(id, 6836, depth, -2 + adaptiveOffsetX, 109 + adaptiveOffsetY);
scrollbar = scr_guiCreateInteractive(scrollbarContainer, 2963, depth - 3);
scrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 3, 274 + adaptiveOffsetX, 111 + adaptiveOffsetY);
scrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 3, 274 + adaptiveOffsetX, 278 + adaptiveOffsetY);

with (scrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 154;
}

with (scrollbarMask)
{
    image_xscale = 287;
    image_yscale = 180;
}

with (scrollbar)
{
    areaHeight = other.bottomContainerHeight;
    trackHeight = 152;
    scrollbarUP = other.scrollbarUP;
    scrollbarDOWN = other.scrollbarDOWN;
    mask = other.scrollbarMask;
}

with (scrollbarUP)
    scrollbar = other.scrollbar;

with (scrollbarDOWN)
    scrollbar = other.scrollbar;

bottomContainer = scr_guiCreateContainer(id, 5867, depth, bottomContainerX, bottomContainerY);
scr_guiSizeUpdate(bottomContainer, bottomContainerWidth, bottomContainerHeight);

with (bottomContainer)
{
    othersContainer = scr_guiCreateContainer(id, 85, depth);
    paramsContainer = scr_guiCreateContainer(id, 85, depth, 0, 0, 2, -4, other.scrollbar);
}

scr_guiContainerVisibleAreaUpdate(bottomContainer, bottomContainerWidth, bottomContainerHeight);
var _tabsDataArray = [[6833, 0, ds_list_find_value(global.button_hover, 67)], [6834, 1, ds_list_find_value(global.button_hover, 68)], [6835, 2, ds_list_find_value(global.button_hover, 69)], [6836, 3, ds_list_find_value(global.button_hover, 70)]];
var _tabsDataArrayLength = array_length(_tabsDataArray);

for (var _i = 0; _i < _tabsDataArrayLength; _i++)
{
    var _tab = scr_guiCreateInteractive(id, 5868, 0, ((50 * _i) + adaptiveOffsetX) - 3, 86 + adaptiveOffsetY);
    
    with (_tab)
    {
        sprite_index = _tabsDataArray[_i][0];
        index = _tabsDataArray[_i][1];
        simpleHoverText = _tabsDataArray[_i][2];
    }
}
