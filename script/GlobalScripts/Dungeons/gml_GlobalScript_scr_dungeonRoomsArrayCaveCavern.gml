function scr_dungeonRoomsArrayCaveCavern(arg0, arg1)
{
    var _tier = arg0.Tier;
    arg1.hubRoom = 1;
    arg1.entranceRoom = 1;
    arg1.bossRoom = 1;
    arg1.smallRoom = 0;
    arg1.roomsArray = [new ctr_roomsArray("Entrance", [994, 1011, 1044, 1018, 1033]), new ctr_roomsArray("Hub", [998, 1008, 1009, 1023, 1024, 1025, 1026, 1027, 1031, 1032]), new ctr_roomsArray("Boss", [1003, 1010, 1013, 1028, 1029, 1030]), new ctr_roomsArray("SmallRoom", []), new ctr_roomsArray("Secret", [973, 975])];
}
