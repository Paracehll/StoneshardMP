event_inherited()
ds_list_add(optionsNamesList, "Bar", "Shield", "Removed")
ds_list_add(optionsValuesList, 0, 1, 2)
optionIndex = ds_list_find_index(optionsValuesList, global.shieldbar)
if (optionIndex == -1)
{
    optionIndex = 0
    global.shieldbar = ds_list_find_value(optionsValuesList, 0)
}
