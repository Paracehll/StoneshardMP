function scr_item_crime_pass()
{
    if (scr_inv_atr("HasOwner") == UnknownEnum.Value_2)
    {
        var _itemDays = ds_map_find_value(data, "Stolen_Days_Timestamp");
        
        if (__is_undefined(_itemDays))
        {
            scr_inv_atr_set("HasOwner", UnknownEnum.Value_0);
            return false;
        }
        
        var _daysPassed = scr_timeGetPassed(_itemDays, 3);
        
        if (_daysPassed > 0)
        {
            var _stolen_days = ds_map_find_value(data, "Stolen_Days");
            
            if (_stolen_days > 0)
            {
                if (instance_exists(owner) && object_is_ancestor(owner.object_index, o_container_parent) && owner.hasOwner)
                {
                    ds_map_replace(data, "Stolen_Days_Timestamp", scr_timeGetTimestamp());
                    ds_map_replace(data, "Stolen_Days", _stolen_days);
                }
                else
                {
                    _stolen_days = max(0, _stolen_days - _daysPassed);
                    ds_map_replace(data, "Stolen_Days", _stolen_days);
                    ds_map_replace(data, "Stolen_Days_Timestamp", scr_timeGetTimestamp());
                    
                    if (_stolen_days == 0)
                        scr_inv_atr_set("HasOwner", UnknownEnum.Value_0);
                }
            }
        }
    }
}

function scr_item_delivery_time_pass()
{
    var _time = ds_map_find_value(data, "delivery_time");
    
    if (__is_undefined(_time))
        return false;
    
    var _daysPassed = scr_timeGetPassed(_time, 3);
    
    if (_daysPassed >= 1 || scr_caravanPositionGetDistance(global.playerGridX, global.playerGridY) == 0)
    {
        ds_map_delete(data, "delivery_time");
        can_pick = true;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_2 = 2
}
