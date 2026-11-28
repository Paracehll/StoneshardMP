if (gridX != -1 && gridY != -1)
{
    global.glmapScale = 1;
    global.glmapGridX = gridX;
    global.glmapGridY = gridY;
    global.journalTabPrevious[global.journalMode] = global.journalTab[global.journalMode];
    global.journalTab[global.journalMode] = 1;
    
    with (guiParent)
        event_user(3);
}
