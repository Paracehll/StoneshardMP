if (is_lock)
{
    sprite_index = locksArray[is_lock];
    image_index = 0;
    image_speed = 0;
}
else if (sprite_index != s_door_ContractBastion_Nolock)
{
    sprite_index = s_door_ContractBastion_Nolock;
    image_speed = 0;
    is_execute = false;
}
