function scr_inventory_get_right_current()
{
    var _inventoriesArray = scr_inventory_get_right_all();
    var _inventoriesArrayLength = array_length(_inventoriesArray);
    return (_inventoriesArrayLength > 0) ? _inventoriesArray[0] : -4;
}
