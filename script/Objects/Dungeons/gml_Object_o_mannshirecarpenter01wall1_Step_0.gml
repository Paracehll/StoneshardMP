image_speed = 0;

if (myNpc)
{
    if (instance_exists(myNpc))
    {
        if (scr_tile_distance(myNpc, target) == 0 && myNpc.state == "work" && myNpc.is_life == false)
            image_index = 1;
        else
            image_index = 0;
    }
}

event_inherited();
