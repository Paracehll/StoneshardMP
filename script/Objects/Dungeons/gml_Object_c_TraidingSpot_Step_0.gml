event_inherited();

if (myNpc)
{
    if (instance_exists(myNpc))
    {
        image_index = 1;
        
        if (myNpc.state != "flee" && myNpc.state != "KO" && scr_tile_distance(myNpc, myNpc.target_array[1]) == 0)
            image_index = 0;
    }
}
