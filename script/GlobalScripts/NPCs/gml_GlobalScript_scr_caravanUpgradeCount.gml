function scr_caravanUpgradeCount(arg0 = false)
{
    return ds_list_size(global.caravanUpgradesList) - (ds_list_size(global.caravanUpgradesBasicList) * arg0);
}

function scr_caravanUpgradeCountOpen(arg0 = true)
{
    var _resultCount = 0;
    var _count = ds_list_size(global.caravanUpgradesList);
    var i = _count - 1;
    
    while (i >= 0)
    {
        var _upgrade = ds_list_find_value(global.caravanUpgradesList, i);
        
        if (scr_caravanUpgradeIsOpen(_upgrade))
            _resultCount++;
        
        i--;
    }
    
    if (arg0)
        _resultCount -= ds_list_size(global.caravanUpgradesBasicList);
    
    return _resultCount;
}
