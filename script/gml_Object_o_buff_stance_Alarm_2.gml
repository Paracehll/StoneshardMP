var _max_duration = max_duration;

if (instance_exists(target))
{
    if (!target.buffs_is_change)
        max_duration++;
}

event_inherited();
max_duration = _max_duration;
