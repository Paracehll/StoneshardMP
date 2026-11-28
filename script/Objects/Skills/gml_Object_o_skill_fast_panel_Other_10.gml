var previus_set = ds_list_find_value(skills, set_number);
var second_set = set_number + 1;

if (second_set > (max_number - 1))
    second_set = 0;
else if (second_set < 0)
    second_set = 0;

var previus__second_set = ds_list_find_value(skills, second_set);
set_number += num;

if (set_number > (max_number - 1))
    set_number = 0;
else if (set_number < 0)
    set_number = max_number - 1;

second_set = set_number + 1;

if (second_set > (max_number - 1))
    second_set = 0;
else if (second_set < 0)
    second_set = 0;

var set = ds_list_find_value(skills, set_number);

for (var i = 0; i < ds_list_size(previus_set); i++)
{
    var skill = ds_list_find_value(previus_set, i);
    
    if (skill >= 0)
    {
        with (skill)
        {
            if (on_panel)
            {
                if (is_activate)
                    scr_guiInteractiveEventPerform(id, 17);
                
                instance_destroy();
            }
        }
    }
}

for (var i = 0; i < ds_list_size(previus__second_set); i++)
{
    var skill = ds_list_find_value(previus__second_set, i);
    
    if (skill >= 0)
    {
        with (skill)
        {
            if (on_panel)
            {
                if (is_activate)
                    scr_guiInteractiveEventPerform(id, 17);
                
                instance_destroy();
            }
        }
    }
}

var size = ds_list_size(set);
var _exist = 0;

for (var i = 0; i < size; i++)
{
    var skill = ds_list_find_value(set, i);
    
    if (skill >= 0)
    {
        _exist = 0;
        
        if (instance_exists(skill))
        {
            with (skill.object_index)
            {
                if (on_panel)
                    _exist = 1;
            }
        }
        
        if (!_exist)
            scr_create_skill(skill, ds_list_find_value(slot, i));
    }
}

var set2 = ds_list_find_value(skills, second_set);
var size2 = ds_list_size(set2);

if (global.secondSkillBar == 1)
    size2 = 5;

if (global.secondSkillBar != 2)
{
    for (var i = 0; i < size2; i++)
    {
        var skill = ds_list_find_value(set2, i);
        
        if (skill >= 0)
        {
            _exist = 0;
            
            if (instance_exists(skill))
            {
                with (skill.object_index)
                {
                    if (on_panel)
                        _exist = 1;
                }
            }
            
            if (!_exist)
                scr_create_skill(skill, ds_list_find_value(slot, i + 10));
        }
    }
}
