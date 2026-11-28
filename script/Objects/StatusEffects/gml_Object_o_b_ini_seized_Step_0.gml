event_inherited();

if (!instance_exists(owner))
{
    instance_destroy();
}
else if (!owner.visible)
{
    with (owner)
    {
        with (scr_instance_exists_in_list(6093))
            instance_destroy();
    }
    
    instance_destroy();
}
