if (x > (room_width - 50) || y > (room_height - 50) || x < 50 || y < 50 || scr_full_patern(x, y))
{
    instance_destroy();
}
else
{
    with (owner)
    {
        with (instance_create_depth(x, y - 3, 0, o_teleport_start))
            owner = other.id;
    }
}
