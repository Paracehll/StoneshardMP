with (owner)
{
    with (scr_instance_exists_in_list(6097))
    {
        change_mp = false;
        event_user(0);
        change_mp = true;
    }
}

instance_create_depth(x, y, 0, o_runicboulder_end);
instance_destroy();
