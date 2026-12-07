depth = -12000;

with (scr_loadingCreate(4019, ds_list_find_value(global.other_hover, 22)))
    image_alpha = 1;

global.nodeCount = 0;
isSmoothRestart = false;
isPlayerCreate = false;
isCustomLoad = global.customDungeonSetting != -4;
isBadGeneration = false;
isRestart = false;
isManualRestart = false;
floorRoomsList = __dsDebuggerListCreate();
floorGraph = __dsDebuggerMapCreate();
canvasGrid = __dsDebuggerGridCreate(500, 500);
blackWall = __dsDebuggerGridCreate(500, 500);
ds_grid_clear(canvasGrid, 0);
ds_grid_clear(blackWall, 0);
whiteListConnects = scr_dungeonGetWhiteListConnect();
whiteListObjects = scr_dungeonGetWhiteListObjects();
blackListObjects = scr_dungeonGetBlackListObjects();
globalSeed = "N/A";
nodeId = 0;
scr_dungeonFloorSeedGenerate();
settings = scr_dungeonSetSettings(isCustomLoad);
roomsNumberReadOnly = settings.RoomsNumbers;

if (!isCustomLoad)
{
    if (!scr_dungeonGeneratorVersionValidator(global.playerGridX, global.playerGridY))
    {
        isBadGeneration = true;
        
        if (0 || global.playerGridX == -4)
        {
            scr_dungeonSetGenerationVersion("5<5<5<5<5");
            scr_dungeonManualRestart();
        }
        else
        {
            scr_dungeonSmoothReroll();
        }
        
        exit;
    }
    else
    {
        scr_dungeonSetGenerationVersion("5<5<5<5<5");
    }
}

scr_locationRoomEntityInitDataSet("static", "room", "default");
o_dungeon_observer.CreateUniqueObject(settings.RoomsNumbers.roomsArray);
event_user(1);
