function scr_caravanUpgradeOpen(arg0, arg1 = true)
{
    var _index = ds_list_find_index(global.caravanUpgradesList, arg0);
    
    if (_index == -1)
    {
        if (arg1)
            global.caravanUpgradeKeyLast = arg0;
        
        ds_list_add(global.caravanUpgradesList, arg0);
        scr_caravanUpgradeOpenTrigger(arg0);
        scr_characterStatsUpdateAdd("installedUpgrades", 1);
        scr_caravanUpgradesCheckPimpMyRide();
    }
}
