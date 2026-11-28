function scr_dungeonRoomsArrayCaveMineAbandoned(arg0, arg1)
{
    var _tier = arg0.Tier;
    arg1.hubRoom = irandom_range(real(_tier / 2), _tier);
    arg1.entranceRoom = 1;
    arg1.bossRoom = 1;
    arg1.smallRoom = (_tier > 3) ? scr_chance_value(25) : 0;
    var _location = scr_globaltile_get("Location");
    var _boss = [954, 955];
    
    if (_tier > 4)
        _boss = [965];
    
    var _entrance;
    
    switch (_location)
    {
        case "Cave10":
            _entrance = [930, 966, 964];
            break;
        
        case "Cave07":
        default:
            _entrance = [950, 959, 960, 963];
            break;
    }
    
    arg1.roomsArray = [new ctr_roomsArray("Entrance", _entrance), new ctr_roomsArray("Hub", [951, 952, 953, 958, 961, 967, 968, 970, 971, 972]), new ctr_roomsArray("Boss", _boss), new ctr_roomsArray("SmallRoom", [976, 989]), new ctr_roomsArray("Secret", [973, 975, 977, 978])];
}
