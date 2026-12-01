function scr_skill_swap(argument0, argument1) //gml_Script_scr_skill_swap
{
    audio_play_sound(snd_gui_drop_ico, 3, false)
    var list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number)
    var list_second = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number)
    if (o_skill_fast_panel.set_number >= (o_skill_fast_panel.max_number - 1))
        list_second = ds_list_find_value(o_skill_fast_panel.skills, 0)
    else
        list_second = ds_list_find_value(o_skill_fast_panel.skills, (o_skill_fast_panel.set_number + 1))
    if object_is_ancestor(argument0.object_index, o_Attitude)
    {
        if (!argument0.on_panel)
        {
            var _exist = 0
            with (argument0.object_index)
            {
                if on_panel
                {
                    _exist = 1
                    if (number >= 10)
                        ds_list_replace(list_second, (number - 10), -4)
                    else
                        ds_list_replace(list, number, -4)
                    argument0 = id
                }
            }
            if (!_exist)
            {
                with (scr_guiCreateInteractive(noone, argument0.object_index))
                {
                    argument0 = id
                    on_panel = 1
                    with (object_index)
                    {
                        if is_activate
                            other.is_activate = 1
                    }
                }
            }
        }
    }
    var num = argument0.number
    if object_is_ancestor(argument1.object_index, o_abilities)
    {
        if (!argument1.on_panel)
            return 0;
        var self_skill_parent = argument0.guiParent
        var target_skill_parent = argument1.guiParent
        var swap_number = argument0.number
        var swap_button = argument0.button
        scr_guiContainerChildAdd(target_skill_parent, argument0)
        scr_guiContainerChildAdd(self_skill_parent, argument1)
        ds_list_replace((argument1.number >= 10 ? list_second : list), (argument1.number >= 10 ? (argument1.number - 10) : argument1.number), argument0.object_index)
        ds_list_replace((num >= 10 ? list_second : list), (num >= 10 ? (num - 10) : num), argument1.object_index)
        argument0.number = argument1.number
        argument0.button = argument1.button
        argument1.number = swap_number
        argument1.button = swap_button
    }
    else
    {
        if (argument0.guiParent == argument1)
            return 0;
        scr_guiContainerChildAdd(argument1, argument0)
        ds_list_replace((num >= 10 ? list_second : list), (num >= 10 ? (num - 10) : num), -4)
        ds_list_replace((argument1.number >= 10 ? list_second : list), (argument1.number >= 10 ? (argument1.number - 10) : argument1.number), argument0.object_index)
        argument0.number = argument1.number
        argument0.button = argument1.button
    }
    return;
}

