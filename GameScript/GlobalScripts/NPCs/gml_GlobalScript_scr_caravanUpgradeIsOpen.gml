function scr_caravanUpgradeIsOpen(arg0)
{
    return (0 || global.playerGridX == -4) ? false : (ds_list_find_index(global.caravanUpgradesList, arg0) != -1);
}
