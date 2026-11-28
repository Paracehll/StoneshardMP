function scr_showHighsignContainer(arg0)
{
    if (mask_index != s_empty)
    {
        if (!instance_exists(highsign))
        {
            if (!instance_exists(o_gui_context))
            {
                if (!instance_exists(o_container_parent))
                {
                    if (arg0)
                    {
                        if (!scr_is_cutscene())
                        {
                            if (!scr_isInFog(grid_x, grid_y))
                            {
                                var _coords = scr_findMaskCenter();
                                highsign = instance_create_depth(_coords[0], _coords[1] - 26, 0, o_nameplateContainer);
                                
                                with (highsign)
                                {
                                    owner = other.id;
                                    text = owner.name;
                                    event_user(15);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
