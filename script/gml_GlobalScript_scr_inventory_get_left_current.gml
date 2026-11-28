function scr_inventory_get_left_current()
{
    var _inventoriesArray = scr_inventory_get_left_all();
    var _inventoriesArrayLength = array_length(_inventoriesArray);
    return (_inventoriesArrayLength > 0) ? _inventoriesArray[0] : -4;
}
