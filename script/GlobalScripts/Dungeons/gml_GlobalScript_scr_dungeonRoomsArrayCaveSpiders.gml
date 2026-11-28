function scr_dungeonRoomsArrayCaveSpiders(arg0, arg1)
{
    var _tier = arg0.Tier;
    arg1.hubRoom = irandom_range(real(_tier / 2), _tier);
    arg1.entranceRoom = 1;
    arg1.bossRoom = 1;
    arg1.smallRoom = 0;
    arg1.roomsArray = [new ctr_roomsArray("Entrance", [996, 1021]), new ctr_roomsArray("Hub", [1000]), new ctr_roomsArray("Boss", [999, 1001, 1002]), new ctr_roomsArray("SmallRoom", []), new ctr_roomsArray("Secret", [973, 975])];
}
