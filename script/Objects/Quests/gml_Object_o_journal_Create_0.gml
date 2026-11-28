event_inherited();
depth = -12400;
mode = 0;
tabsArray = [];
active = false;
globalmap = -4;
leftContainerX = 7 + adaptiveOffsetX;
leftContainerY = 29 + adaptiveOffsetY;
leftContainerWidth = 135;
leftContainerHeight = 277;
rightContainerX = 153 + adaptiveOffsetX;
rightContainerY = 29 + adaptiveOffsetY;
rightContainerWidth = 409;
rightContainerHeight = 277;
drawLeftTrackHorizontal = false;
drawLeftTrackVertical = false;
drawRightTrackHorizontal = false;
drawRightTrackVertical = false;
addQuestContaierX = adaptiveOffsetX - 163;
addQuestContaierY = adaptiveOffsetY;
addQuestContainerWidth = 132;
addQuestContainerHeight = sprite_height - 50;
scr_guiSizeUpdate(id, sprite_width, sprite_height);
scr_adaptiveMenusPositionUpdate();
mask = scr_guiCreateSimple(id, 6742, depth - 20);

with (mask)
{
    titleOffsetX = other.adaptiveTitleOffsetX;
    titleOffsetY = other.adaptiveTitleOffsetY;
    sprite_index = other.sprite_index;
}

blockGUI = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850, depth + 1);
background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);
plusButton = -4;
leftScrollbarMask = scr_guiCreateSimple(id, 6836, depth, leftContainerX, leftContainerY);

with (leftScrollbarMask)
{
    image_xscale = 135;
    image_yscale = 277;
}

leftScrollbarHorizontalContainer = scr_guiCreateContainer(id, 85, depth, leftContainerX + leftContainerWidth + 2, leftContainerY + 13);
leftScrollbarHorizontal = scr_guiCreateInteractive(leftScrollbarHorizontalContainer, 1684, depth - 25);
leftScrollbarHorizontalLEFT = scr_guiCreateInteractive(id, 5109, depth - 25, leftContainerX + leftContainerWidth + 3, leftContainerY + 2);
leftScrollbarHorizontalRIGHT = scr_guiCreateInteractive(id, 2367, depth - 25, leftContainerX + leftContainerWidth + 3, leftContainerY + 266);

with (leftScrollbarHorizontalContainer)
{
    sprite_index = s_point;
    image_xscale = 251;
    image_yscale = 11;
}

with (leftScrollbarHorizontal)
{
    areaWidth = 277;
    trackWidth = 249;
    scrollbarLEFT = other.leftScrollbarHorizontalLEFT;
    scrollbarRIGHT = other.leftScrollbarHorizontalRIGHT;
    mask = other.leftScrollbarMask;
}

with (leftScrollbarHorizontalLEFT)
    scrollbar = other.leftScrollbarHorizontal;

with (leftScrollbarHorizontalRIGHT)
    scrollbar = other.leftScrollbarHorizontal;

leftScrollbarVerticalContainer = scr_guiCreateContainer(id, 85, depth, (leftContainerX + leftContainerWidth) - 12, leftContainerY + 13);
leftScrollbarVertical = scr_guiCreateInteractive(leftScrollbarVerticalContainer, 2963, depth - 25);
leftScrollbarVerticalUP = scr_guiCreateInteractive(id, 6834, depth - 25, (leftContainerX + leftContainerWidth) - 11, leftContainerY + 2);
leftScrollbarVerticalDOWN = scr_guiCreateInteractive(id, 6835, depth - 25, (leftContainerX + leftContainerWidth) - 11, leftContainerY + 266);

with (leftScrollbarVerticalContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 251;
}

with (leftScrollbarVertical)
{
    areaHeight = 277;
    trackHeight = 249;
    scrollbarUP = other.leftScrollbarVerticalUP;
    scrollbarDOWN = other.leftScrollbarVerticalDOWN;
    mask = other.leftScrollbarMask;
}

with (leftScrollbarVerticalUP)
    scrollbar = other.leftScrollbarVertical;

with (leftScrollbarVerticalDOWN)
    scrollbar = other.leftScrollbarVertical;

rightScrollbarMask = scr_guiCreateSimple(id, 6836, depth, rightContainerX, rightContainerY);

with (rightScrollbarMask)
{
    image_xscale = 409;
    image_yscale = 277;
}

rightScrollbarHorizontalContainer = scr_guiCreateContainer(id, 85, depth, rightContainerX + 13, (rightContainerY + rightContainerHeight) - 12);
rightScrollbarHorizontal = scr_guiCreateInteractive(rightScrollbarHorizontalContainer, 1684, depth - 25);
rightScrollbarHorizontalLEFT = scr_guiCreateInteractive(id, 5109, depth - 25, rightContainerX + 2, (rightContainerY + rightContainerHeight) - 11);
rightScrollbarHorizontalRIGHT = scr_guiCreateInteractive(id, 2367, depth - 25, (rightContainerX + rightContainerWidth) - 11, (rightContainerY + rightContainerHeight) - 11);

with (rightScrollbarHorizontalContainer)
{
    sprite_index = s_point;
    image_xscale = 383;
    image_yscale = 11;
}

with (rightScrollbarHorizontal)
{
    areaWidth = 409;
    trackWidth = 381;
    scrollbarLEFT = other.rightScrollbarHorizontalLEFT;
    scrollbarRIGHT = other.rightScrollbarHorizontalRIGHT;
    mask = other.rightScrollbarMask;
}

with (rightScrollbarHorizontalLEFT)
    scrollbar = other.rightScrollbarHorizontal;

with (rightScrollbarHorizontalRIGHT)
    scrollbar = other.rightScrollbarHorizontal;

rightScrollbarVerticalContainer = scr_guiCreateContainer(id, 85, depth, (rightContainerX + rightContainerWidth) - 12, rightContainerY + 13);
rightScrollbarVertical = scr_guiCreateInteractive(rightScrollbarVerticalContainer, 2963, depth - 25);
rightScrollbarVerticalUP = scr_guiCreateInteractive(id, 6834, depth - 25, (rightContainerX + rightContainerWidth) - 11, rightContainerY + 2);
rightScrollbarVerticalDOWN = scr_guiCreateInteractive(id, 6835, depth - 25, (rightContainerX + rightContainerWidth) - 11, rightContainerY + 266);

with (rightScrollbarVerticalContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 251;
}

with (rightScrollbarVertical)
{
    areaHeight = 277;
    trackHeight = 249;
    scrollbarUP = other.rightScrollbarVerticalUP;
    scrollbarDOWN = other.rightScrollbarVerticalDOWN;
    mask = other.rightScrollbarMask;
}

with (rightScrollbarVerticalUP)
    scrollbar = other.rightScrollbarVertical;

with (rightScrollbarVerticalDOWN)
    scrollbar = other.rightScrollbarVertical;

if (global.debugQuest)
{
    debugScrollbarContainer = scr_guiCreateContainer(id, 85, depth, (addQuestContaierX + addQuestContainerWidth) - 6, addQuestContaierY - 12);
    debugScrollbarMask = scr_guiCreateSimple(id, 6836, depth, addQuestContaierX, addQuestContaierY - 22);
    debugScrollbar = scr_guiCreateInteractive(debugScrollbarContainer, 2963, depth - 25);
    debugScrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 25, (addQuestContaierX + addQuestContainerWidth) - 5, addQuestContaierY - 21);
    debugScrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 25, (addQuestContaierX + addQuestContainerWidth) - 5, addQuestContaierY + 326);
    
    with (debugScrollbarContainer)
    {
        sprite_index = s_point;
        image_xscale = 11;
        image_yscale = 358;
    }
    
    with (debugScrollbarMask)
    {
        image_xscale = 122;
        image_yscale = 358;
    }
    
    with (debugScrollbar)
    {
        areaHeight = 358;
        trackHeight = 336;
        scrollbarUP = other.debugScrollbarUP;
        scrollbarDOWN = other.debugScrollbarDOWN;
        mask = other.debugScrollbarMask;
    }
    
    with (debugScrollbarUP)
        scrollbar = other.debugScrollbar;
    
    with (debugScrollbarDOWN)
        scrollbar = other.debugScrollbar;
}

leftContainer = scr_guiCreateContainer(id, 85, depth - 15, leftContainerX, leftContainerY, 2, leftScrollbarHorizontal, leftScrollbarVertical);
rightContainer = scr_guiCreateContainer(id, 85, depth - 15, rightContainerX, rightContainerY, 2, rightScrollbarHorizontal, rightScrollbarVertical);

if (global.debugQuest)
    addQuestLeftContainer = scr_guiCreateContainer(id, 85, depth - 15, addQuestContaierX, addQuestContaierY, 2, -4, debugScrollbar);

closeButton = scr_adaptiveCloseButtonCreate(id, depth - 25, 598, 3);
