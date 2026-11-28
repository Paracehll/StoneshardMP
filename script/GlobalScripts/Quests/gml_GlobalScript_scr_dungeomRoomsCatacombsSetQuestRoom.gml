function scr_dungeomRoomsCatacombsSetQuestRoom(arg0, arg1)
{
    switch (arg0.QuestType)
    {
        case "catacombs_DeadBodies":
            arg1.questRoom += 3;
            
            switch (arg0.CurrentFloor)
            {
                case 1:
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_DeadBodies", [766, 830, 831]));
                    break;
                
                case 2:
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_DeadBodies", [824, 825, 826]));
                    break;
            }
            
            break;
        
        case "catacombs_Relic":
            arg1.questRoom += 3;
            scr_dungeonDeleteRoomFromPool(arg1.roomsArray, "Boss");
            
            switch (arg0.CurrentFloor)
            {
                case 1:
                    array_push(arg1.roomsArray, new ctr_roomsArray("Boss", [846]));
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Relic_v1", [832]));
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Relic_v2", [833]));
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Relic_v3", [834]));
                    break;
                
                case 2:
                    array_push(arg1.roomsArray, new ctr_roomsArray("Boss", [844]));
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Relic_v1", [847]));
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Relic_v2", [848]));
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Relic_v3", [849]));
                    break;
            }
            
            break;
        
        case "catacombs_Scouts":
            if (arg0.NPCType != -4)
            {
                arg1.questRoom += 1;
                
                switch (arg0.CurrentFloor)
                {
                    case 1:
                        array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Scouts", [902]));
                        break;
                    
                    case 2:
                        array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Scouts", [903]));
                        break;
                }
            }
            
            break;
    }
}
