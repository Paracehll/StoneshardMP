function scr_skipTimePanelCreate(arg0, arg1)
{
    var _skipTimePanel = scr_guiCreateContainer(global.guiBaseContainerVisible, 5800);
    
    with (_skipTimePanel)
    {
        owner = arg0;
        sleepType = arg1;
    }
    
    return _skipTimePanel;
}
