event_inherited();
var _exist = false;

with (object_index)
{
    if (id != other.id)
    {
        if (owner == other.owner)
        {
            _exist = true;
            stage = other.stage;
            first_turn = true;
            duration = max(duration, other.duration);
            is_load = false;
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

var _max_duration = max_duration;

if (instance_exists(target))
{
    if (!target.buffs_is_change)
        max_duration++;
}

event_user(5);
max_duration = _max_duration;
