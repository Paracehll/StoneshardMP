if (scr_is_cutscene())
{
    with (o_player)
    {
        scr_collision_clear(o_controller.newgrid, xx / 26, yy / 26);
        image_xscale = sign(x - other.x);
        scr_stop_player();
        scr_change_coordinat(other.x + 13, other.y + 13);
    }
}

instance_destroy();
