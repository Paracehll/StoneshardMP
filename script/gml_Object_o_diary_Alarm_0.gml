image_alpha = 0;
stateEvent = -4;

if (infoText != -4)
{
    instance_destroy(infoText);
    infoText = -4;
}

scr_guiContainerChildrenDestroy(targetsContainer);

if (mapNext == -4)
{
    map = -4;
    quest = false;
    newest = false;
    ds_map_set(global.journalDataMap, "diaryTask", -4);
    ds_map_set(global.journalDataMap, "diaryQuest", false);
}
else
{
    map = mapNext;
    quest = questNext;
    newest = newestNext;
    ds_map_set(global.journalDataMap, "diaryTask", quest ? ds_map_find_value(map, "Name") : scr_contract_get_index(map));
    ds_map_set(global.journalDataMap, "diaryQuest", quest);
    event_user(0);
}

mapNext = -4;
questNext = false;
newestNext = false;
hasNext = false;
