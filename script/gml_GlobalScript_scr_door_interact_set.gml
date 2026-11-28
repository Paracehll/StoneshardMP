function scr_door_interact_set()
{
    placelist = array_create(0);
    
    if (isDoubleDoor)
    {
        if (verticalDoor)
        {
            scr_interact_point_add(0, 0);
            scr_interact_point_add(1, 0);
        }
        else
        {
            scr_interact_point_add(0, 0);
            scr_interact_point_add(0, 1);
        }
    }
    else
    {
        scr_interact_point_add(0, 0);
    }
}
