function scr_dungeonRoomsArrayCaveMineBandit(arg0, arg1)
{
    var _tier = arg0.Tier;
    arg1.hubRoom = irandom_range(real(_tier / 2), _tier);
    arg1.entranceRoom = 1;
    arg1.bossRoom = 1;
    arg1.smallRoom = (arg0.Tier > 3) ? scr_chance_value(25) : 0;
    var _location = scr_globaltile_get("Location");
    var _entrance;
    
    switch (_location)
    {
        case "Cave10":
            _entrance = [985, 987];
            break;
        
        default:
            _entrance = [981, 982, 983, 984, 986];
            break;
    }
    
    arg1.roomsArray = [new ctr_roomsArray("Entrance", _entrance), new ctr_roomsArray("Hub", [974, 980, 988, 991, 992]), new ctr_roomsArray("Boss", [957, 956]), new ctr_roomsArray("SmallRoom", [976, 989, 990]), new ctr_roomsArray("Secret", [973, 975, 977, 978])];
}
