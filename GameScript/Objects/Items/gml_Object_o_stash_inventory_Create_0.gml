var freeChests = 1;

if (global.allow_freestash2 && !scr_caravanUpgradeIsOpen("Chest2"))
{
    ds_list_add(global.caravanUpgradesList, "Chest2");
    freeChests++;
}

if (global.allow_freestash3 && !scr_caravanUpgradeIsOpen("Chest3"))
{
    ds_list_add(global.caravanUpgradesList, "Chest3");
    freeChests++;
}

if (global.allow_freestash4 && !scr_caravanUpgradeIsOpen("Chest4"))
{
    ds_list_add(global.caravanUpgradesList, "Chest4");
    freeChests++;
}

if (freeChests > 1)
    scr_actionsLog("useSkill", [scr_id_get_name(5376), string_ext("~/~~pt~rusty old contacts.~/~ ~epic~{0}~/~ ~pt~chests have been obtained~/~", [string(freeChests)])]);

event_inherited();
depth = -12101;
active = false;
contentType = 4769;
stashList = -4;
stashSprite = -1;
bgColor = make_color_rgb(17, 16, 26);
mask = scr_guiCreateSimple(id, 2732, depth - 4);

with (mask)
{
    title = scr_stringTransform(ds_list_find_value(global.inv_text, 64), true);
    titleOffsetX = other.adaptiveTitleOffsetX;
    titleOffsetY = other.adaptiveTitleOffsetY;
    sprite_index = other.sprite_index;
}

if (global.resolution == "2560x1440")
{
    mask_index = s_empty;
    var _extraSize = 10;
    
    with (scr_guiCreateSimple(id, 931, depth + 1, -_extraSize, -_extraSize))
    {
        sprite_index = s_point;
        image_xscale = 357 + (_extraSize * 2);
        image_yscale = 720 + (_extraSize * 2);
    }
}

scrollbarContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX + 273, adaptiveOffsetY + 56);
scrollbarMask = scr_guiCreateSimple(id, 6836, depth, adaptiveOffsetX - 2, adaptiveOffsetY + 42);
scrollbar = scr_guiCreateInteractive(scrollbarContainer, 2963, depth - 5);
scrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 5, adaptiveOffsetX + 274, adaptiveOffsetY + 45);
scrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 5, adaptiveOffsetX + 274, adaptiveOffsetY + 276);

with (scrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 218;
}

with (scrollbarMask)
{
    image_xscale = 287;
    image_yscale = 245;
}

with (scrollbar)
{
    areaHeight = 242;
    trackHeight = 216;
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
itemsContainerY = adaptiveOffsetY + 43;
itemsContainerWidth = 269;
itemsContainerHeight = 242;
cellsRowSize = 10;
cellsRowHeight = 60;
itemsContainer = scr_guiCreateContainer(id, 85, depth, itemsContainerX, itemsContainerY, 2, -4, scrollbar);
scr_guiContainerVisibleAreaUpdate(itemsContainer, itemsContainerWidth, itemsContainerHeight);
cellsContainer = scr_inventory_container_create(itemsContainer, cellsRowSize);
var _tabsOffsetX = adaptiveOffsetX + 44;
var _tabsOffsetY = adaptiveOffsetY + 18;

with (scr_guiCreateInteractive(id, 4838, depth - 5, _tabsOffsetX, _tabsOffsetY))
{
    stashList = global.caravanStashDataList1;
    event_user(0);
}

stashSprite = 14403;
_tabsOffsetX += 42;

if (scr_caravanUpgradeIsOpen("Chest2"))
{
    with (scr_guiCreateInteractive(id, 4838, depth - 5, _tabsOffsetX, _tabsOffsetY))
        stashList = global.caravanStashDataList2;
    
    stashSprite = 5046;
    _tabsOffsetX += 42;
}

if (scr_caravanUpgradeIsOpen("Chest3"))
{
    with (scr_guiCreateInteractive(id, 4838, depth - 5, _tabsOffsetX, _tabsOffsetY))
        stashList = global.caravanStashDataList3;
    
    stashSprite = 13211;
    _tabsOffsetX += 42;
}

if (scr_caravanUpgradeIsOpen("Chest4"))
{
    with (scr_guiCreateInteractive(id, 4838, depth - 5, _tabsOffsetX, _tabsOffsetY))
        stashList = global.caravanStashDataList4;
    
    stashSprite = 16521;
    _tabsOffsetX += 42;
}

closeButton = scr_adaptiveCloseButtonCreate(id, depth - 5, 317 + (object_index == o_stash_inventory_right), 3);
blockGUI = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850);
sortButton = scr_guiCreateInteractive(id, 2572, depth - 5, adaptiveOffsetX + 269, _tabsOffsetY + 1);
alarm[0] = 1;
