function scr_dungeonRoomsArrayBastionTier2Floor1(arg0, arg1)
{
    arg1.hubRoom = 2;
    arg1.utilityRoom = 4;
    arg1.smallRoom = 0;
    
    if (arg0.QuestType == "bastion_Workshops")
        arg1.hubRoom = 3;
    
    arg1.roomsArray = [new ctr_roomsArray("Entrance", [820, 821, 827, 851, 853, 855, 856, 865]), new ctr_roomsArray("Loop", [836, 866, 878, 879, 892]), new ctr_roomsArray("Kennel", [934]), new ctr_roomsArray("Armory", [944, 945, 946, 947]), new ctr_roomsArray("Hub", [867, 869, 870]), new ctr_roomsArray("UtilityRoom", [871, 873, 874, 875, 935, 936, 937, 938, 939, 940]), new ctr_roomsArray("Boss", [828, 835, 854, 842, 868]), new ctr_roomsArray("Secret", [852, 918, 926, 927]), new ctr_roomsArray("KitchenRoom", [876, 877, 904, 905, 906])];
}
