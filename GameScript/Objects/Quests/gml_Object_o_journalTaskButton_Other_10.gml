if (active)
{
    active = false;
    
    with (o_journalTasksRender)
    {
        guiVisibility = false;
        scr_guiVisibleUpdate(id, guiVisibility);
        event_user(0);
    }
    
    if (diaryUpdate)
        scr_journalDiaryUpdate(-4, false, false, false, false);
}
else
{
    with (o_journalTaskButton)
        active = false;
    
    active = true;
    
    with (o_journalTasksRender)
    {
        guiVisibility = true;
        scr_guiVisibleUpdate(id, guiVisibility);
        active = other.diaryUpdate;
        map = other.map;
        quest = other.quest;
        event_user(0);
    }
    
    if (diaryUpdate)
        scr_journalDiaryUpdate(map, quest, false, false, false);
}

if (global.debugQuest)
{
    var _questId = ds_map_find_value(map, "Name");
    
    with (o_journalQuestDebugAddQuest)
    {
        map = other.map;
        isVisible = !scr_quest_get_started(_questId);
    }
    
    with (o_journalQuestDebugFail)
    {
        map = other.map;
        isVisible = !other.isDebugButton;
    }
    
    with (o_journalQuestDebugNext)
    {
        map = other.map;
        isVisible = !other.isDebugButton;
    }
}
