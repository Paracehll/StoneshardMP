if (instance_exists(owner) && instance_exists(target))
{
    if (scr_tile_distance(owner, target) == 0)
    {
        event_user(0);
    }
    else
    {
        with (owner)
            scr_change_coordinat(other.target.x, other.target.y);
        
        alarm[0] = 5;
    }
}
else
{
    instance_destroy();
}
