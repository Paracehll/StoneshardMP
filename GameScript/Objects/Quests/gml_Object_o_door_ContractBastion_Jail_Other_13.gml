event_inherited();

if (sprite_index == s_door_ContractBastion_Jail && !is_execute)
{
    with (scr_animationCreate(x, y, 3429, depth - 16, false, false, false))
        image_speed = other.image_speed;
}
