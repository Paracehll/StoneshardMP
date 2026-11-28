image_speed = 0;

if (myNpc)
{
    if (instance_exists(myNpc))
    {
        if (scr_tile_distance(myNpc, myNpc.target_array[myNpc.time_period]) == 0 && myNpc.state == "work")
            image_speed = 1;
        else
            image_index = 0;
    }
}

event_inherited();
