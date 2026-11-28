event_inherited();

if (sprite_index == s_door_ContractBastion_Jail)
{
    sprite_index = s_door_ContractBastion_Jail_nobar;
    image_index = 3;
    
    with (scr_animationCreate(x, y, 3429, depth - 16, false, false, true))
    {
        image_index = 17;
        image_speed = 0;
    }
}
