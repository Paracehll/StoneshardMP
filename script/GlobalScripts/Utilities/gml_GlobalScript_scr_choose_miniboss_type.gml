function scr_choose_miniboss_type(arg0, arg1, arg2 = false)
{
    var _boss_key = "Boss";
    
    if (arg2 && scr_chance_value(50) && arg0 < 4)
        _boss_key = "Cave Boss";
    
    var _miniboss = scr_FindMobByTag(_boss_key, arg1, arg0, "", "Any", true);
    
    if (_miniboss >= 0)
    {
        return object_get_name(_miniboss);
    }
    else
    {
        if (arg0 == 5 && arg1 == "Rockeaters")
            return object_get_name(o_rockeater_queen);
        
        var _mobData = scr_dungeonSpawnsGroup(arg0, arg1, "Cave", "Boss");
        
        if (_mobData != -4)
        {
            var _slotList = ds_map_find_value(_mobData, "enemiesList");
            var _slotDataString = "";
            var _size = ds_list_size(_slotList);
            
            for (var i = 0; i < _size; i++)
            {
                var _slot = ds_list_find_value(_slotList, i);
                var _mob = ds_list_find_value(_slot, irandom(ds_list_size(_slot) - 1));
                
                if (i > 0)
                    _slotDataString += ",";
                
                _slotDataString += _mob;
            }
            
            return _slotDataString;
        }
        
        return "N/A";
    }
}
