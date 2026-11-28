function scr_skill_swap(arg0, arg1)
{
    audio_play_sound(snd_gui_drop_ico, 3, false);
    var list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number);
    var list_second = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number);
    
    if (o_skill_fast_panel.set_number >= (o_skill_fast_panel.max_number - 1))
        list_second = ds_list_find_value(o_skill_fast_panel.skills, 0);
    else
        list_second = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number + 1);
    
    if (object_is_ancestor(arg0.object_index, o_Attitude))
    {
        if (!arg0.on_panel)
        {
            var _exist = 0;
            
            with (arg0.object_index)
            {
                if (on_panel)
                {
                    _exist = 1;
                    
                    if (number >= 10)
                        ds_list_replace(list_second, number - 10, -4);
                    else
                        ds_list_replace(list, number, -4);
                    
                    arg0 = id;
                }
            }
            
            if (!_exist)
            {
                with (scr_guiCreateInteractive(-4, arg0.object_index))
                {
                    arg0 = id;
                    on_panel = 1;
                    
                    with (object_index)
                    {
                        if (is_activate)
                            other.is_activate = 1;
                    }
                }
            }
        }
    }
    
    var num = arg0.number;
    
    if (object_is_ancestor(arg1.object_index, o_abilities))
    {
        if (!arg1.on_panel)
            return 0;
        
        var self_skill_parent = arg0.guiParent;
        var target_skill_parent = arg1.guiParent;
        var swap_number = arg0.number;
        var swap_button = arg0.button;
        scr_guiContainerChildAdd(target_skill_parent, arg0);
        scr_guiContainerChildAdd(self_skill_parent, arg1);
        ds_list_replace((arg1.number >= 10) ? list_second : list, (arg1.number >= 10) ? (arg1.number - 10) : arg1.number, arg0.object_index);
        ds_list_replace((num >= 10) ? list_second : list, (num >= 10) ? (num - 10) : num, arg1.object_index);
        arg0.number = arg1.number;
        arg0.button = arg1.button;
        arg1.number = swap_number;
        arg1.button = swap_button;
    }
    else
    {
        if (arg0.guiParent == arg1)
            return 0;
        
        scr_guiContainerChildAdd(arg1, arg0);
        ds_list_replace((num >= 10) ? list_second : list, (num >= 10) ? (num - 10) : num, -4);
        ds_list_replace((arg1.number >= 10) ? list_second : list, (arg1.number >= 10) ? (arg1.number - 10) : arg1.number, arg0.object_index);
        arg0.number = arg1.number;
        arg0.button = arg1.button;
    }
    
    exit;
}
