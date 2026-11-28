itemsTextArray = [];
itemsTextArrayLength = 0;

if (is_open)
{
    can_learn = true;
    itemsExist = false;
    requiredUpgradesCount = 0;
    exit;
}

itemsExist = true;

for (var _i = 0; _i < itemsArrayLength; _i += 2)
{
    var _itemID = itemsArray[_i];
    var _itemName = "N/A";
    var _itemCountRequired = itemsArray[_i + 1];
    var _itemCount = min(scr_instance_exists_item(_itemID, "count", false, UnknownEnum.Value_0, "quality", false), _itemCountRequired);
    
    if (_itemCount < _itemCountRequired)
        itemsExist = false;
    
    if (is_string(_itemID))
    {
        _itemName = ds_map_find_value_ext(global.weapon_name, _itemID, "itemKey[" + _itemID + "]");
    }
    else
    {
        _itemID = string_replace(object_get_name(_itemID), "o_inv_", "");
        _itemName = ds_map_find_value_ext(global.consum_name, _itemID, "itemKey[" + _itemID + "]");
    }
    
    if (_itemCountRequired > 1)
        _itemName += (" - " + string(_itemCount) + "/" + string(_itemCountRequired));
    
    array_push(itemsTextArray, _itemName, _itemCount == _itemCountRequired);
}

itemsTextArrayLength = array_length(itemsTextArray);
requiredUpgradesCount = max(requiredUpgradesCount - scr_caravanUpgradeCount(true), 0);

enum UnknownEnum
{
    Value_0
}
