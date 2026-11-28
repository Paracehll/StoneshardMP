if (room != r_LootedHomestead && room != r_AbadonedVillage && room != r_Abadonedhouse01Pine && room != r_Abadonedhouse01Mid)
{
    if (chicken_sound != -4)
        instance_create_depth(x, y, 0, o_chiken_emmiter);
}
