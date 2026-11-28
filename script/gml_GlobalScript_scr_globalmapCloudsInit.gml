function scr_globalmapCloudsInit()
{
    global.cloudsList = __dsDebuggerListCreate();
    global.cloudsCellWidth = 750;
    global.cloudsCellHeight = 600;
    global.cloudsSpeed = 0.5;
    global.cloudsGridX = 0;
    global.cloudsGridY = 0;
    global.cloudsCellsX = ceil((global.worldWidth * 52) / global.cloudsCellWidth);
    global.cloudsCellsY = ceil((global.worldHeight * 52) / global.cloudsCellHeight);
    
    for (var _i = 0; _i < (global.cloudsCellsX + 1); _i++)
    {
        for (var _j = -1; _j < global.cloudsCellsY; _j++)
        {
            if (scr_chance_value(50))
                scr_globalmapCloudCreate(_i, _j);
        }
    }
}
