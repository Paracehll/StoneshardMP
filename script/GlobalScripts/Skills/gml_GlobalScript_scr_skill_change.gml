function scr_skill_change(arg0)
{
    var o = arg0;
    
    if (o > 0)
    {
        if (object_is_ancestor(o.object_index, o_Attitude))
        {
            if (!o.on_panel)
                return 0;
        }
        
        if (o.object_index == child_skill)
            return 1;
        
        var list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number);
        var list_real = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number);
        
        if (o_skill_fast_panel.set_number >= (o_skill_fast_panel.max_number - 1))
            list_real = ds_list_find_value(o_skill_fast_panel.skills, 0);
        else
            list_real = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number + 1);
        
        if (instance_exists(child_skill))
        {
            with (child_skill)
            {
                if (object_is_ancestor(object_index, o_skill))
                {
                    if (number >= 10)
                        ds_list_replace(list_real, number - 10, -4);
                    else
                        ds_list_replace(list, number, -4);
                    
                    instance_destroy();
                }
            }
        }
        
        var obj = ds_list_find_value(o_skill_fast_panel.slot, o.number);
        
        with (o)
        {
            if (object_is_ancestor(object_index, o_abilities))
            {
                if (number >= 10)
                    ds_list_replace(list_real, number - 10, -4);
                else
                    ds_list_replace(list, number, -4);
                
                instance_destroy();
            }
        }
        
        scr_create_skill(child_skill, obj);
        return 1;
    }
    else
    {
        return 0;
    }
}
