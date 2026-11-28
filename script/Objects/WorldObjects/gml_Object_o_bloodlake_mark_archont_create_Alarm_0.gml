if (!scr_is_cutscene())
{
    with (owner)
    {
        if (HP > 0)
        {
            if (!instance_exists(o_statueofsacrifice_destr))
            {
                with (o_player)
                {
                    instance_create_depth(grid_x * 26, grid_y * 26, 0, o_bloodlake_mark);
                    instance_create_depth((grid_x + 1) * 26, grid_y * 26, 0, o_bloodlake_mark);
                    instance_create_depth(grid_x * 26, (grid_y + 1) * 26, 0, o_bloodlake_mark);
                    instance_create_depth((grid_x + 1) * 26, (grid_y + 1) * 26, 0, o_bloodlake_mark);
                }
            }
        }
    }
}

instance_destroy();
