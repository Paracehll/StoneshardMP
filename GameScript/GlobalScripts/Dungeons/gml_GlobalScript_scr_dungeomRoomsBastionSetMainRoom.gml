function scr_dungeomRoomsBastionSetMainRoom(arg0, arg1)
{
    switch (arg0.Tier)
    {
        case 1:
            arg1.entranceRoom = 1;
            arg1.bossRoom = 1;
            scr_dungeonRoomsArrayBastionTier1Floor1(arg0, arg1);
            break;
        
        case 2:
            arg1.entranceRoom = 1;
            arg1.bossRoom = 1;
            scr_dungeonRoomsArrayBastionTier2Floor1(arg0, arg1);
            break;
        
        case 3:
            if (arg0.CurrentFloor == 1)
            {
                arg1.entranceRoom = 1;
                arg1.descentRoom = 1;
                scr_dungeonRoomsArrayBastionTier3Floor1(arg1);
            }
            else
            {
                arg1.ascentRoom = 1;
                arg1.bossRoom = 1;
                scr_dungeonRoomsArrayBastionTier3Floor2(arg1);
            }
            
            break;
        
        case 4:
            if (arg0.CurrentFloor == 1)
            {
                arg1.entranceRoom = 1;
                arg1.descentRoom = 1;
                scr_dungeonRoomsArrayBastionTier4Floor1(arg1);
            }
            else
            {
                arg1.ascentRoom = 1;
                arg1.bossRoom = 1;
                scr_dungeonRoomsArrayBastionTier4Floor2(arg1);
            }
            
            break;
        
        case 5:
            if (arg0.CurrentFloor == 1)
            {
                arg1.entranceRoom = 1;
                arg1.descentRoom = 1;
                scr_dungeonRoomsArrayBastionTier5Floor1(arg1);
            }
            else
            {
                arg1.ascentRoom = 1;
                arg1.bossRoom = 1;
                scr_dungeonRoomsArrayBastionTier5Floor2(arg1);
            }
            
            break;
    }
}
