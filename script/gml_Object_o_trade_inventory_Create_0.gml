event_inherited();
depth = -12100;

if (!audio_is_playing(snd_ui_open_window_st))
    audio_play_sound(snd_ui_open_window_st, 1, 0);

owner = 5376;
contentType = 4769;
active = true;
bgColor = make_color_rgb(17, 16, 26);
mask = scr_guiCreateSimple(id, 4751, depth - 4);

with (mask)
{
    title = ds_list_find_value(global.inv_text, 19);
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

scrollbarContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX + 273, adaptiveOffsetY + 85);
scrollbarMask = scr_guiCreateSimple(id, 6836, depth, adaptiveOffsetX - 2, adaptiveOffsetY + 71);
scrollbar = scr_guiCreateInteractive(scrollbarContainer, 2963, depth - 5);
scrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 5, adaptiveOffsetX + 274, adaptiveOffsetY + 74);
scrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 5, adaptiveOffsetX + 274, adaptiveOffsetY + 278);

with (scrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 191;
}

with (scrollbarMask)
{
    image_xscale = 287;
    image_yscale = 218;
}

with (scrollbar)
{
    areaHeight = 215;
    trackHeight = 189;
    scrollbarUP = other.scrollbarUP;
    scrollbarDOWN = other.scrollbarDOWN;
    mask = other.scrollbarMask;
    checkInventorySelect = false;
}

with (scrollbarUP)
    scrollbar = other.scrollbar;

with (scrollbarDOWN)
    scrollbar = other.scrollbar;

itemsContainerX = adaptiveOffsetX;
itemsContainerY = adaptiveOffsetY + 72;
itemsContainerWidth = 269;
itemsContainerHeight = 215;
cellsRowSize = 10;
cellsRowHeight = 8;
itemsContainer = scr_guiCreateContainer(id, 85, depth, itemsContainerX, itemsContainerY, 2, -4, scrollbar);
scr_guiContainerVisibleAreaUpdate(itemsContainer, itemsContainerWidth, itemsContainerHeight);
cellsContainer = scr_inventory_container_create(itemsContainer, cellsRowSize);
scr_inventory_container_cells_add(id, cellsContainer, cellsRowHeight, true);
itemsContainerHidden = scr_guiCreateContainer(global.guiBaseContainerHidden, 85);
repairButton = -4;
upgradeButton = -4;
closeButton = scr_adaptiveCloseButtonCreate(id, depth - 5, 317, 3);
block_gui = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);
categoriesContainerX = adaptiveOffsetX + 289;
categoriesContainerY = adaptiveOffsetY + 71;
categoriesContainerOffsetX = (global.resolution == "1280x720" || global.resolution == "1280x800") ? -4 : 0;
categoriesContainerOffsetY = 0;
categoriesContainer = scr_guiCreateContainer(id, 85, depth - 5, 0, 0, 2);
scr_guiContainerChildrenSpaceUpdate(categoriesContainer, 0, -1);

if (scr_caravanStashIsAvailable())
    inventoryCategories = scr_guiCreateContainer(global.guiBaseContainerVisible, 3762, 0, 0, 0, 2);
else
    inventoryCategories = -4;

with (o_inventory)
    event_user(1);

is_start_equipment = false;
is_execute = false;
category = "all";
is_delete = false;
scr_characterMenuClose(true);

with (o_skillmenu)
    event_user(2);

with (o_modificatorsMenu)
{
    tradeMenuActive = true;
    event_user(1);
}

scr_escapeButtonListAdd();

with (o_gui_specials)
{
    if (!is_activate)
        event_user(0);
}

loot_list = __dsDebuggerListCreate();
slot_list = __dsDebuggerListCreate();
item_check = 4769;
