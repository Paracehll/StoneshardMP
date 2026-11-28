function scr_npc_check_item_stolen_location(arg0)
{
    if (ds_map_find_value(data, "HasOwner") == UnknownEnum.Value_2)
    {
        var _town = ds_map_find_value(data, "Town");
        return _town == arg0.town || _town == arg0.location_town;
    }
    
    return false;
}

enum UnknownEnum
{
    Value_2 = 2
}
