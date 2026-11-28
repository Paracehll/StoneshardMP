function scr_console_resetskills()
{
    with (o_skill_category)
    {
        var _skillsArrayLength = array_length(skill);
        
        for (var _i = 0; _i < _skillsArrayLength; _i++)
        {
            with (skill[_i])
                is_open = false;
        }
    }
    
    with (o_skill_fast_panel)
    {
        var _skillsListSize = ds_list_size(skills);
        
        for (var _i = 0; _i < _skillsListSize; _i++)
        {
            var _skillList = ds_list_find_value(skills, _i);
            var _skillListSize = ds_list_size(_skillList);
            
            for (var _j = 0; _j < _skillListSize; _j++)
                ds_list_set(_skillList, _j, -4);
        }
    }
    
    with (o_skill)
    {
        if (object_index != o_skill_attack_mode_shot)
            instance_destroy();
    }
    
    scr_atr_set("SP", scr_atr("LVL") + 1);
    scr_console_output_list("All skills reseted", green);
}
