function scr_dungeomRoomsPrologueSetMainRoom(arg0, arg1)
{
    switch (arg0.CurrentFloor)
    {
        case 1:
            arg1.entranceRoom = 1;
            arg1.descentRoom = 1;
            scr_dungeonRoomsArrayPrologueCatacombs(arg1);
            break;
        
        case 3:
        default:
            arg1.entranceRoom = 1;
            arg1.descentRoom = 1;
            scr_dungeonRoomsArrayPrologueChurch(arg1);
            break;
    }
}
