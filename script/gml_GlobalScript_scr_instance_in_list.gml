function scr_instance_in_list()
{
    var list;
    
    if (argument_count > 1)
        list = argument[1];
    else
        list = buffs;
    
    var j = 0;
    var res = -4;
    var mass = -4;
    
    if (ds_exists(list, ds_type_list))
    {
        var i = 0;
        var c = ds_list_size(list);
        
        while (i < c)
        {
            var value = ds_list_find_value(list, i);
            
            if (instance_exists(value))
            {
                if (value.object_index == argument[0] || object_is_ancestor(value.object_index, argument[0]))
                {
                    mass[j] = value;
                    j++;
                }
            }
            
            i++;
        }
    }
    
    if (argument_count < 3)
    {
        res[0] = j;
        res[1] = mass;
        return res;
    }
    else if (argument[2] == 1)
    {
        return mass;
    }
    else
    {
        return j;
    }
}
