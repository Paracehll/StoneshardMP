function scr_dungeomRoomsCryptSetQuestRoom(arg0, arg1)
{
    switch (arg0.QuestType)
    {
        case "crypt_Manuscripts":
            arg1.questRoom += 3;
            
            switch (arg0.CurrentFloor)
            {
                case 1:
                    array_push(arg1.roomsArray, new ctr_roomsArray("crypt_Manuscripts", [589, 590, 591, 595, 596]));
                    break;
                
                case 2:
                    array_push(arg1.roomsArray, new ctr_roomsArray("crypt_Manuscripts", [593, 594, 597]));
                    break;
            }
            
            break;
        
        case "crypt_SoulWells":
            arg1.questRoom += scr_dungeonGetQuestRoomNumber();
            
            switch (arg0.CurrentFloor)
            {
                case 1:
                    array_push(arg1.roomsArray, new ctr_roomsArray("crypt_SoulWells", [599, 625, 631]));
                    break;
                
                case 2:
                    array_push(arg1.roomsArray, new ctr_roomsArray("crypt_SoulWells", [627, 632]));
                    break;
            }
            
            break;
        
        case "crypt_UnholyAltar":
            arg1.questRoom += 1;
            
            switch (arg0.CurrentFloor)
            {
                case 1:
                    array_push(arg1.roomsArray, new ctr_roomsArray("crypt_UnholyAltar", [592]));
                    break;
                
                case 2:
                    array_push(arg1.roomsArray, new ctr_roomsArray("crypt_UnholyAltar", [598]));
                    break;
            }
            
            break;
        
        case "crypt_Grimoire":
            arg1.questRoom += 1;
            
            switch (arg0.CurrentFloor)
            {
                case 1:
                    array_push(arg1.roomsArray, new ctr_roomsArray("crypt_Grimoire", [439]));
                    break;
                
                case 2:
                    array_push(arg1.roomsArray, new ctr_roomsArray("crypt_Grimoire", [587]));
                    break;
            }
            
            break;
    }
}
