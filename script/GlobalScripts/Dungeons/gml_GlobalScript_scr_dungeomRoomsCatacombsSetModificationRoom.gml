function scr_dungeomRoomsCatacombsSetModificationRoom(arg0, arg1)
{
    switch (arg0.Modification)
    {
        case "trapgate":
            arg1.modificationRoom += 1;
            
            switch (arg0.CurrentFloor)
            {
                case 1:
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Lever", [672]));
                    break;
                
                case 2:
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Lever", [681]));
                    break;
            }
            
            break;
        
        case "ascension":
            arg1.modificationRoom += 1;
            
            switch (arg0.CurrentFloor)
            {
                case 1:
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Ascension", [900]));
                    break;
                
                case 2:
                    array_push(arg1.roomsArray, new ctr_roomsArray("catacombs_Ascension", [901]));
                    break;
            }
            
            break;
    }
}
