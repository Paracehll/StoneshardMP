function scr_dungeonRoomsArrayCaveOvergrown(arg0, arg1)
{
    var _tier = arg0.Tier;
    arg1.hubRoom = irandom_range(real(_tier / 2), _tier);
    arg1.entranceRoom = 1;
    arg1.bossRoom = 1;
    arg1.smallRoom = 0;
    var _boss = [1005, 1022];
    
    if (_tier > 4)
        _boss = [1014, 1019, 1020];
    
    arg1.roomsArray = [new ctr_roomsArray("Entrance", [746, 1016, 1017]), new ctr_roomsArray("Hub", [1004, 1015, 1034, 1035, 1036, 1037]), new ctr_roomsArray("Boss", _boss), new ctr_roomsArray("SmallRoom", []), new ctr_roomsArray("Secret", [973, 975])];
}
