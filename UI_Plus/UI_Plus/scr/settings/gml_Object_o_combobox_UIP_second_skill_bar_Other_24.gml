event_inherited()
ds_list_add(optionsNamesList, "Full", "Partial", "Removed")
ds_list_add(optionsValuesList, 0, 1, 2)
optionIndex = ds_list_find_index(optionsValuesList, global.secondSkillBar)
if (optionIndex == -1)
{
    optionIndex = 0
    global.secondSkillBar = ds_list_find_value(optionsValuesList, 0)
}
