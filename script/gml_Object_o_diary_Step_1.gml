if (stateEvent != -4 && global.UI_is_on && instance_exists(o_player) && !instance_exists(o_journal) && !instance_exists(o_reward_container) && (instance_exists(o_dialogue) || !scr_is_cutscene()))
{
    if (guiBaseParent == global.guiBaseContainerHidden)
    {
        scr_guiVisibleUpdate(id, true);
        scr_guiContainerChildAdd(global.guiBaseContainerSideTop, id);
    }
    
    event_user(stateEvent);
}
else if (guiBaseParent == global.guiBaseContainerSideTop)
{
    scr_guiVisibleUpdate(id, false);
    scr_guiContainerChildAdd(global.guiBaseContainerHidden, id);
}
