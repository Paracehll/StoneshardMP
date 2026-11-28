function scr_create_skill_on_start(arg0, arg1)
{
    var list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number);
    var num = arg1;
    var o = ds_list_find_value(o_skill_fast_panel.slot, num);
    
    if (!instance_exists(arg0))
    {
        with (scr_guiCreateInteractive(o, arg0, depth - 1))
        {
            ds_list_replace(list, num, object_index);
            created_on_start = true;
            button = o.button;
            number = o.number;
            event_user(7);
            return id;
        }
    }
    
    return -4;
}
