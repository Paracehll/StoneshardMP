function scr_hoversTradeAttributeAdd(arg0, arg1, arg2, arg3, arg4 = undefined, arg5 = "N/A")
{
    with (arg0)
    {
        var _attributeDataArray = scr_hoversTradeAttributeGetData(id, arg1, arg2);
        
        if (_attributeDataArray != -1)
        {
            if (__is_undefined(arg4) || _attributeDataArray[0] != arg4)
            {
                if (arg5 == "N/A" || ds_list_find_index(buying_loot_category, arg5) != -1)
                    ds_list_add(arg3, _attributeDataArray);
            }
        }
    }
}
