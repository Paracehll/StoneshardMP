function scr_buff_change()
{
    var buff = argument[0];
    var inst;
    
    if (instance_exists(target))
    {
        inst = scr_instance_in_list(object_index, target.buffs);
    }
    else
    {
        instance_destroy();
        is_delete = true;
        return 0;
    }
    
    buff = inst[1];
    
    if (inst[0] >= stack)
    {
        if (argument_count == 1)
        {
            if (duration < max_duration)
                scr_modifer_duration_change(buff[0].duration);
            
            if (stage_restore)
                stage = buff[0].stage;
            
            with (buff[0])
            {
                destroy_anim = false;
                is_delete = true;
                actionsLogDrop = false;
                instance_destroy();
            }
        }
        else
        {
            scr_effect_create(argument[1], duration, target, owner);
            
            with (buff[0])
                instance_destroy();
            
            is_delete = true;
            instance_destroy();
        }
    }
}
