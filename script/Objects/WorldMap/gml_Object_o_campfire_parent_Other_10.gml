if (is_fire)
{
    if (!instance_exists(o_craftingFoodMenu))
    {
        with (scr_guiCreateContainer(global.guiBaseContainerSideLeft, 3953))
        {
            parent = other.id;
            event_user(1);
        }
    }
}
else
{
    event_user(2);
}
