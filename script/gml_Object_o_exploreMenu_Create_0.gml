event_inherited();
depth = -12400;
unit = -4;
mask = scr_guiCreateSimple(id, 2356, depth - 3);
blockGUI = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);
background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);
scrollbarContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX + 173, adaptiveOffsetY + 15);
scrollbarMask = scr_guiCreateSimple(id, 6836, depth, adaptiveOffsetX, adaptiveOffsetY);
scrollbar = scr_guiCreateInteractive(scrollbarContainer, 2963, depth - 4);
scrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 4, adaptiveOffsetX + 174, adaptiveOffsetY + 4);
scrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 4, adaptiveOffsetX + 174, adaptiveOffsetY);

with (scrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 0;
    image_yscale = 0;
}

with (scrollbar)
{
    scrollbarUP = other.scrollbarUP;
    scrollbarDOWN = other.scrollbarDOWN;
    mask = other.scrollbarMask;
}

with (scrollbarUP)
    scrollbar = other.scrollbar;

with (scrollbarDOWN)
    scrollbar = other.scrollbar;

container = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY, 2, -4, scrollbar);

with (o_inv_slot)
    can_pick = false;

with (o_floor_target)
    can_move = false;

with (o_modificatorsMenu)
{
    exploreMenuActive = true;
    event_user(1);
}

scr_escapeButtonListAdd();
scr_stop_player();
