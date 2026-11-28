active = false;
scr_escapeButtonListRemove();
instance_destroy(background);
instance_destroy(blockGUI);

if (globalmap != -4)
{
    instance_destroy(globalmap);
    globalmap = -4;
}

with (o_gui_button_quests)
    actionKeyNoCheck = false;

with (o_modificatorsMenu)
{
    journalActive = false;
    event_user(1);
}

global.journalTabPrevious[global.journalMode] = global.journalTab[global.journalMode];
event_user(4);
instance_destroy();
