function scr_create_skill(arg0, arg1)
{
    if (!instance_exists(o_skill_fast_panel))
        return 0;
    
    var _list_real, _list;
    
    with (o_skill_fast_panel)
    {
        _list = ds_list_find_value(skills, set_number);
        _list_real = ds_list_find_value(skills, set_number);
        
        if (set_number >= (max_number - 1))
            _list_real = ds_list_find_value(skills, 0);
        else
            _list_real = ds_list_find_value(skills, set_number + 1);
    }
    
    with (scr_guiCreateInteractive(arg1, arg0, depth - 1))
    {
        number = arg1.number;
        
        if (number >= 10)
            ds_list_replace(_list_real, number - 10, object_index);
        else
            ds_list_replace(_list, number, object_index);
        
        button = arg1.button;
        
        if (!object_is_ancestor(object_index, o_Attitude))
        {
            var _kd = 0;
            var _save_counter = 0;
            
            with (owner_skill)
            {
                _kd = scr_get_value_Dmap(other.skill, "KD");
                _save_counter = save_counter;
            }
            
            save_counter = _save_counter;
            event_user(6);
            
            if (_kd > 0)
                scr_set_kd(skill, "KD", _kd);
        }
        else
        {
            with (object_index)
            {
                if (is_activate)
                    other.is_activate = true;
            }
            
            on_panel = true;
        }
    }
}
