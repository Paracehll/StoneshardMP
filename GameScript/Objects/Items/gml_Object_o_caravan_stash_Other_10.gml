if (!instance_exists(o_stash_inventory_left))
{
    with (scr_guiCreateContainer(global.guiBaseContainerSideLeft, 2465))
        event_user(0);
}
