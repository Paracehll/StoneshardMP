function scr_journalTaskButtonCreate(arg0, arg1, arg2, arg3 = false, arg4 = true, arg5 = false)
{
    var _button = scr_guiCreateInteractive(arg0, 6752, arg0.depth - 1);
    
    with (_button)
    {
        map = arg2;
        quest = arg3;
        diaryUpdate = arg4;
        isDebugButton = arg5;
        guiWidth = arg1;
        
        if (quest)
        {
            text = questText(ds_map_find_value(map, "Name"));
            key = "quest_" + string(map);
        }
        else
        {
            text = scr_contract_find_text(ds_map_find_value(map, "contract_id"), 1);
            key = "contract_" + string(map);
        }
        
        event_user(15);
    }
    
    return _button;
}
