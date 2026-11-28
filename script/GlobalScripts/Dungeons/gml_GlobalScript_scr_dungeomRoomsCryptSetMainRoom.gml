function scr_dungeomRoomsCryptSetMainRoom(arg0, arg1)
{
    switch (arg0.Tier)
    {
        case 1:
            arg1.entranceRoom = 1;
            arg1.bossRoom = 1;
            scr_dungeonRoomsArrayCryptTier1Floor1(arg1);
            break;
        
        case 2:
            arg1.entranceRoom = 1;
            arg1.bossRoom = 1;
            scr_dungeonRoomsArrayCryptTier2Floor1(arg1);
            break;
        
        case 3:
            if (arg0.CurrentFloor == 1)
            {
                arg1.entranceRoom = 1;
                arg1.descentRoom = 1;
                scr_dungeonRoomsArrayCryptTier3Floor1(arg1);
            }
            else
            {
                arg1.ascentRoom = 1;
                arg1.bossRoom = 1;
                scr_dungeonRoomsArrayCryptTier3Floor2(arg1);
            }
            
            break;
        
        case 4:
        case 5:
            if (arg0.CurrentFloor == 1)
            {
                arg1.entranceRoom = 1;
                arg1.descentRoom = 1;
                scr_dungeonRoomsArrayCryptTier4Floor1(arg1);
            }
            else
            {
                arg1.ascentRoom = 1;
                arg1.bossRoom = 1;
                scr_dungeonRoomsArrayCryptTier4Floor2(arg1);
            }
            
            break;
    }
}
