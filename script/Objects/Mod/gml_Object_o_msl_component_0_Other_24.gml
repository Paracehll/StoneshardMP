event_inherited();
ds_list_add(optionsNamesList, "F7");
ds_list_add(optionsValuesList, "F7");
ds_list_add(optionsNamesList, "F9");
ds_list_add(optionsValuesList, "F9");
ds_list_add(optionsNamesList, "F10");
ds_list_add(optionsValuesList, "F10");
ds_list_add(optionsNamesList, "F11");
ds_list_add(optionsValuesList, "F11");

if (variable_global_exists("bs_menu_hotkey"))
    optionIndex = ds_list_find_index(optionsValuesList, global.bs_menu_hotkey);

if (optionIndex == -1)
{
    optionIndex = 0;
    global.bs_menu_hotkey = ds_list_find_value(optionsValuesList, 0);
}
