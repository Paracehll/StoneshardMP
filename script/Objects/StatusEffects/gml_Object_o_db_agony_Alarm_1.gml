if (instance_exists(target) && scr_instance_exists_in_list(3653, target.buffs))
{
    instance_destroy();
    exit;
}

event_inherited();

if (scr_check_item_inventory(1794))
    instance_destroy();
