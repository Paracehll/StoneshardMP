function scr_dungeomRoomsCatacombsSetMainRoom(arg0, arg1)
{
    switch (arg0.Tier)
    {
        case 1:
            arg1.entranceRoom = 1;
            arg1.bossRoom = 1;
            scr_dungeonRoomsArrayCatacombsTier1Floor1(arg1);
            break;
        
        case 2:
            arg1.entranceRoom = 1;
            arg1.bossRoom = 1;
            scr_dungeonRoomsArrayCatacombsTier2Floor1(arg1);
            break;
        
        case 3:
            if (arg0.CurrentFloor == 1)
            {
                arg1.entranceRoom = 1;
                arg1.descentRoom = 1;
                scr_dungeonRoomsArrayCatacombsTier3Floor1(arg1);
            }
            else
            {
                arg1.ascentRoom = 1;
                arg1.bossRoom = 1;
                scr_dungeonRoomsArrayCatacombsTier3Floor2(arg1);
            }
            
            break;
        
        case 4:
            if (arg0.CurrentFloor == 1)
            {
                arg1.entranceRoom = 1;
                arg1.descentRoom = 1;
                scr_dungeonRoomsArrayCatacombsTier4Floor1(arg1);
            }
            else
            {
                arg1.ascentRoom = 1;
                arg1.bossRoom = 1;
                scr_dungeonRoomsArrayCatacombsTier4Floor2(arg1);
            }
            
            break;
        
        case 5:
            if (arg0.CurrentFloor == 1)
            {
                arg1.entranceRoom = 1;
                arg1.descentRoom = 1;
                scr_dungeonRoomsArrayCatacombsTier5Floor1(arg1);
            }
            else
            {
                arg1.ascentRoom = 1;
                arg1.bossRoom = 1;
                scr_dungeonRoomsArrayCatacombsTier5Floor2(arg1);
            }
            
            break;
    }
}
