event_inherited();

if (is_full_destroy)
{
    with (corpse)
    {
        sprite_index = s_stoneeater_queen_death;
        image_speed = 1;
        depth = other.depth;
        delete_collision = false;
        can_resurrect = false;
    }
}

with (o_controller)
{
    if (newgrid != -4)
        scr_collision_add(newgrid, other.x div 26, other.y div 26);
}
