event_inherited()
ds_list_add(optionsNamesList, "Bar", "Book", "Removed")
ds_list_add(optionsValuesList, 0, 1, 2)
optionIndex = ds_list_find_index(optionsValuesList, global.bookbar)
if (optionIndex == -1)
{
    optionIndex = 0
    global.bookbar = ds_list_find_value(optionsValuesList, 0)
}
