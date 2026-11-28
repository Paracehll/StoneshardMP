if (!scr_is_cutscene())
{
    if (is_allow_actions())
    {
        if (!collision_point(mouse_x, mouse_y, o_unit, 0, 0) || !collision_point(mouse_x, mouse_y, id, 0, 0))
        {
            if (!instance_exists(o_container_parent))
                event_user(3);
        }
    }
}
