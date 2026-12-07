event_inherited();

with (owner)
{
    with (scr_instance_exists_in_list(6092))
        instance_destroy();
}
