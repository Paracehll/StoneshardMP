if (scr_check_item_inventory(1794))
{
    instance_destroy();
    exit;
}

if (instance_exists(target) && scr_instance_exists_in_list(2765, target.buffs))
{
    instance_destroy();
    exit;
}

var _exist = false;

with (object_index)
{
    if (id != other.id && object_index == other.object_index)
    {
        if (target == other.target)
        {
            _exist = true;
            stage++;
            first_turn = true;
            duration = max(duration, other.duration + 1);
        }
    }
}

if (_exist)
{
    destroy_anim = false;
    actionsLogDrop = false;
    instance_destroy();
    exit;
}
