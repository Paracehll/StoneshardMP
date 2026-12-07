function scr_dungeomRoomsBastionSetModificationRoom(arg0, arg1)
{
    switch (arg0.Modification)
    {
        case "trapgate":
            arg1.modificationRoom += 1;
            
            switch (arg0.CurrentFloor)
            {
                case 1:
                    array_push(arg1.roomsArray, new ctr_roomsArray("bastion_Lever", [864]));
                    break;
                
                case 2:
                    array_push(arg1.roomsArray, new ctr_roomsArray("bastion_Lever", [864]));
                    break;
            }
            
            break;
    }
}
