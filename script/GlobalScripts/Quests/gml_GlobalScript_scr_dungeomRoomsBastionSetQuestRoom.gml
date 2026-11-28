function scr_dungeomRoomsBastionSetQuestRoom(arg0, arg1)
{
    switch (arg0.QuestType)
    {
        case "bastion_StolenGoods":
            arg1.questRoom += 1;
            array_push(arg1.roomsArray, new ctr_roomsArray("bastion_StolenGoods", [909]));
            break;
        
        case "bastion_Workshops":
            arg1.questRoom += 3;
            array_push(arg1.roomsArray, new ctr_roomsArray("bastion_Workshops_v1", [912, 915]));
            array_push(arg1.roomsArray, new ctr_roomsArray("bastion_Workshops_v2", [913, 916]));
            array_push(arg1.roomsArray, new ctr_roomsArray("bastion_Workshops_v3", [914, 917]));
            break;
        
        case "bastion_HostageOsbrook":
        case "bastion_HostageMannshire":
        case "bastion_HostageDenbrie":
        case "bastion_HostageEmissar":
        case "bastion_HostageRottenWillow":
            arg1.questRoom += 1;
            array_push(arg1.roomsArray, new ctr_roomsArray("bastion_Hostage", [920, 921, 922, 923, 924, 925]));
            break;
    }
}
