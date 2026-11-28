event_inherited();
depth = -12500;
title = ds_list_find_value(global.button_hover, 56);
scr_escapeButtonListAdd();
scr_guiSizeUpdate(id, sprite_width, sprite_height);
scr_adaptiveMenusPositionUpdate();
background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);
scrollbarContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX + 422, adaptiveOffsetY + 13);
scrollbarMask = scr_guiCreateSimple(id, 6836, depth, adaptiveOffsetX, adaptiveOffsetY);
scrollbar = scr_guiCreateInteractive(scrollbarContainer, 2963, depth - 1);
scrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 1, adaptiveOffsetX + 423, adaptiveOffsetY + 2);
scrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 1, adaptiveOffsetX + 423, adaptiveOffsetY + 271);

with (scrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 256;
}

with (scrollbarMask)
{
    image_xscale = 434;
    image_yscale = 282;
}

with (scrollbar)
{
    resetReverse = true;
    areaHeight = 282;
    trackHeight = 254;
    scrollbarUP = other.scrollbarUP;
    scrollbarDOWN = other.scrollbarDOWN;
    mask = other.scrollbarMask;
}

with (scrollbarUP)
    scrollbar = other.scrollbar;

with (scrollbarDOWN)
    scrollbar = other.scrollbar;

container = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY, 2, -4, scrollbar);
scr_guiContainerVisibleAreaUpdate(container, 420, 282);
render = scr_guiCreateContainer(container, 3582, depth - 1);

with (render)
{
    drawBottom = true;
    contentSpaceX = 4;
    contentSpaceY = 2;
    drawAreaWidth = 420;
    drawAreaHeight = 282;
    event_user(0);
}

closeButton = scr_adaptiveCloseButtonCreate(id, depth - 3, 479, 3);
