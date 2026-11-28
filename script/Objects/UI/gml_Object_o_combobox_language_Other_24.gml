event_inherited();
ds_list_add(optionsNamesList, "Русский", "English", "中文", "Deutsch", "Español (LATAM)", "Français", "Italiano", "Português", "Polski", "Türkçe", "日本語", "한국어");
ds_list_add(optionsValuesList, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12);
optionIndex = ds_list_find_index(optionsValuesList, global.language);

if (optionIndex == -1)
{
    optionIndex = 0;
    global.language = ds_list_find_value(optionsList, 0);
}
