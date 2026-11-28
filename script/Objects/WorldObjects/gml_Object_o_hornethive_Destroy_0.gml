event_inherited();

if (is_full_destroy)
{
    with (corpse)
    {
        depth = other.depth;
        delete_collision = false;
    }
    
    with (o_controller)
    {
        if (newgrid != -4)
            scr_collision_add(newgrid, other.x div 26, other.y div 26);
    }
}
