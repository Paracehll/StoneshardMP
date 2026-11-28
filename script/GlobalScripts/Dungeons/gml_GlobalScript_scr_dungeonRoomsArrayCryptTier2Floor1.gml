function scr_dungeonRoomsArrayCryptTier2Floor1(arg0)
{
    arg0.hubRoom = (arg0.loopRoom > 0) ? 0 : 2;
    arg0.smallHubRoom = 2;
    arg0.smallRoom = 6;
    arg0.roomsArray = [new ctr_roomsArray("Entrance", [442, 454, 448, 443, 444, 461, 468, 470]), new ctr_roomsArray("Hub", [462, 525, 526, 535, 536, 537, 540, 541, 582, 581]), new ctr_roomsArray("SmallHub", [517, 518, 521, 522, 527, 528, 538, 539, 542, 548]), new ctr_roomsArray("Boss", [484, 485, 486, 487, 488, 489]), new ctr_roomsArray("SmallRoom", [568, 458, 478, 479, 480, 481, 482, 483, 490, 491, 492, 493, 520, 563, 564, 565, 566, 571, 572, 573]), new ctr_roomsArray("Secret", [463, 464, 466, 473, 474, 477]), new ctr_roomsArray("Loop", [583, 584, 618, 619, 620])];
}
