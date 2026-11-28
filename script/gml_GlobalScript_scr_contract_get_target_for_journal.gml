function scr_contract_get_target_for_journal(arg0, arg1, arg2, arg3, arg4 = true)
{
    var _shift = 0;
    var _targetData;
    
    for (var _i = 0; _i < arg1; _i += 1)
    {
        var _targets = ds_list_find_value(arg0, _i);
        var _targets_size = ds_list_size(_targets);
        
        for (var j = 0; j < _targets_size; j += 6)
        {
            _targetData = scr_journalGetTarget(j, _targets, false, _shift, arg3);
            
            if (arg4 && _targetData[3] != -1)
                ds_list_add(arg2, _targetData);
            
            _shift++;
        }
    }
    
    return _targetData;
}
