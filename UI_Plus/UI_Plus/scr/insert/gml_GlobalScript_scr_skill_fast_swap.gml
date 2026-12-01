function scr_skill_fast_swap(argument0, argument1) //gml_Script_scr_skill_fast_swap
{
    var shift = keyboard_check(vk_shift)
    var num = argument1
    var slot = ds_list_find_value(o_skill_fast_panel.slot, (shift ? (num + 10) : num))
    var list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number)
    var list_second = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number)
    if (o_skill_fast_panel.set_number >= (o_skill_fast_panel.max_number - 1))
        list_second = ds_list_find_value(o_skill_fast_panel.skills, 0)
    else
        list_second = ds_list_find_value(o_skill_fast_panel.skills, (o_skill_fast_panel.set_number + 1))
    if shift
        list = list_second
    for (var i = 0; i < ds_list_size(list); i++)
    {
        if (ds_list_find_value(list, i) == argument0)
        {
            with (ds_list_find_value(list, i))
                instance_destroy()
            ds_list_replace(list, i, -4)
        }
    }
    if (ds_list_find_value(list, num) != -4)
    {
        with (ds_list_find_value(list, num))
        {
            if on_panel
                instance_destroy()
        }
        ds_list_replace(list, num, -4)
    }
    scr_create_skill(argument0, slot)
}

