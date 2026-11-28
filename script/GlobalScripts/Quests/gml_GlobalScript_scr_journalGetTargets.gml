function scr_journalGetTargets(arg0, arg1, arg2 = false, arg3 = -4)
{
    __dsDebuggerListClear(arg0);
    
    if (arg2)
    {
        var _targetsStructureSize = ds_list_size(arg1);
        
        for (var _i = 0; _i < _targetsStructureSize; _i += 5)
        {
            var _targetData = scr_journalGetTarget(_i, arg1, arg2, 0, arg3);
            
            if (_targetData[1] != -1)
                ds_list_add(arg0, _targetData);
        }
    }
    else
    {
        var _targetsStructureSize = ds_list_size(arg1);
        scr_contract_get_target_for_journal(arg1, _targetsStructureSize, arg0, arg3);
    }
}
