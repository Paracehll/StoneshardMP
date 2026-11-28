event_inherited();
depth = -12100;
scr_stop_player();
instance_destroy(o_gui_context);
audio_play_sound(snd_ui_open_window_st, 1, 0);
scr_characterMenuClose();

with (o_modificatorsMenu)
{
    cookingMenuActive = true;
    event_user(1);
}

with (o_inventory)
    event_user(1);

scr_escapeButtonListAdd();

if (!global.resolutionHigh)
{
    with (o_container_parent)
        event_user(15);
}

with (o_abilities)
    scr_guiInteractiveEventPerform(id, 23);

with (o_button)
    scr_guiInteractiveEventPerform(id, 1);

parent = -4;
contentType = 4769;
item_array = [];
leftContainerX = adaptiveOffsetX;
leftContainerY = adaptiveOffsetY;
leftContainerWidth = 101;
leftContainerHeight = 275;
rightContainerX = adaptiveOffsetX + 125;
rightContainerY = leftContainerY;
rightContainerWidth = 148;
rightContainerHeight = 275;
rightContainerBG = 9502;
canCraft = false;
workbench = false;
scr_guiSizeUpdate(id, sprite_width, sprite_height);
scr_adaptiveMenusPositionUpdate();
inventoryCategories = -4;
mask = scr_guiCreateSimple(id, 1550, depth - 5);

with (mask)
{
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

blockGUI = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850, depth + 1);
scrollbarContainer = scr_guiCreateContainer(id, 85, depth - 10, leftContainerX + leftContainerWidth + 2, leftContainerY + 13);
scrollbarMask = scr_guiCreateSimple(id, 6836, depth, leftContainerX, leftContainerY);
scrollbar = scr_guiCreateInteractive(scrollbarContainer, 2963, depth - 10);
scrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 10, leftContainerX + leftContainerWidth + 3, leftContainerY + 2);
scrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 10, leftContainerX + leftContainerWidth + 3, leftContainerY + 264);

with (scrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 249;
}

with (scrollbarMask)
{
    image_xscale = 115;
    image_yscale = 275;
}

with (scrollbar)
{
    areaHeight = 275;
    trackHeight = 247;
    scrollbarUP = other.scrollbarUP;
    scrollbarDOWN = other.scrollbarDOWN;
    mask = other.scrollbarMask;
}

with (scrollbarUP)
    scrollbar = other.scrollbar;

with (scrollbarDOWN)
    scrollbar = other.scrollbar;

leftContainer = scr_guiCreateContainer(id, 85, depth - 1, leftContainerX, leftContainerY, 2, -4, scrollbar);
scr_guiContainerVisibleAreaUpdate(leftContainer, leftContainerWidth, leftContainerHeight);
scr_guiContainerChildrenSpaceUpdate(leftContainer, 0, 5);
scr_guiContainerSpaceUpdate(leftContainer, 2, 2, 2, 2);
rightContainer = scr_guiCreateContainer(id, 85, depth - 1, rightContainerX, rightContainerY);
itemsContainer = scr_guiCreateContainer(id, 85, depth - 1, rightContainerX, rightContainerY);
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 10, 317, 3);
event_user(13);
event_user(14);
