if (instance_exists(o_invisible_skill))
    exit;

if (instance_exists(o_stash_inventory_right))
{
    with (o_stash_inventory_right)
        event_user(0);
}
else
{
    with (o_inventory)
        event_user(0);
}

if (global.centerCamera)
    scr_camera_set_target(5376, false);
