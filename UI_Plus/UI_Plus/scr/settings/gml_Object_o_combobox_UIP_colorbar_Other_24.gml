event_inherited()
ds_list_add(optionsNamesList, "Gold & Cyan", "Cyan & Purple")
ds_list_add(optionsValuesList, 0, 1)
optionIndex = ds_list_find_index(optionsValuesList, global.colorbar)
if (optionIndex == -1)
{
    optionIndex = 0
    global.colorbar = ds_list_find_value(optionsValuesList, 0)
}
