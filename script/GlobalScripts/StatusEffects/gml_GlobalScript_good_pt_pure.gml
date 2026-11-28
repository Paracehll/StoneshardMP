function good_pt_pure()
{
    var pt = 4 - argument[0];
    
    for (var i = 0; i < ds_list_size(buffs); i++)
    {
        var buff = ds_list_find_value(buffs, i);
        
        with (buff)
        {
            if (!object_is_ancestor(object_index, o_wound_debuff) && !object_is_ancestor(object_index, o_condition_debuff))
            {
                instance_destroy();
                pt--;
            }
        }
        
        if (pt <= 0)
            break;
    }
    
    return 0;
}
