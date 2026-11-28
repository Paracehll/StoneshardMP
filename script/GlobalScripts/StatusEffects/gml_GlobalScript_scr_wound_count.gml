function scr_wound_count(arg0 = true)
{
    if (!variable_instance_exists(id, "buffs"))
        return 0;
    
    var _result = 0;
    var _count = ds_list_size(buffs);
    
    for (var i = 0; i < _count; i++)
    {
        with (ds_list_find_value(buffs, i))
        {
            if (instance_is(id, 5964))
            {
                if (arg0)
                    _result += form;
                else
                    _result++;
            }
        }
    }
    
    return _result;
}

function scr_wound_part_exists(arg0, arg1 = true)
{
    var _array = variable_struct_get(global.__wound_part_main, arg0);
    
    if (__is_undefined(_array))
        return false;
    
    var _count = array_length(_array);
    
    for (var i = 0; i < _count; i++)
    {
        var _obj = _array[i];
        
        if (scr_instance_exists_in_list(_obj))
            return true;
    }
    
    if (arg1)
    {
        _array = variable_struct_get(global.__wound_part_stabil, arg0);
        
        if (__is_undefined(_array))
            return false;
        
        _count = array_length(_array);
        
        for (var i = 0; i < _count; i++)
        {
            var _obj = _array[i];
            
            if (scr_instance_exists_in_list(_obj))
                return true;
        }
    }
    
    return false;
}

global.__wound_part_main = 
{
    head: [5986, 5988, 5989],
    tors: [5991, 5992, 5993],
    lhand: [5973, 5976, 5978],
    rhand: [5967, 5970, 5972],
    legs: [5979, 5980, 5981]
};
global.__wound_part_stabil = 
{
    head: [6015, 6016, 6017],
    tors: [6018, 6019, 6020],
    lhand: [6002, 6004, 6005],
    rhand: [5998, 6000, 6001],
    legs: [6007, 6008, 6009]
};

function scr_bleed_count()
{
    if (!variable_instance_exists(id, "buffs"))
        return 0;
    
    var _result = 0;
    var _count = ds_list_size(buffs);
    
    for (var i = 0; i < _count; i++)
    {
        with (ds_list_find_value(buffs, i))
        {
            if (instance_is(id, 6043))
                _result++;
        }
    }
    
    return _result;
}
