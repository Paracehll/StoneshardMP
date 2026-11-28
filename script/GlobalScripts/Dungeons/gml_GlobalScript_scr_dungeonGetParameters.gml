function scr_dungeonGetParameters(arg0, arg1)
{
    switch (arg0.DungeonType)
    {
        case "Crypt":
            if (scr_globaltile_dungeon_get("black_tablet"))
            {
                arg1.entranceRoom = 1;
                arg1.bossRoom = 1;
                scr_dungeonRoomsArrayCryptBlackTablet(arg1);
            }
            else
            {
                scr_dungeomRoomsCryptSetMainRoom(arg0, arg1);
                scr_dungeomRoomsCryptSetQuestRoom(arg0, arg1);
                scr_dungeomRoomsCryptSetModificationRoom(arg0, arg1);
            }
            
            break;
        
        case "Cave":
            var _class = scr_globaltile_get("Class");
            
            switch (_class)
            {
                case "CaveBandits":
                    scr_dungeonRoomsArrayCaveBandit(arg0, arg1);
                    break;
                
                case "MineAbandoned":
                    scr_dungeonRoomsArrayCaveMineAbandoned(arg0, arg1);
                    break;
                
                case "MineBandits":
                    scr_dungeonRoomsArrayCaveMineBandit(arg0, arg1);
                    break;
                
                case "Owergrown":
                    scr_dungeonRoomsArrayCaveOvergrown(arg0, arg1);
                    break;
                
                case "Spiders":
                    scr_dungeonRoomsArrayCaveSpiders(arg0, arg1);
                    break;
                
                case "Cavern":
                default:
                    scr_dungeonRoomsArrayCaveCavern(arg0, arg1);
                    break;
            }
            
            break;
        
        case "Church":
            scr_dungeomRoomsPrologueSetMainRoom(arg0, arg1);
            break;
        
        case "Catacombs":
            scr_dungeomRoomsCatacombsSetMainRoom(arg0, arg1);
            scr_dungeomRoomsCatacombsSetQuestRoom(arg0, arg1);
            scr_dungeomRoomsCatacombsSetModificationRoom(arg0, arg1);
            break;
        
        case "Bastion":
            scr_dungeomRoomsBastionSetMainRoom(arg0, arg1);
            scr_dungeomRoomsBastionSetQuestRoom(arg0, arg1);
            scr_dungeomRoomsBastionSetModificationRoom(arg0, arg1);
            break;
    }
}
