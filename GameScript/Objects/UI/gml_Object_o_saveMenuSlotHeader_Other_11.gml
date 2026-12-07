active = true;
var _savesOrderList = scr_slotSavesGetOrderList(slotDirName);
var _savesOrderListSize = ds_list_size(_savesOrderList);
var _headerID = id;

with (savesContainer)
{
    for (var _i = 0; _i < _savesOrderListSize; _i++)
    {
        with (scr_saveMenuSaveCreate(other.slotDirName, ds_list_find_value(_savesOrderList, _i)))
            header = _headerID;
    }
}

_savesOrderList = __dsDebuggerListDestroy(_savesOrderList);

with (buttonToggle)
    scr_buttonSpriteDataUpdate(12665);
