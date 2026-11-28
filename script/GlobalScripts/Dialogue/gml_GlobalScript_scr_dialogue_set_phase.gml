function scr_dialogue_set_phase()
{
    var avatar = argument[0];
    var name = argument[1];
    var text = scr_stringInsertLineBreaks(argument[2], 350);
    var array;
    array[0] = avatar;
    array[1] = name;
    array[2] = text;
    array[3] = 0;
    array[4] = 0;
    array[5] = 5376;
    array[6] = -4;
    
    if (argument_count > 3)
        array[5] = argument[3];
    
    if (argument_count > 6)
    {
        array[3] = argument[5];
        array[4] = argument[6];
    }
    
    if (argument_count > 7)
    {
        if (!__is_undefined(argument[7]))
            array[6] = __asset_get_index(argument[7]);
    }
    
    ds_list_add(dialog_list, array);
    
    if (argument_count > 4)
    {
        if (argument[4] != -4)
            ds_map_add(dialog_actions_map, ds_list_size(dialog_list) - 1, argument[4]);
    }
}
