global.guiBaseContainerVisible = -4;
global.guiBaseContainerHidden = -4;
global.guiBaseContainerSideLeft = -4;
global.guiBaseContainerSideRight = -4;
global.guiBaseContainerSideTop = -4;
global.guiBaseContainerSideBottom = -4;
global.guiBaseContainerSideCenter = -4;
global.guiBaseContainerGlobalmap = -4;

function scr_guiBaseContainersCreate()
{
    with (scr_guiCreateContainer(-4, 85, -12000))
    {
        global.guiBaseContainerVisible = id;
        scr_guiLayoutOffsetUpdate(id, -5000, -5000);
        scr_guiPersistentUpdate(id, true);
        scr_guiNameUpdate(id, "baseContainerVisible");
    }
    
    with (scr_guiCreateContainer(-4, 85, -12000))
    {
        global.guiBaseContainerHidden = id;
        scr_guiLayoutOffsetUpdate(id, -10000, -10000);
        scr_guiPersistentUpdate(id, true);
        scr_guiNameUpdate(id, "baseContainerHidden");
    }
    
    with (scr_guiCreateContainer(-4, 85, -12000))
    {
        global.guiBaseContainerSideLeft = id;
        scr_guiLayoutOffsetUpdate(id, -5000, -5000);
        scr_guiPersistentUpdate(id, true);
        scr_guiNameUpdate(id, "baseContainerSideLeft");
    }
    
    with (scr_guiCreateContainer(-4, 85, -12000))
    {
        global.guiBaseContainerSideRight = id;
        scr_guiLayoutOffsetUpdate(id, -5000, -5000);
        scr_guiPersistentUpdate(id, true);
        scr_guiNameUpdate(id, "baseContainerSideRight");
    }
    
    with (scr_guiCreateContainer(-4, 85, -12000))
    {
        global.guiBaseContainerSideTop = id;
        scr_guiLayoutOffsetUpdate(id, -5000, -5000);
        scr_guiPersistentUpdate(id, true);
        scr_guiNameUpdate(id, "baseContainerSideTop");
    }
    
    with (scr_guiCreateContainer(-4, 85, -12000))
    {
        global.guiBaseContainerSideBottom = id;
        scr_guiLayoutOffsetUpdate(id, -5000, -5000);
        scr_guiPersistentUpdate(id, true);
        scr_guiNameUpdate(id, "baseContainerSideBottom");
    }
    
    with (scr_guiCreateContainer(-4, 85, -12000))
    {
        global.guiBaseContainerSideCenter = id;
        scr_guiLayoutOffsetUpdate(id, -5000, -5000);
        scr_guiPersistentUpdate(id, true);
        scr_guiNameUpdate(id, "baseContainerSideCenter");
    }
    
    with (scr_guiCreateContainer(-4, 85, -12000))
    {
        global.guiBaseContainerGlobalmap = id;
        scr_guiLayoutOffsetUpdate(id, -5000, -5000);
        scr_guiPersistentUpdate(id, true);
        scr_guiNameUpdate(id, "baseContainerGlobalmap");
    }
}
