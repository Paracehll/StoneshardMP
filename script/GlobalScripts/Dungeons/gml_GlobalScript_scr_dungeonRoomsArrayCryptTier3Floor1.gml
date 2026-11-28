function scr_dungeonRoomsArrayCryptTier3Floor1(arg0)
{
    arg0.hubRoom = (arg0.loopRoom > 0) ? 0 : 3;
    arg0.smallHubRoom = (arg0.loopRoom > 0) ? 4 : 3;
    arg0.smallRoom = 4;
    arg0.roomsArray = [new ctr_roomsArray("Entrance", [432, 453, 456, 455, 452, 471, 472, 476]), new ctr_roomsArray("Descent", [435, 430, 436, 437, 438, 440, 441, 467, 629, 459]), new ctr_roomsArray("Hub", [462, 525, 526, 535, 536, 537, 540, 541, 582, 581]), new ctr_roomsArray("SmallHub", [517, 518, 521, 522, 527, 528, 538, 539, 542, 548, 555]), new ctr_roomsArray("SmallRoom", [568, 458, 478, 479, 480, 481, 482, 483, 490, 491, 492, 493, 520, 563, 564, 565, 566, 571, 572, 573]), new ctr_roomsArray("Secret", [463, 464, 466, 473, 474, 477]), new ctr_roomsArray("Loop", [583, 584, 618, 619, 620])];
}
