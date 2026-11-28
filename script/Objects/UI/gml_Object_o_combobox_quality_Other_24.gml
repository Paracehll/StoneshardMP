event_inherited();
ds_list_add(optionsNamesList, ds_list_find_value(global.button_hover, 64), ds_list_find_value(global.button_hover, 65), ds_list_find_value(global.button_hover, 66));
ds_list_add(optionsValuesList, 0, 1, 2);
optionIndex = ds_list_find_index(optionsValuesList, global.effectsQuality);

if (optionIndex == -1)
{
    optionIndex = 0;
    global.effectsQuality = ds_list_find_value(optionsValuesList, 0);
}
