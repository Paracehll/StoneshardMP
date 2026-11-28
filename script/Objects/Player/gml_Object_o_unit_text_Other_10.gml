if (!alarm[1])
{
    states--;
    alarm[1] = room_speed * 2;
}

if (!states)
{
    if (!alarm[0])
        alarm[0] = room_speed * 2;
}
