event_inherited();
var _exist = false;

with (object_index)
{
    if (id != other.id)
    {
        if (target == other.target)
        {
            _exist = true;
            stage++;
            first_turn = true;
            duration = max(duration, other.duration + 1);
            stage = min(stage, max_stage);
            event_user(5);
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

event_user(5);
