scr_guiContainerChildrenDestroy(id);
var _appearancesArray = scr_caravanAppearancesGet(partKey);
var _appearancesArrayLength = array_length(_appearancesArray);
var _appearanceCurrent = scr_caravanAppearanceGet(partKey);
var _appearanceIdNamePrefix = "N/A";
var _appearanceSpriteNamePrefix = "N/A";
var _placeholdersCount = 0;

switch (partKey)
{
    case "base":
    case "tent":
    case "cart":
        _appearanceIdNamePrefix = "appearance_" + string(partKey) + "_";
        _appearanceSpriteNamePrefix = "s_inv_" + _appearanceIdNamePrefix;
        _placeholdersCount = max(0, 6 - _appearancesArrayLength);
        scr_guiContainerSpaceUpdate(id, 15, 15, 15, 15);
        scr_guiContainerChildrenSpaceUpdate(id, 15, 15);
        break;
    
    case "flag":
        _appearanceIdNamePrefix = partKey + "_";
        _appearanceSpriteNamePrefix = "s_inv_" + _appearanceIdNamePrefix;
        _placeholdersCount = max(0, 12 - _appearancesArrayLength);
        scr_guiContainerSpaceUpdate(id, 16, 16, 16, 16);
        scr_guiContainerChildrenSpaceUpdate(id, 8, 8);
        break;
}

for (var _i = 0; _i < _appearancesArrayLength; _i++)
{
    var _appearanceKey = _appearancesArray[_i];
    var _appearanceCard = scr_journalCaravanAppearanceCardCreate(id, partKey, _appearanceKey, _appearanceIdNamePrefix, _appearanceSpriteNamePrefix);
    
    if (_appearanceCurrent == _appearanceKey)
    {
        with (_appearanceCard)
            active = true;
    }
}

repeat (_placeholdersCount)
    scr_journalCaravanAppearanceCardCreate(id, partKey, "N/A", "N/A", "N/A");
