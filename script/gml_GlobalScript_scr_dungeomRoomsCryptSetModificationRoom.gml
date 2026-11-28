function scr_dungeomRoomsCryptSetModificationRoom(arg0, arg1)
{
    switch (arg0.Modification)
    {
        case "trapgate":
            arg1.modificationRoom += 1;
            
            switch (arg0.CurrentFloor)
            {
                case 1:
                    array_push(arg1.roomsArray, new ctr_roomsArray("crypt_Lever", [519]));
                    break;
                
                case 2:
                    array_push(arg1.roomsArray, new ctr_roomsArray("crypt_Lever", [588]));
                    break;
            }
            
            break;
    }
}
