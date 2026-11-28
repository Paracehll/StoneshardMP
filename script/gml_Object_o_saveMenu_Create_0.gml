event_inherited();
depth = -12500;
containerX = adaptiveOffsetX;
containerY = adaptiveOffsetY;
containerWidth = 434;
containerHeight = 282;
scr_escapeButtonListAdd();
scr_guiSizeUpdate(id, sprite_width, sprite_height);
scr_adaptiveMenusPositionUpdate();
mask = scr_guiCreateSimple(id, 4742, depth - 3);

with (mask)
{
    owner = other.id;
    drawTitle = false;
    sprite_index = other.sprite_index;
}

background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);
scrollbarContainer = scr_guiCreateContainer(id, 85, depth, 422 + adaptiveOffsetX, 13 + adaptiveOffsetY);
scrollbarMask = scr_guiCreateSimple(id, 6836, depth, adaptiveOffsetX, adaptiveOffsetY);
scrollbar = scr_guiCreateInteractive(scrollbarContainer, 2963, depth - 4);
scrollbarUP = scr_guiCreateInteractive(id, 6834, depth - 4, 423 + adaptiveOffsetX, 2 + adaptiveOffsetY);
scrollbarDOWN = scr_guiCreateInteractive(id, 6835, depth - 4, 423 + adaptiveOffsetX, 271 + adaptiveOffsetY);

with (scrollbarContainer)
{
    sprite_index = s_point;
    image_xscale = 11;
    image_yscale = 268;
}

with (scrollbarMask)
{
    image_xscale = 434;
    image_yscale = 282;
    scr_guiSizeUpdate(id, image_xscale, image_yscale);
}

with (scrollbar)
{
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

closeButton = scr_adaptiveCloseButtonCreate(id, depth - 4, 479, 3);
var _slotsContainer = scr_guiCreateContainer(id, 85, depth, containerX, containerY, 2, -4, scrollbar);
scr_guiContainerSpaceUpdate(_slotsContainer, 6, 6, 6, 6);
scr_guiContainerChildrenSpaceUpdate(_slotsContainer, 0, 6);
scr_guiContainerVisibleAreaUpdate(_slotsContainer, containerWidth, containerHeight);
var _slotsOrderList = scr_slotsGetOrderList();
var _slotsOrderListSize = ds_list_size(_slotsOrderList);
var _slotFirst = true;

for (var _i = 0; _i < _slotsOrderListSize; _i++)
{
    var _slotDirName = ds_list_find_value(_slotsOrderList, _i);
    
    if (0 && !scr_slotIsPrologue(_slotDirName))
        continue;
    
    var _slotContainer = scr_guiCreateContainer(_slotsContainer, 85, depth - 1, 0, 0, 2);
    var _header = scr_guiCreateContainer(_slotContainer, 4744, depth - 1, 0, 0);
    var _savesContainer = scr_guiCreateContainer(_slotContainer, 85, depth - 1, 0, 0, 2);
    scr_guiContainerChildrenSpaceUpdate(_slotContainer, 0, 1);
    scr_guiContainerChildrenSpaceUpdate(_savesContainer, 0, 1);
    scr_guiNameUpdate(_slotContainer, "slotContainer #" + string(_i));
    scr_guiNameUpdate(_savesContainer, "savesContainer #" + string(_i));
    
    with (_header)
    {
        slotDirName = _slotDirName;
        menu = other.id;
        slotsContainer = _slotsContainer;
        savesContainer = _savesContainer;
        event_user(15);
        
        if (_slotFirst)
        {
            event_user(1);
            _slotFirst = false;
        }
    }
}

_slotsOrderList = __dsDebuggerListDestroy(_slotsOrderList);
audio_play_sound(snd_ui_menu_settings_big_window_st, 4, 0);
