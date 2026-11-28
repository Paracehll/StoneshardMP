function scr_onUnitEffectsLayerListSort(arg0)
{
    static _compareFunction = function(arg0, arg1)
    {
        var _result = 0;
        var _instance1Depth = arg0.depthOffset;
        var _instance2Depth = arg1.depthOffset;
        
        if (_instance1Depth < _instance2Depth)
            _result = 1;
        else if (_instance1Depth > _instance2Depth)
            _result = -1;
        else
            _result = sign(real(arg1.id) - real(arg0.id));
        
        return _result;
    };
    
    var _array = scr_list_copy_to_array(arg0);
    array_sort(_array, _compareFunction);
    __dsDebuggerListClear(arg0);
    scr_array_copy_to_list(_array, arg0);
}
