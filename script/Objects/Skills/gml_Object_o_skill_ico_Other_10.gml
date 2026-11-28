if (!is_open && can_learn && round(scr_atr("SP")) >= 1)
{
    with (instance_create_depth(-50, -50, depth - 1, o_skill_ico_open_effect))
    {
        owner = other.id;
        sprite_index = other.sprite_index;
        spriteFrame = 6964;
    }
    
    scr_skill_open(id);
    
    if (!object_is_ancestor(object_index, o_skill_passive))
    {
        var list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number);
        var num = ds_list_find_index(list, -4);
        
        if (num >= 0)
        {
            with (scr_create_skill_on_start(child_skill, num))
            {
                onStart_create = true;
                event_user(8);
            }
        }
        else
        {
            var _set_number = o_skill_fast_panel.set_number + 1;
            
            repeat (o_skill_fast_panel.max_number - 1)
            {
                with (o_skill_fast_panel)
                {
                    if (_set_number > (max_number - 1))
                        _set_number = 0;
                }
                
                list = ds_list_find_value(o_skill_fast_panel.skills, _set_number);
                num = ds_list_find_index(list, -4);
                
                if (num >= 0)
                {
                    ds_list_replace(list, num, child_skill);
                    break;
                }
                else
                {
                    _set_number++;
                }
            }
        }
    }
    
    scr_steam_achivment_teory_and_praxis_check("Theory_&_Praxis_Skills");
    scr_atr_incr("SP", -1);
    scr_atr_calc(5376);
    
    with (o_character_panel)
        event_user(10);
}
