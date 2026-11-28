function scr_dungeonCleanUp()
{
    if (!isSmoothRestart)
    {
        floorRoomsList = __dsDebuggerListDestroy(floorRoomsList);
        canvasGrid = __dsDebuggerGridDestroy(canvasGrid);
        blackWall = __dsDebuggerGridDestroy(blackWall);
        floorGraph = __dsDebuggerMapDestroy(floorGraph);
        graphGrid = __dsDebuggerGridDestroy(graphGrid);
    }
}
