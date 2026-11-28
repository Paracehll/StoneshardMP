active = true;
scr_stop_player();
scr_escapeButtonListAdd();

with (o_abilities)
    scr_guiInteractiveEventPerform(id, 23);

with (o_button)
    scr_guiInteractiveEventPerform(id, 1);

with (o_gui_button_quests)
    actionKeyNoCheck = true;

with (o_attitudes_menu)
    event_user(15);

with (o_modificatorsMenu)
{
    journalActive = true;
    event_user(1);
}

instance_destroy(o_gui_context);
var _tabButtonOffsetX = sprite_get_width(s_journal_tab_button) - 1;
var _tabButtonX = (adaptiveOffsetX - 46) + _tabButtonOffsetX;
var _tabButtonY = adaptiveOffsetY + 10;

if (scr_array_get_index(tabsArray, 0) != -1)
{
    with (scr_guiCreateInteractive(id, 6746, depth - 25, _tabButtonX, _tabButtonY))
    {
        text = ds_list_find_value(global.journal_text, 2);
        index = 0;
    }
    
    _tabButtonX += _tabButtonOffsetX;
}

if (!(0 || global.playerGridX == -4))
{
    if (scr_array_get_index(tabsArray, 1) != -1)
    {
        with (scr_guiCreateInteractive(id, 6746, depth - 25, _tabButtonX, _tabButtonY))
        {
            text = ds_list_find_value_ext(global.journal_text, 3, "N/A");
            index = 1;
        }
        
        _tabButtonX += _tabButtonOffsetX;
    }
    
    if (scr_array_get_index(tabsArray, 2) != -1)
    {
        with (scr_guiCreateInteractive(id, 6746, depth - 25, _tabButtonX, _tabButtonY))
        {
            text = ds_list_find_value_ext(global.journal_text, 4, "N/A");
            index = 2;
        }
        
        _tabButtonX += _tabButtonOffsetX;
    }
    
    if (scr_array_get_index(tabsArray, 3) != -1)
    {
        if (global.journalMode == 1 || scr_quest_get_complete("CaravanUpgrades"))
        {
            with (scr_guiCreateInteractive(id, 6746, depth - 25, _tabButtonX, _tabButtonY))
            {
                text = (global.journalMode == 0) ? ds_list_find_value_ext(global.journal_text, 21, "N/A") : ds_list_find_value_ext(global.journal_text, 19, "N/A");
                index = 3;
            }
            
            _tabButtonX += _tabButtonOffsetX;
        }
    }
    
    if (scr_array_get_index(tabsArray, 4) != -1)
    {
        if (global.journalMode == 1)
        {
            with (scr_guiCreateInteractive(id, 6746, depth - 25, _tabButtonX, _tabButtonY))
            {
                text = ds_list_find_value_ext(global.journal_text, 20, "N/A");
                index = 4;
            }
            
            _tabButtonX += _tabButtonOffsetX;
        }
    }
    
    if (scr_array_get_index(tabsArray, 5) != -1)
    {
        with (scr_guiCreateInteractive(id, 6746, depth - 25, _tabButtonX, _tabButtonY))
        {
            text = ds_list_find_value_ext(global.journal_text, 6, "N/A");
            index = 5;
        }
        
        _tabButtonX += _tabButtonOffsetX;
    }
}

event_user(3);
